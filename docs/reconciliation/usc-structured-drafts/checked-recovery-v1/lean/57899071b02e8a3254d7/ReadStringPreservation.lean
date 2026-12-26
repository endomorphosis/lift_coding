import Lean
import LegalMixedRelationalAstPreservation

set_option maxRecDepth 1024
open Lean in
private def legalStringReadbackList (value : Expr) (limit : Nat) :
    MetaM (Array Expr) := do
  let mut tail := value
  let mut values := #[]
  for _ in [:limit + 1] do
    tail ← Meta.whnf tail
    let ctor := tail.getAppFn
    let args := tail.getAppArgs
    if ctor.isConstOf ``List.nil && args.size == 1 then
      return values
    unless ctor.isConstOf ``List.cons && args.size == 3 && values.size < limit do
      throwError "expected a bounded literal list in compiled LegalIR"
    values := values.push args[1]!
    tail := args[2]!
  throwError "compiled LegalIR list exceeds its bound"

open Lean in
private def legalStringReadbackString (value : Expr) : MetaM String := do
  let value ← Meta.zetaReduce value
  let value ← if (Meta.getStringValue? value).isSome || value.getAppFn.isConstOf ``String.ofList then
    pure value
  else
    Meta.whnf value
  if let some text := Meta.getStringValue? value then
    return text
  let_expr String.ofList chars := value |
    throwError "expected a literal compiled String, got {value.getAppFn}"
  let chars ← legalStringReadbackList chars 4096
  let chars ← chars.mapM fun item => do
    let_expr Char.ofNat raw := item | throwError "expected a literal Unicode scalar"
    let some code ← Meta.getNatValue? raw | throwError "expected a Unicode scalar value"
    unless code <= 0x10ffff && (code < 0xd800 || 0xdfff < code) do
      throwError "invalid Unicode scalar in compiled LegalIR"
    return Char.ofNat code
  return String.ofList chars.toList

open Lean LegalMixedRelationalAstPreservation in
private partial def legalStringReadbackJson (value : Expr) (fuel : Nat) : MetaM Json := do
  if fuel == 0 then
    throwError "compiled LegalIR exceeds the value depth bound"
  let value ← Meta.whnf value
  let ctor := value.getAppFn
  let args := value.getAppArgs
  if ctor.isConstOf ``NativeValue.null && args.isEmpty then
    return Json.null
  if ctor.isConstOf ``NativeValue.string && args.size == 1 then
    return toJson (← legalStringReadbackString args[0]!)
  if ctor.isConstOf ``NativeValue.array && args.size == 1 then
    let values ← legalStringReadbackList args[0]! 1024
    return Json.arr (← values.mapM fun item => legalStringReadbackJson item (fuel - 1))
  if ctor.isConstOf ``NativeValue.object && args.size == 1 then
    let pairs ← legalStringReadbackList args[0]! 64
    let mut fields : List (String × Json) := []
    for pair in pairs do
      let_expr Prod.mk _ _ key field := (← Meta.whnf pair) |
        throwError "expected a named compiled LegalIR field"
      let key ← legalStringReadbackString key
      if (fields.lookup key).isSome then
        throwError "duplicate compiled LegalIR field"
      fields := (key, ← legalStringReadbackJson field (fuel - 1)) :: fields
    return Json.mkObj fields
  throwError "unexpected compiled LegalIR value constructor"

open Lean in
private def observeLegalStringReadback (modules : List (Name × List Name))
    (instanceModule : Name) (path : String) : Elab.Term.TermElabM Unit := do
  let env ← getEnv
  for (name, expected) in modules do
    let some owner := env.getModuleIdx? name | throwError "missing compiled LegalIR module"
    let imports := env.header.moduleData[owner.toNat]!.imports.toList.map (·.module)
    unless imports.filter (· != `Init) == expected do
      throwError "compiled LegalIR direct imports differ"
  let name := Name.str instanceModule "typedMixedSourceValue"
  let some owner := env.getModuleIdx? instanceModule | throwError "missing LegalIR instance"
  unless env.getModuleIdxFor? name == some owner do
    throwError "compiled LegalIR value is not owned by its instance"
  let .defnInfo info ← getConstInfo name | throwError "expected a compiled LegalIR definition"
  if info.value.hasLooseBVars || info.value.hasFVar || info.value.hasMVar then
    throwError "compiled LegalIR value is not closed"
  let value ← Meta.withTransparency .all <| legalStringReadbackJson info.value 65
  IO.FS.writeFile path (value.compress ++ "\n")

run_elab observeLegalStringReadback [(`LegalMixedRelationalAstPreservation.Prelude, []), (`LegalMixedRelationalAstPreservation.Semantics, [`LegalMixedRelationalAstPreservation.Prelude]), (`LegalMixedRelationalAstPreservation.Instance526bc69f4c8596eeab3967851d486bde490545a17935738fdc05ff280704a1fa, [`LegalMixedRelationalAstPreservation.Semantics]), (`LegalMixedRelationalAstPreservation, [`LegalMixedRelationalAstPreservation.Instance526bc69f4c8596eeab3967851d486bde490545a17935738fdc05ff280704a1fa])] `LegalMixedRelationalAstPreservation.Instance526bc69f4c8596eeab3967851d486bde490545a17935738fdc05ff280704a1fa "observed-string-expression.json"
#print axioms LegalMixedRelationalAstPreservation.Instance526bc69f4c8596eeab3967851d486bde490545a17935738fdc05ff280704a1fa.mixed_typed_value_exact
#print axioms LegalMixedRelationalAstPreservation.Instance526bc69f4c8596eeab3967851d486bde490545a17935738fdc05ff280704a1fa.mixed_renderer_value_exact
#print axioms LegalMixedRelationalAstPreservation.Instance526bc69f4c8596eeab3967851d486bde490545a17935738fdc05ff280704a1fa.mixed_ast_closed
#print axioms LegalMixedRelationalAstPreservation.Instance526bc69f4c8596eeab3967851d486bde490545a17935738fdc05ff280704a1fa.mixed_denotation_matches_lowering
#print axioms LegalMixedRelationalAstPreservation.Instance526bc69f4c8596eeab3967851d486bde490545a17935738fdc05ff280704a1fa.mixed_role_denotation_matches_lowering
