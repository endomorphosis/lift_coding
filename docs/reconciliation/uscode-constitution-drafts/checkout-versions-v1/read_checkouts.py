"""Verify and inspect historical LegalIR changes. Uses the Python standard library offline."""

import argparse
import hashlib
import json
from pathlib import Path, PurePosixPath
import re
import sys
import zipfile


HERE = Path(__file__).resolve().parent
INDEX = 'e77b7f8211af1f8f3d5f25224d4a3af8a663c6032894f879cfb908ebdb61d302'


def check(value, message):
    if not value:
        raise ValueError(message)


def identity(data):
    return {
        'bytes': len(data),
        'sha256': hashlib.sha256(data).hexdigest(),
        'git_blob_sha1': hashlib.sha1(b'blob %d\0' % len(data) + data).hexdigest(),
    }


def member(blob):
    return f'versions/{blob}.DATA'


def catalog():
    data = (HERE / 'index.json').read_bytes()
    check(hashlib.sha256(data).hexdigest() == INDEX, 'Unexpected index digest')
    result = json.loads(data)
    check(result['schema'] == 'recovered-legalir-checkouts/v1', 'Unexpected schema')
    check(result['purpose'] == 'historical_drafts', 'Unknown collection')
    for flag in ('review_authority', 'training_permission', 'automatic_adoption'):
        check(result[flag] is False, 'Unexpected assertion of authority')
    check(identity((HERE / 'versions.zip').read_bytes()) == result['archive'], 'Archive mismatch')
    return result


def verify(index, archive):
    versions = index['versions']
    groups = index['groups']
    names = {'LICENSE.txt'} | {member(key) for key in versions}
    check(len(archive.namelist()) == len(names) and set(archive.namelist()) == names, 'Wrong files')
    check(identity(archive.read('LICENSE.txt')) == index['license'], 'License mismatch')
    paths = set()
    edited = 0
    for key, row in versions.items():
        path = PurePosixPath(row['path'])
        check(str(path) == row['path'] and not path.is_absolute() and '..' not in path.parts, 'Invalid path')
        paths.add(path)
        check(re.fullmatch('[a-f0-9]{40}', key) and key == row['original']['git_blob_sha1'], 'Unexpected key')
        data = archive.read(member(key))
        check(identity(data) == row['distributed'], 'Unexpected source bytes')
        check(row['empty_placeholder'] == (len(data) == 0), 'Wrong placeholder flag')
        replaced = row['distributed'] != row['original']
        check(replaced == row['locator_placeholders'], 'Wrong path status')
        edited += int(replaced)
    referenced = set()
    copies = occurrences = fragments = 0
    for key, row in groups.items():
        check(re.fullmatch(r'checkout-[0-9a-f]{16}', key), 'Malformed group')
        check(type(row['copies']) is int and row['copies'] > 0, 'Unexpected copy count')
        has_base = row['source_parent'] is not None
        check((row['public_source_parent'] is not None) == has_base, 'Missing source history')
        if has_base:
            check(row['public_source_parent'] == row['git_parent'], 'Inconsistent base')
        else:
            fragments += 1
        for path, component in row['paths'].items():
            ref = component['original']
            check(versions[ref]['path'] == path, 'Source path mismatch')
            check(versions[ref]['distributed']['git_blob_sha1'] == component['after'], 'Git object mismatch')
            if has_base:
                check(component['git_path'] == path, 'Unexpected historical filename')
            else:
                check(component['preimage'] is None and component['git_path'].endswith('.DATA'), 'Invalid fragment')
            referenced.add(ref)
        copies += row['copies']
        occurrences += row['copies'] * len(row['paths'])
    check(referenced == versions.keys(), 'Unused records')
    return dict(checkouts=copies, groups=len(groups), unbased_groups=fragments, occurrences=occurrences,
                paths=len(paths), versions=len(versions), with_placeholder_paths=edited,
                empty_placeholders=sum(q['empty_placeholder'] for q in versions.values()))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    modes = parser.add_subparsers(dest='action', required=True)
    modes.add_parser('verify', help='Check both catalogs and all preserved files')
    modes.add_parser('find', help='List groups by filename substring').add_argument('substring')
    modes.add_parser('group', help='Show snapshot commit, parent and files').add_argument('group')
    modes.add_parser('show', help='Write a single archived file to standard output').add_argument('original_blob')
    args = parser.parse_args()
    index = catalog()
    with zipfile.ZipFile(HERE / 'versions.zip') as archive:
        report = verify(index, archive)
        if args.action == 'verify':
            print(json.dumps(report, sort_keys=True))
        elif args.action == 'find':
            seen = False
            for group, entry in index['groups'].items():
                for path, item in entry['paths'].items():
                    if args.substring.casefold() in path.casefold():
                        print(group, item['original'], path, sep='\t')
                        seen = True
            if not seen:
                parser.error('No matching path')
        elif args.action == 'group':
            if args.group not in index['groups']:
                parser.error('Unknown group ID')
            print(json.dumps(index['groups'][args.group], sort_keys=True, indent=2))
        else:
            if args.original_blob not in index['versions']:
                parser.error('Supply a full original Git blob ID from find')
            sys.stdout.buffer.write(archive.read(member(args.original_blob)))


if __name__ == '__main__':
    main()
