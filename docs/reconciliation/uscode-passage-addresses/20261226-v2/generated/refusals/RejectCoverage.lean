import IPFSLogic.USCode.PassageCoverage

/- Verify AP1 packets and an independently supplied physical byte ledger.
   All three files use NUL-terminated UTF-8 fields. Source triples are
   edition, physical ID, text. Each ledger header repeats the two IDs,
   byte size and piece count. Every piece is a zero-based block ordinal,
   P or B, start, stop, literal bytes. P is padding. B is a body. The
   caller verifies archive membership and cryptographic digests.
   This reader compares the full byte strings, not their fingerprints. -/
set_option autoImplicit false
open IPFSLogic.USCode IPFSLogic.USCode.PassageCoverage
open IPFSLogic.USCode.PassageBank (Block Content)
open IPFSLogic.USCode.Surface (Text w)

private def requireField (ok : Bool) (why : String) : IO Unit := do
  unless ok do throw (IO.userError why)

private def loadFields (file : String) : IO (Array String) := do
  let data ← IO.FS.readBinFile file
  requireField (data.size > 0 && data.size ≤ 16777216) "file bounds"
  let some value := String.fromUTF8? data | throw (IO.userError "encoding")
  let fields := (value.splitOn "\x00").toArray
  requireField (fields.size > 1 && fields.size ≤ 524289 && fields.back? == some "") "framing"
  return fields.pop

private def atField (input : Array String) (pos : Nat) : IO String := do
  let some x := input[pos]? | throw (IO.userError "short input")
  return x

private def natural (input : Array String) (pos cap : Nat) : IO Nat := do
  let s ← atField input pos
  requireField (s.utf8ByteSize ≤ 7) "number length"
  let some x := s.toNat? | throw (IO.userError "number")
  requireField (x ≤ cap && toString x == s) "noncanonical number"
  return x

private def identifier (s : String) : Bool :=
  !s.isEmpty && s.utf8ByteSize ≤ 256 &&
    s.toList.all (fun c => c.toNat > 32 && c.toNat < 127)

private def unpack (xs : Array String) (i : Nat) : IO (Content × Nat) := do
  match ← atField xs i with
  | "L" => return (.layout,i+1)
  | "U" => return (.unresolved (w (← atField xs (i+1))),i+2)
  | "X" => return (.outside (w (← atField xs (i+1))),i+2)
  | "T" =>
    let n ← natural xs (i+1) 13
    let mut forms := #[]
    for j in [:n] do
      let some language := Passage.lookup (← atField xs (i+2+2*j)) |
        throw (IO.userError "language")
      let term ← atField xs (i+3+2*j)
      requireField (!term.isEmpty && term.utf8ByteSize ≤ 18000) "term size"
      forms := forms.push (Passage.Form.mk language (w term))
    let first :: rest := forms.toList | throw (IO.userError "empty alternatives")
    return (.terms first rest,i+2+2*n)
  | _ => throw (IO.userError "unknown content")

private def packet (xs : Array String) (start : Nat) : IO (Array Block × Nat) := do
  requireField ((← atField xs start) == "AP1") "packet type"
  let size ← natural xs (start+1) 2048
  requireField (size > 0 && start+2+2*size ≤ xs.size) "block count"
  let mut pos := start+2
  let mut result := #[]
  for _ in [:size] do
    let pad ← atField xs pos
    let (content,next) ← unpack xs (pos+1)
    result := result.push (Block.mk (w pad) content)
    pos := next
  return (result,pos)

/-- No digest is carried on this wire. Each row stores its full literal
    bytes. The comparison remains exact even with a constant label. -/
private def uncheckedLabel (_ : Text) : String := ""

private def ledger (d : StatuteIndex.Source) (blocks : Array Block)
    (fields : Array String) (start : Nat) : IO (List Row × Nat) := do
  let edition ← atField fields start
  let physical ← atField fields (start+1)
  let length ← natural fields (start+2) 524288
  let count ← natural fields (start+3) (2 * blocks.size)
  requireField (edition == d.edition && physical == d.physical && length == d.material.length)
    "source binding"
  requireField (count > 0 && start+4+5*count ≤ fields.size) "piece count"
  let source := document d uncheckedLabel
  let mut pieces := #[]
  for j in [:count] do
    let i := start+4+5*j
    let ordinal ← natural fields i blocks.size
    let some block := blocks[ordinal]? | throw (IO.userError "block index")
    let tag ← atField fields (i+1)
    requireField (tag == "P" || tag == "B") "piece kind"
    let first ← natural fields (i+2) length
    let stop ← natural fields (i+3) length
    let literal ← atField fields (i+4)
    requireField (first < stop && stop-first == literal.utf8ByteSize) "piece width"
    let data := w literal
    let isBody := tag == "B"
    let fragment : Fragment := ⟨ordinal,data,if isBody then some block.payload else none⟩
    let piece : IPFSLogic.SourcePartition.Piece :=
      ⟨source,first,stop,ordinal+1,if isBody then 1 else 0,uncheckedLabel data⟩
    pieces := pieces.push (Row.mk piece fragment)
  return (pieces.toList,start+4+5*count)

private def verifyBatch (sources packets spans : Array String) : IO ByteArray := do
  requireField (sources.size > 0 && sources.size % 3 == 0 && sources.size ≤ 6144) "source count"
  let mut seen := #[]
  let mut p := 0
  let mut l := 0
  let mut result := ByteArray.empty
  for i in [:sources.size / 3] do
    let edition ← atField sources (3*i)
    let physical ← atField sources (3*i+1)
    let text ← atField sources (3*i+2)
    requireField (identifier edition && identifier physical &&
      !seen.contains (edition,physical)) "identity"
    seen := seen.push (edition,physical)
    requireField (!text.isEmpty && text.utf8ByteSize ≤ 524288) "source width"
    let d : StatuteIndex.Source := ⟨edition,physical,w text⟩
    let (blocks,nextPacket) ← packet packets p
    requireField (text.utf8ByteSize * blocks.size ≤ 350000000) "work bound"
    let (table,nextLedger) ← ledger d blocks spans l
    requireField (agrees d uncheckedLabel blocks.toList table) "noncanonical packet or piece"
    let bytes := join (table.map Row.fragment)
    let recovered : ByteArray := ⟨(bytes.map Nat.toUInt8).toArray⟩
    requireField (recovered == text.toUTF8) "inverse"
    result := (result.append recovered).push 0
    p := nextPacket
    l := nextLedger
  requireField (p == packets.size && l == spans.size) "unused fields"
  return result

private def entry (args : List String) : IO Unit := do
  let [sources,packets,spans,dest] := args |
    throw (IO.userError "source AP1 ledger output")
  requireField (![sources,packets,spans].contains dest) "output alias"
  let result ← verifyBatch (← loadFields sources) (← loadFields packets) (← loadFields spans)
  IO.FS.withFile dest .writeNew fun h => do
    h.write result
    h.flush
  IO.println "complete"

private def reject (expected : String) (action : IO ByteArray) : IO Unit := do
  let message ← try
    let _ ← action
    pure "unexpected acceptance"
  catch err =>
    match err with
    | .userError s => pure s
    | _ => throw err
  requireField (message == expected) ("expected " ++ expected ++ ", got " ++ message)

def main (args : List String) : IO Unit := do
  requireField args.isEmpty "no arguments"
  let a := #["v","s","\tX!\u00a0"]
  let b := #["AP1","2","\t","U","X!","\u00a0","L"]
  let c := #["v","s","5","3","0","P","0","1","\t","0","B","1","3","X!","1","P","3","5","\u00a0"]
  requireField ((← verifyBatch a b c) == "\tX!\u00a0\x00".toUTF8) "control"
  let canonical := "noncanonical packet or piece"
  reject "source count" (verifyBatch #[] b c)
  reject "source count" (verifyBatch a.pop b c)
  reject "identity" (verifyBatch (a ++ a) (b ++ b) (c ++ c))
  reject "identity" (verifyBatch (a.set! 1 "") b c)
  reject "packet type" (verifyBatch a (b.set! 0 "AP2") c)
  reject "noncanonical number" (verifyBatch a (b.set! 1 "02") c)
  reject "number" (verifyBatch a (b.set! 1 "-1") c)
  reject "block count" (verifyBatch a (b.set! 1 "0") c)
  reject "short input" (verifyBatch a b.pop c)
  reject "unknown content" (verifyBatch a (b.set! 3 "Q") c)
  reject "source binding" (verifyBatch a b (c.set! 0 "w"))
  reject "source binding" (verifyBatch a b (c.set! 1 "q"))
  reject "source binding" (verifyBatch a b (c.set! 2 "4"))
  reject "piece count" (verifyBatch a b c.pop)
  reject "block index" (verifyBatch a b (c.set! 4 "2"))
  reject "piece kind" (verifyBatch a b (c.set! 5 "H"))
  reject "piece width" (verifyBatch a b (c.set! 7 "2"))
  reject canonical (verifyBatch a b (c.set! 9 "1"))
  reject canonical (verifyBatch a b (c.set! 10 "P"))
  reject canonical (verifyBatch a b (c.set! 13 "Y!"))
  reject canonical (verifyBatch a b ((c.set! 11 "2").set! 12 "4"))
  reject canonical (verifyBatch a (b.set! 3 "X") c)
  reject canonical (verifyBatch a (b.set! 4 "Y!") c)
  reject canonical (verifyBatch a (b.set! 2 " ") c)
  reject canonical (verifyBatch a b (c.set! 3 "2"))
  reject "unused fields" (verifyBatch a b (c.push ""))
  reject "unused fields" (verifyBatch a (b.push "") c)
  reject "empty alternatives" (verifyBatch a #["AP1","1","","T","0"] c)
  reject "language" (verifyBatch a #["AP1","1","","T","1","fake","p"] c)
  reject "term size" (verifyBatch a #["AP1","1","","T","1","modal",""] c)
  IO.println "controls passed"
