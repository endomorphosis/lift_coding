from pathlib import Path
from collections import defaultdict, Counter
import gzip, hashlib, json, os, re, resource, select, subprocess, time, zlib

P = Path(__file__).resolve().parent
W = P.parent.parent
LIMIT = 2147483648
CHUNK_LIMIT = 48 * 1024 * 1024
RID = '1c16fb1773a03a202523a7ff62d191717b7d8173'
started = time.monotonic()
os.sched_setaffinity(0, {min(os.sched_getaffinity(0))})
resource.setrlimit(resource.RLIMIT_AS, (536870912, 536870912))
meter = 333799893
costs = Counter({'prior_attempt_and_exact_route_diagnoses_retained': meter})
commands = []
live = []
findings = []
scanned = Counter()
body_hashes = []
body_dependency_edges = {}
stage = 'setup'
progress_path = P / 'actual-progress.json'

def charge(kind, n):
    global meter
    assert n >= 0
    if meter + n > LIMIT:
        raise RuntimeError('explicit_IO_ceiling_would_be_exceeded')
    meter += n
    costs[kind] += n

def read_json(path, sha=None, gz=False):
    b = Path(path).read_bytes()
    charge('metadata_read', len(b))
    assert not sha or hashlib.sha256(b).hexdigest() == sha
    return json.loads(gzip.decompress(b) if gz else b)

def write_artifact(name, data, gz=False):
    raw = (json.dumps(data, sort_keys=True, separators=(',', ':')) + '\n').encode()
    b = gzip.compress(raw, mtime=0) if gz else raw
    charge('metadata_write', len(b))
    out = P / name
    fd = os.open(out, os.O_WRONLY | os.O_CREAT | os.O_EXCL, 0o400)
    with os.fdopen(fd, 'wb') as f:
        f.write(b)
        f.flush()
        os.fsync(f.fileno())
    return {'path': str(out), 'bytes': len(b), 'sha256': hashlib.sha256(b).hexdigest(), 'raw_bytes': len(raw), 'raw_sha256': hashlib.sha256(raw).hexdigest()}

def progress(**extra):
    row = {'pid': os.getpid(), 'stage': stage, 'elapsed_seconds': time.monotonic() - started, 'explicit_IO_bytes': meter, 'objects_completed': len(body_hashes), 'scanned_types': dict(scanned), 'live_Git_PIDs': [p.pid for p in live if p.poll() is None], **extra}
    b = (json.dumps(row, separators=(',', ':')) + '\n').encode()
    charge('progress_metadata_write', len(b))
    t = P / 'actual-progress.stage'
    t.write_bytes(b)
    os.replace(t, progress_path)
    print(json.dumps(row, separators=(',', ':')), flush=True)

base_env = dict(os.environ, GIT_OPTIONAL_LOCKS='0', GIT_NO_LAZY_FETCH='1', GIT_NO_REPLACE_OBJECTS='1', GIT_TERMINAL_PROMPT='0', GIT_CONFIG_NOSYSTEM='1', GIT_CONFIG_GLOBAL='/dev/null', GIT_GRAFT_FILE='/dev/null', GIT_SHALLOW_FILE='/dev/null', GIT_DEFAULT_HASH='sha1')
for key in ('GIT_DIR', 'GIT_COMMON_DIR', 'GIT_OBJECT_DIRECTORY', 'GIT_NAMESPACE', 'GIT_ALTERNATE_OBJECT_DIRECTORIES', 'GIT_INDEX_FILE', 'GIT_WORK_TREE'):
    base_env.pop(key, None)
G = ['git', '--no-optional-locks', '-c', 'core.preloadIndex=false', '-c', 'index.threads=1', '-c', 'pack.threads=1', '-c', 'core.packedGitWindowSize=1m', '-c', 'core.packedGitLimit=16m', '-c', 'gc.auto=0', '-c', 'maintenance.auto=false']

def run(args, data=None, env=None, infile=None, outfile=None, timeout=900):
    if data is not None:
        charge('Git_stdin_metadata', len(data))
    t = time.monotonic()
    with (open(outfile, 'xb') if outfile else open(os.devnull, 'wb')) as fout:
        if outfile:
            os.chmod(outfile, 0o400)
        r = subprocess.Popen(G + args, stdin=(infile if infile is not None else subprocess.PIPE), stdout=(fout if outfile else subprocess.PIPE), stderr=subprocess.PIPE, env=env or base_env)
        live.append(r)
        try:
            out, err = r.communicate(input=data if infile is None else None, timeout=timeout)
        except BaseException:
            r.kill()
            r.communicate()
            raise
        if outfile:
            fout.flush()
            os.fsync(fout.fileno())
            charge('Git_pack_output_write', fout.tell())
        out = out or b''
        charge('Git_stdout_metadata', len(out))
        charge('Git_stderr_metadata', len(err))
        if infile is not None:
            charge('Git_pack_input_read', infile.tell())
        commands.append({'args': args, 'pid': r.pid, 'returncode': r.returncode, 'elapsed_seconds': time.monotonic() - t, 'stdout_bytes': len(out), 'stdout_sha256': hashlib.sha256(out).hexdigest(), 'stderr_bytes': len(err), 'stderr_sha256': hashlib.sha256(err).hexdigest(), 'reaped': True})
        return r.returncode, out, err

def chunks_readback(path):
    h = hashlib.sha256()
    count = 0
    with open(path, 'rb') as f:
        while True:
            b = f.read(65536)
            if not b: break
            charge('artifact_readback', len(b))
            count += len(b)
            h.update(b)
    return count, h.hexdigest()

patterns = [
    ('github_token', re.compile(rb'(?<![A-Za-z0-9_])gh[pousr]_[A-Za-z0-9]{36,255}(?![A-Za-z0-9])')),
    ('github_fine_grained_token', re.compile(rb'github_pat_[A-Za-z0-9_]{60,255}')),
    ('slack_token', re.compile(rb'xox[baprs]-[0-9]{10,14}-[0-9]{10,14}-[A-Za-z0-9]{20,60}')),
    ('google_API_key', re.compile(rb'AIza[0-9A-Za-z_-]{35}')),
    ('stripe_live_secret', re.compile(rb'sk_live_[0-9A-Za-z]{24,100}')),
    ('openai_or_anthropic_secret', re.compile(rb'(?<![A-Za-z0-9_-])sk-(?:proj-|svcacct-|ant-)?[A-Za-z0-9_-]{40,255}')),
    ('aws_secret_assignment', re.compile(rb'(?i)(?:aws_secret_access_key|aws_secret_key)\s*[=:]\s*[\x22\x27]?[A-Za-z0-9/+=]{40}(?![A-Za-z0-9/+=])')),
]
pem_begin = re.compile(rb'-----BEGIN (?:RSA |EC |DSA |OPENSSH |ENCRYPTED )?PRIVATE KEY-----')

class Scanner:
    def __init__(self, oid, typ):
        self.oid, self.typ = oid, typ
        self.tail = b''
        self.classes = set()
        self.pem_active = False
        self.pem_chars = 0
        self.line_tail = b''
    def feed(self, b):
        data = self.tail + b
        for name, pat in patterns:
            for m in pat.finditer(data):
                token = m.group(0)
                # Obvious repeated/fixture placeholders are not high-confidence credentials.
                low = token.lower()
                if any(x in low for x in (b'example', b'placeholder', b'your_api_key', b'not_a_real', b'fake_token')):
                    continue
                suffix = token.split(b'_', 1)[-1].split(b'-', 1)[-1]
                if len(set(suffix)) >= 12:
                    self.classes.add(name)
        self.tail = data[-1024:]
        lines = (self.line_tail + b).split(b'\n')
        self.line_tail = lines.pop()[-16384:]
        for line in lines:
            self.line(line)
    def line(self, line):
        if pem_begin.search(line):
            self.pem_active = True
            self.pem_chars = 0
        elif self.pem_active and b'-----END ' in line and b'PRIVATE KEY-----' in line:
            if self.pem_chars >= 64:
                self.classes.add('private_key_material')
            self.pem_active = False
        elif self.pem_active:
            clean = line.strip().strip(b'\x22\x27')
            if re.fullmatch(rb'[A-Za-z0-9+/=]{16,}', clean):
                self.pem_chars += len(clean)
    def finish(self):
        if self.line_tail: self.line(self.line_tail)
        if self.classes:
            findings.append({'oid': self.oid, 'type': self.typ, 'high_confidence_classes': sorted(self.classes), 'secret_values_emitted': False})

class CatServer:
    def __init__(self, store, env, label):
        self.start = time.monotonic()
        self.label = label
        self.stderr_path = P / ('cat-' + label + '.stderr.DATA')
        self.err = open(self.stderr_path, 'xb')
        os.chmod(self.stderr_path, 0o400)
        self.p = subprocess.Popen(G + ['--git-dir', store, 'cat-file', '--batch'], stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=self.err, env=env)
        live.append(self.p)
        self.buffer = bytearray()
    def more(self):
        remain = 900 - (time.monotonic() - self.start)
        if remain <= 0 or not select.select([self.p.stdout], [], [], remain)[0]:
            raise TimeoutError('cat_file_900s_timeout')
        b = os.read(self.p.stdout.fileno(), 65536)
        if not b: raise RuntimeError('unexpected_cat_file_EOF')
        charge('Git_object_stream_read', len(b))
        self.buffer.extend(b)
    def line(self):
        while b'\n' not in self.buffer:
            assert len(self.buffer) < 200
            self.more()
        j = self.buffer.index(10)
        b = bytes(self.buffer[:j])
        del self.buffer[:j+1]
        return b
    def take(self, n):
        while not self.buffer: self.more()
        b = bytes(self.buffer[:n])
        del self.buffer[:len(b)]
        return b
    def body(self, row, consumer):
        oid = row['oid']
        q = (oid + '\n').encode()
        charge('Git_stdin_metadata', len(q))
        self.p.stdin.write(q)
        self.p.stdin.flush()
        line = self.line().decode('ascii').split()
        assert line == [oid, row['type'], str(row['bytes'])], ('object_type_size_or_availability_changed', oid)
        left = row['bytes']
        while left:
            b = self.take(min(left, 65536))
            consumer(b)
            left -= len(b)
        assert self.take(1) == b'\n'
    def close(self):
        self.p.stdin.close()
        try: rc = self.p.wait(timeout=max(1, 900 - (time.monotonic() - self.start)))
        except BaseException:
            self.p.kill(); self.p.wait(); raise
        self.p.stdout.close()
        self.err.close()
        eb = self.stderr_path.read_bytes()
        charge('Git_stderr_metadata', len(eb))
        commands.append({'kind': 'cat-file-batch', 'label': self.label, 'pid': self.p.pid, 'returncode': rc, 'elapsed_seconds': time.monotonic() - self.start, 'stderr_bytes': len(eb), 'stderr_sha256': hashlib.sha256(eb).hexdigest(), 'reaped': True})
        assert rc == 0 and not self.buffer

try:
    charge('private_preparation_script_write', Path(__file__).stat().st_size)
    charge('resume_script_source_input', (P / 'prepare_exact_available_history.py').stat().st_size)
    route_correction = read_json(P / 'actual-exact-v11-shared-Kit-route-correction-v01.json', '9010599a759db5c79d772f428e3f115fdc8e03fced58955a449a991436265d00')
    plan = read_json(W / 'exact643-available-object-retention-plan-v12.json.gz', '60c59c499213d22c6414e2c004d66006bff672450365ea7a2d875f4de6f30247', True)
    flat_ref = plan['inputs']['flat_source_view']
    flat = read_json(flat_ref['path'], flat_ref['sha256'], True)
    rows = plan['available_objects_for_parent_selection']
    expected = {r['oid']: (r['type'], r['bytes']) for r in rows}
    assert len(expected) == 13205 and sum(v[1] for v in expected.values()) == 277565634
    assert RID not in expected
    assert not plan['restricted_dependent_groups_held']
    routes = plan['object_metadata_routes']
    for route in routes.values():
        route['explicit_object_directories'] = list(dict.fromkeys(route['explicit_object_directories'] + [route_correction['actual_metadata_captured_with']]))
    roster = write_artifact('exact-selected-remaining13205-and-graph-boundaries-v02.json.gz', {'schema': 'selected-available-object-roster/v1', 'selected_plan': {'path': str(W / 'exact643-available-object-retention-plan-v12.json.gz'), 'bytes': 524893, 'sha256': '60c59c499213d22c6414e2c004d66006bff672450365ea7a2d875f4de6f30247'}, 'objects': rows, 'groups': plan['groups'], 'source_view_routes': routes, 'coverage': plan['coverage'], 'restricted_ID_excluded': RID, 'known_restricted_dependent_groups': [], 'full643_graph_restore_claim': False}, True)
    producer = str(P / 'producer.git')
    restore = str(P / 'restore-v02.git')
    assert Path(producer).is_dir() and not (Path(producer) / 'objects/info/alternates').exists()
    reused_private_cache = 0
    cache_server = CatServer(producer, base_env, 'v02-existing-private-cache')
    assigned = defaultdict(list)
    for r in rows:
        assert r['source_route_ids']
        assigned[r['source_route_ids'][0]].append(r)
    stage = 'scan-and-capture-exact-local-objects'
    for index, gid in enumerate(sorted(assigned)):
        route = routes[gid]
        env = dict(base_env)
        dirs = list(dict.fromkeys(route['explicit_object_directories'] + flat['environment_chunks'][0]))
        env['GIT_ALTERNATE_OBJECT_DIRECTORIES'] = os.pathsep.join(dirs)
        assert len(os.fsencode(env['GIT_ALTERNATE_OBJECT_DIRECTORIES'])) < 120000
        uncached = [r for r in assigned[gid] if not (Path(producer) / 'objects' / r['oid'][:2] / r['oid'][2:]).is_file()]
        server = CatServer(route['metadata_view_primary'], env, 'v02-' + gid) if uncached else None
        for row in assigned[gid]:
            oid, typ, size = row['oid'], row['type'], row['bytes']
            header = (typ + ' ' + str(size) + '\0').encode()
            h = hashlib.sha1(header)
            rawsha = hashlib.sha256()
            header_prefix = bytearray()
            header_complete = False
            scanner = Scanner(oid, typ) if typ in ('blob', 'commit', 'tag') else None
            dest = Path(producer) / 'objects' / oid[:2] / oid[2:]
            dest.parent.mkdir(mode=0o700, exist_ok=True)
            is_cached = dest.is_file()
            if is_cached: reused_private_cache += 1
            temporary = dest.with_name(dest.name + '.stage-v02')
            compressor = zlib.compressobj()
            fd = os.open(os.devnull, os.O_WRONLY) if is_cached else os.open(temporary, os.O_WRONLY | os.O_CREAT | os.O_EXCL, 0o400)
            with os.fdopen(fd, 'wb') as out:
                first = b'' if is_cached else compressor.compress(header)
                charge('new_loose_object_write', len(first)); out.write(first)
                def consume(b):
                    global header_complete
                    h.update(b); rawsha.update(b)
                    if typ in ('commit', 'tag') and not header_complete:
                        header_prefix.extend(b)
                        j = header_prefix.find(b'\n\n')
                        if j >= 0:
                            del header_prefix[j:]
                            header_complete = True
                        assert len(header_prefix) <= 65536, ('commit_or_tag_header_metadata_bound', oid)
                    if scanner: scanner.feed(b)
                    compressed = b'' if is_cached else compressor.compress(b)
                    charge('new_loose_object_write', len(compressed)); out.write(compressed)
                (cache_server if is_cached else server).body(row, consume)
                final = b'' if is_cached else compressor.flush()
                charge('new_loose_object_write', len(final)); out.write(final)
                out.flush()
                if not is_cached: os.fsync(out.fileno())
            assert h.hexdigest() == oid, ('source_body_Git_hash_mismatch', oid)
            if typ in ('commit', 'tag'):
                relation = rb'^parent ([0-9a-f]{40})$' if typ == 'commit' else rb'^object ([0-9a-f]{40})$'
                body_dependency_edges[oid] = [x.decode() for x in re.findall(relation, bytes(header_prefix), re.M)]
            if scanner: scanner.finish(); scanned[typ] += 1
            if not is_cached: os.rename(temporary, dest)
            body_hashes.append({'oid': oid, 'type': typ, 'bytes': size, 'raw_sha256': rawsha.hexdigest(), 'Git_hash_reconstructed': True, 'source_route': gid})
        if server is not None: server.close()
        if index % 20 == 0 or index + 1 == len(assigned):
            progress(source_routes_completed=index + 1, source_routes_total=len(assigned), findings=len(findings))
        if findings: break
    cache_server.close()
    scan = write_artifact('actual-selected-blob-commit-tag-credential-scan-v02.json', {'schema': 'finite-selected-object-credential-scan/v1', 'selected_objects': 13205, 'objects_scanned_or_captured': len(body_hashes), 'scanned_body_type_counts': dict(scanned), 'high_confidence_findings': findings, 'secret_values_emitted': False, 'patterns': [n for n, _ in patterns] + ['PEM_private_key_material'], 'limitation': 'Finite high-confidence format scan, not proof of absence of every possible secret. Obvious placeholder markers and low-diversity token strings are not high-confidence credentials.', 'all_scans_on_exact_Git_hash_validated_bodies': True})
    if findings:
        stage = 'HOLD-high-confidence-secret-finding'
        write_artifact('actual-selected-remaining13205-HOLD-small-v02.json', {'terminal_returncode': 1, 'status': 'HOLD_AFFECTED_PAYLOAD_NO_PACK', 'findings': findings, 'scan': scan, 'roster': roster, 'objects_captured': len(body_hashes), 'remaining_objects_not_scanned': len(expected) - len(body_hashes), 'explicit_IO_bytes_before_this_write': meter, 'all_costs_retained': True, 'publication_network_Source_runtime': False, 'all_owned_commands_terminal': True})
        progress(findings=len(findings))
        raise SystemExit(2)
    assert len(body_hashes) == 13205 and reused_private_cache == 10483
    known_restricted = {RID}
    while True:
        more = {o for o, edges in body_dependency_edges.items() if any(x in known_restricted for x in edges)} - known_restricted
        if not more: break
        known_restricted.update(more)
    selected_restricted_dependents = sorted(known_restricted & set(expected))
    if selected_restricted_dependents:
        stage = 'HOLD-newly-known-restricted-dependency'
        held_ref = write_artifact('actual-newly-known-restricted-dependency-HOLD-small-v02.json', {'terminal_returncode': 1, 'status': 'HOLD_NO_PACK', 'restricted_identity': RID, 'selected_dependent_object_IDs': selected_restricted_dependents, 'all13205_source_bodies_hash_validated': True, 'scan': scan, 'roster': roster, 'explicit_IO_before_this_write': meter, 'all_owned_commands_terminal': True, 'all_costs_retained': True})
        progress(hold=held_ref)
        raise SystemExit(3)
    source_hashes = {r['oid']: r['raw_sha256'] for r in body_hashes}
    hash_manifest = write_artifact('actual-exact13205-source-body-hash-manifest-v02.json.gz', {'schema': 'exact-source-body-hash-manifest/v1', 'objects': body_hashes}, True)
    stage = 'pack-exact-non-thin-set'
    pack = P / 'selected-remaining13205.v02.non-thin.pack'
    selected_lines = ('\n'.join(sorted(expected)) + '\n').encode()
    rc, _, err = run(['--git-dir', producer, 'pack-objects', '--stdout', '--window=0', '--depth=0', '--no-reuse-object', '--no-reuse-delta'], data=selected_lines, outfile=pack)
    assert rc == 0, 'pack_objects_failed'
    pack_size, pack_sha = chunks_readback(pack)
    assert pack_size < 1024 * 1024 * 1024
    stage = 'independent-no-alternates-restore'
    assert run(['init', '--bare', restore])[0] == 0
    assert not (Path(restore) / 'objects/info/alternates').exists()
    with open(pack, 'rb') as f:
        rc, out, err = run(['--git-dir', restore, 'index-pack', '--stdin'], infile=f)
    assert rc == 0, 'independent_non_strict_pack_import_failed'
    idxs = list((Path(restore) / 'objects/pack').glob('*.idx'))
    assert len(idxs) == 1
    rc, out, err = run(['--git-dir', restore, 'verify-pack', '-v', str(idxs[0])])
    assert rc == 0, 'verify_pack_failed'
    verified = {}
    for line in out.decode('ascii').splitlines():
        f = line.split()
        if len(f) >= 5 and re.fullmatch('[0-9a-f]{40}', f[0]) and f[1] in ('commit', 'tree', 'tag', 'blob'):
            assert len(f) == 5, 'pack_contains_delta_representation'
            verified[f[0]] = (f[1], int(f[2]))
    assert verified == expected, 'independent_pack_object_set_type_size_mismatch'
    verify_output = write_artifact('actual-independent-verify-pack-exact-set-v02.json', {'schema': 'exact-pack-verify-set/v1', 'exact_object_count': len(verified), 'type_size_set_exact': True, 'non_delta_representations_only': True, 'verify_pack_returncode': rc, 'verify_pack_stdout_bytes': len(out), 'verify_pack_stdout_sha256': hashlib.sha256(out).hexdigest(), 'selected_sorted_OID_lines_sha256': hashlib.sha256(selected_lines).hexdigest()})
    stage = 'reconstruct-every-restored-object-Git-hash'
    server = CatServer(restore, base_env, 'v02-independent-restore-all13205')
    reconstructed = 0
    for oid in sorted(expected):
        typ, size = expected[oid]
        h = hashlib.sha1((typ + ' ' + str(size) + '\0').encode())
        rawsha = hashlib.sha256()
        def consume(b): h.update(b); rawsha.update(b)
        server.body({'oid': oid, 'type': typ, 'bytes': size}, consume)
        assert h.hexdigest() == oid and rawsha.hexdigest() == source_hashes[oid], ('independent_restored_body_hash_mismatch', oid)
        reconstructed += 1
        if reconstructed % 2000 == 0: progress(restored_objects_reconstructed=reconstructed)
    server.close()
    restore_proof = write_artifact('actual-independent-no-alternates-restore-and-every-Git-hash-proof-v02.json', {'schema': 'independent-available-object-restore/v1', 'restore_store': restore, 'restore_has_no_alternates': True, 'import_returncode': 0, 'verify_pack_exact_object_type_size_set': verify_output, 'objects_reconstructed': reconstructed, 'every_Git_SHA1_and_source_raw_SHA256_match': True, 'standalone_graph_or_all643_target_connectivity_claim': False, 'selected_coverage': plan['coverage'], 'public_archive_or_missing_dependency_conditions_retained': True})
    stage = 'strict-graph-diagnostic'
    strict_store = str(P / 'strict-restore-v02.git')
    assert run(['init', '--bare', strict_store])[0] == 0
    with open(pack, 'rb') as f:
        rc, out, err = run(['--git-dir', strict_store, 'index-pack', '--stdin', '--strict'], infile=f)
    strict_ids = sorted(set(re.findall(rb'\b[0-9a-f]{40}\b', err)))
    strict = write_artifact('actual-strict-graph-import-diagnostic-v02.json', {'schema': 'strict-graph-dependency-diagnostic/v1', 'returncode': rc, 'strict_import_passed': rc == 0, 'stderr_bytes': len(err), 'stderr_sha256': hashlib.sha256(err).hexdigest(), 'stderr_diagnostic': err.decode('utf-8', 'replace')[:24000], 'diagnostic_object_IDs': [x.decode() for x in strict_ids], 'failure_is_not_retagged_PASS': rc != 0, 'conditional_graphs_and_explicit_prerequisites_retained': True, 'all_643_full_graph_restore_claim': False})
    stage = 'split-artifacts-and-concat-readback'
    chunk_rows = []
    with open(pack, 'rb') as inp:
        number = 0
        while inp.tell() < pack_size:
            number += 1
            cp = P / ('selected-remaining13205.v02.non-thin.pack.part%03d' % number)
            fd = os.open(cp, os.O_WRONLY | os.O_CREAT | os.O_EXCL, 0o400)
            left = min(CHUNK_LIMIT, pack_size - inp.tell())
            with os.fdopen(fd, 'wb') as f:
                while left:
                    b = inp.read(min(left, 65536)); assert b
                    charge('pack_split_input_read', len(b)); charge('pack_chunk_write', len(b))
                    f.write(b); left -= len(b)
                f.flush(); os.fsync(f.fileno())
            n, sh = chunks_readback(cp)
            assert n <= CHUNK_LIMIT
            chunk_rows.append({'path': str(cp), 'bytes': n, 'sha256': sh})
    concat_h = hashlib.sha256(); concat_n = 0
    for c in chunk_rows:
        h = hashlib.sha256(); n = 0
        with open(c['path'], 'rb') as f:
            while True:
                b = f.read(65536)
                if not b: break
                charge('chunk_concat_readback', len(b)); concat_h.update(b); h.update(b); n += len(b)
        assert n == c['bytes'] and h.hexdigest() == c['sha256']
        concat_n += n
    assert concat_n == pack_size and concat_h.hexdigest() == pack_sha
    chunks = write_artifact('actual-exact13205-pack-chunk-manifest-and-concat-proof-v02.json', {'schema': 'exact-non-thin-pack-chunk-manifest/v1', 'chunks': chunk_rows, 'each_chunk_at_most_bytes': CHUNK_LIMIT, 'concatenated_bytes': concat_n, 'concatenated_sha256': pack_sha, 'exact_original_pack_path': str(pack), 'fsync_and_raw_readback': True, 'all_chunk_SHA_and_concat_match': True})
    stage = 'closed'
    report = {'resumed_validated_private_cache_objects': reused_private_cache, 'prior_failure': {'path': str(P / 'actual-failure-retained-v01.json'), 'bytes': 457, 'sha256': '25f956ff55d6fd3aa72ef373428ab467b80b9b73dcea4bfadc444b5765dec25a'}, 'source_view_correction': route_correction, 'schema': 'selected-remaining13205-local-retention/v1', 'terminal_returncode': 0, 'status': 'EXACT_AVAILABLE_OBJECTS_LOCALLY_RETAINED_GRAPH_RESTORE_CONDITIONAL', 'selected_objects': 13205, 'raw_object_bytes': 277565634, 'artifact': {'path': str(pack), 'bytes': pack_size, 'sha256': pack_sha}, 'artifact_non_thin_no_external_deltas': True, 'chunk_manifest': chunks, 'selected_roster': roster, 'source_body_hash_manifest': hash_manifest, 'credential_scan': scan, 'high_confidence_credential_findings': findings, 'verify_pack_exact_set': verify_output, 'independent_restore': restore_proof, 'strict_graph_diagnostic': strict, 'strict_indexing_passed': rc == 0, 'coverage_retained': plan['coverage'], 'whole643_graph_restorable': False, 'separate710_not_repacked': True, 'restricted_ID_and_known_dependents_excluded': True, 'source_original_refs_config_index_mutated': False, 'network_Source_SDK_tests_model_Native_push': False, 'all_owned_Git_commands_terminal': all(x.poll() is not None for x in live), 'commands': commands, 'accounting': {'unit_explicit_IO_limit_bytes': LIMIT, 'explicit_IO_before_report_write': meter, 'explicit_IO_by_class': dict(costs), 'all_old_metadata_actual_and_unknown_costs_retained_separately': True, 'implicit_Git_internal_IO': 'Unknown, not counted as a measured full I/O census.'}, 'elapsed_seconds': time.monotonic() - started}
    full = write_artifact('actual-selected-remaining13205-local-retention-full-v02.json.gz', report, True)
    small = {k: v for k, v in report.items() if k not in ('commands', 'source_body_hash_manifest', 'accounting')}
    small['full_report'] = full
    small['accounting'] = {'unit_explicit_IO_limit_bytes': LIMIT, 'explicit_IO_before_final_write': meter, 'all_prior_costs_retained': True, 'implicit_Git_internal_IO_unknown': True}
    final = write_artifact('actual-selected-remaining13205-local-retention-small-v02.json', small)
    progress(final_receipt=final)
    print(json.dumps({'terminal_returncode': 0, 'final_receipt': final, 'pack_bytes': pack_size, 'pack_sha256': pack_sha, 'chunks': len(chunk_rows), 'restored_objects': reconstructed, 'strict_import_returncode': rc, 'explicit_IO_final_known': meter}, separators=(',', ':')), flush=True)
except SystemExit:
    raise
except BaseException as ex:
    for p in live:
        if p.poll() is None:
            p.kill(); p.wait()
    error = {'schema': 'selected-remaining13205-failure-retained/v1', 'terminal_returncode': 1, 'stage': stage, 'error_type': type(ex).__name__, 'error': str(ex)[:500], 'explicit_IO_bytes_before_this_write': meter, 'completed_objects': len(body_hashes), 'findings': findings, 'all_owned_commands_terminal': all(p.poll() is not None for p in live), 'all_costs_retained': True, 'network_Source_SDK_tests_model_Native_push': False}
    ref = write_artifact('actual-failure-retained-v02.json', error)
    print(json.dumps({'failure': ref, **error}, separators=(',', ':')), flush=True)
    raise
