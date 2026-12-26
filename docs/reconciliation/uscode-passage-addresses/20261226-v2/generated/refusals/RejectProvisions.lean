import IPFSLogic.ProvisionProse

/- Decode a newline-separated list of controlled readings with no access
   to source texts, register entries or provenance keys. Keep repeated
   readings in order. A terminal newline adds an invalid empty input. -/
set_option autoImplicit false
open IPFSLogic

private def entry (args : List String) : IO Unit := do
  let (read,input,result) ← match args with
    | [input,result] => pure (Provision.Prose.transcribe,input,result)
    | ["explain",input,result] => pure (Provision.Prose.explain,input,result)
    | _ => throw (IO.userError "controlled output")
  if input == result then throw (IO.userError "duplicate file name")
  let body ← IO.FS.readBinFile input
  let some text := String.fromUTF8? body | throw (IO.userError "invalid UTF-8")
  let some rows := Provision.Prose.rows read (text.splitOn "\n") | throw (IO.userError "invalid rule")
  IO.FS.writeBinFile result (String.intercalate "\n" rows).toUTF8
  IO.println "complete"

private def refusal (args : List String) (reason : String) : IO Unit := do
  let why ← try
    entry args
    pure "unexpected acceptance"
  catch e =>
    match e with
    | .userError s => pure s
    | _ => throw e
  unless why == reason do throw (IO.userError ("expected " ++ reason ++ ", got " ++ why))
  if ← System.FilePath.pathExists "out.bin" then throw (IO.userError "invalid output")

def main (args : List String) : IO Unit := do
  unless args.isEmpty do throw (IO.userError "no arguments")
  refusal ["explain","EmptyInterior.bin","out.bin"] "invalid rule"
  refusal ["explain","ExtraLine.bin","out.bin"] "invalid rule"
  refusal ["AmbiguousWhitespace.bin","out.bin"] "invalid rule"
  refusal ["explain","ExtraOperand.bin","out.bin"] "invalid rule"
  refusal ["explain","WireNumber.bin","out.bin"] "invalid rule"
  refusal ["explain","IllFormed.bin","out.bin"] "invalid UTF-8"
  refusal ["DroppedWord.bin","out.bin"] "invalid rule"
  refusal ["ProseTrue.bin","out.bin"] "invalid rule"
  IO.println "controls passed"
