import Lean
import LegalCalendar

namespace CorpusPreservationElaboration
open Lean

private def nameJson : Name → Json
  | .anonymous => Json.mkObj [("kind", toJson "anonymous")]
  | .str parent value => Json.mkObj [("kind", toJson "str"), ("parent", nameJson parent), ("value", toJson value)]
  | .num parent value => Json.mkObj [("kind", toJson "num"), ("parent", nameJson parent), ("value", toJson value)]

private partial def levelJson : Level → Elab.Term.TermElabM Json
  | .zero => pure <| Json.mkObj [("kind", toJson "zero")]
  | .succ value => do pure <| Json.mkObj [("kind", toJson "succ"), ("of", ← levelJson value)]
  | .max left right => do pure <| Json.mkObj [("kind", toJson "max"), ("left", ← levelJson left), ("right", ← levelJson right)]
  | .imax left right => do pure <| Json.mkObj [("kind", toJson "imax"), ("left", ← levelJson left), ("right", ← levelJson right)]
  | .param name => pure <| Json.mkObj [("kind", toJson "param"), ("name", nameJson name)]
  | .mvar _ => throwError "corpus type mismatch: unresolved universe metavariable"

private def binderJson : BinderInfo → Json
  | .default => toJson "default"
  | .implicit => toJson "implicit"
  | .strictImplicit => toJson "strictImplicit"
  | .instImplicit => toJson "instImplicit"

private partial def exprJson : Expr → Elab.Term.TermElabM Json
  | .bvar index => pure <| Json.mkObj [("kind", toJson "bvar"), ("index", toJson index)]
  | .sort level => do pure <| Json.mkObj [("kind", toJson "sort"), ("level", ← levelJson level)]
  | .const name levels => do
      pure <| Json.mkObj [("kind", toJson "const"), ("name", nameJson name), ("levels", toJson (← levels.mapM levelJson))]
  | .app fn arg => do
      pure <| Json.mkObj [("kind", toJson "app"), ("fn", ← exprJson fn), ("arg", ← exprJson arg)]
  | .lam name type body info => do
      pure <| Json.mkObj [("kind", toJson "lam"), ("binder_name", nameJson name), ("binder_info", binderJson info), ("binder_type", ← exprJson type), ("body", ← exprJson body)]
  | .forallE name type body info => do
      pure <| Json.mkObj [("kind", toJson "forallE"), ("binder_name", nameJson name), ("binder_info", binderJson info), ("binder_type", ← exprJson type), ("body", ← exprJson body)]
  | .letE name type value body nondep => do
      pure <| Json.mkObj [("kind", toJson "letE"), ("name", nameJson name), ("type", ← exprJson type), ("value", ← exprJson value), ("body", ← exprJson body), ("nondep", toJson nondep)]
  | .lit (.natVal value) => pure <| Json.mkObj [("kind", toJson "natVal"), ("value", toJson value)]
  | .lit (.strVal value) => pure <| Json.mkObj [("kind", toJson "strVal"), ("value", toJson value)]
  | .proj name index value => do
      pure <| Json.mkObj [("kind", toJson "proj"), ("name", nameJson name), ("index", toJson index), ("value", ← exprJson value)]
  | .fvar _ => throwError "corpus type mismatch: unresolved free variable"
  | .mvar _ => throwError "corpus type mismatch: unresolved expression metavariable"
  | .mdata _ _ => throwError "corpus type mismatch: expression metadata outside closed observation profile"


private def closedValue (name : Name) : Elab.Term.TermElabM Expr := do
  let .defnInfo info ← getConstInfo name | throwError "expected a calendar definition"
  if info.value.hasLooseBVars || info.value.hasFVar || info.value.hasMVar then
    throwError "calendar declaration is not closed"
  Lean.Core.betaReduce info.value

def requireCalendarModules (expected : List Name) : Elab.Term.TermElabM Unit := do
  let env ← getEnv
  let some root := env.getModuleIdx? `LegalCalendar | throwError "expected compiled calendar root"
  let imports := env.header.moduleData[root.toNat]!.imports.toList.map (·.module)
  unless imports.filter (· != `Init) == expected do
    throwError "compiled calendar root imports differ from the selected inventory"

def readCalendarModule (moduleName : Name) (path : String) (readActivation : Bool) :
    Elab.Term.TermElabM Unit := do
  let record ← try
    let env ← getEnv
    let some owner := env.getModuleIdx? moduleName | throwError "expected compiled calendar module"
    let declarations := env.header.moduleData[owner.toNat]!.constNames
    let ownedWithPrefix := fun (stem : String) (name : Name) => match name with
      | .str parentName leaf => parentName == moduleName && leaf.startsWith stem
      | _ => false
    let qualified := declarations.filter (ownedWithPrefix "qualifiedLegalFormula_")
    if qualified.isEmpty || qualified.size > 64 then
      throwError "calendar module has no bounded complete formula inventory"
    if !readActivation && declarations.any (ownedWithPrefix "effectiveFromActive_") then
      throwError "flat readback requires declarations without an effective-date activation"
    let mut formulas := #[]
    for index in [:qualified.size] do
      let formula := Name.str moduleName ("qualifiedLegalFormula_" ++ toString index)
      unless env.getModuleIdxFor? formula == some owner do
        throwError "calendar declaration is missing from its original module"
      let values ← if readActivation then do
        let active := Name.str moduleName ("effectiveFromActive_" ++ toString index)
        unless env.getModuleIdxFor? active == some owner do
          throwError "calendar activation is missing from its original module"
        pure [("activation_name", toJson active.toString), ("activation", ← exprJson (← closedValue active))]
      else
        pure []
      formulas := formulas.push <| Json.mkObj ([
        ("formula_name", toJson formula.toString), ("formula", ← exprJson (← closedValue formula))] ++ values)
    pure <| Json.mkObj [("formulas", toJson formulas)]
  catch _ => pure <| Json.mkObj [("unsupported", toJson true)]
  IO.FS.writeFile path (record.compress ++ "\n")
end CorpusPreservationElaboration

run_elab CorpusPreservationElaboration.requireCalendarModules [`LegalCalendar.Candidate0000, `LegalCalendar.Candidate0001, `LegalCalendar.Candidate0002, `LegalCalendar.Candidate0003, `LegalCalendar.Candidate0004]
run_elab CorpusPreservationElaboration.readCalendarModule `LegalCalendar.Candidate0000 "observed-0000.json" false
run_elab CorpusPreservationElaboration.readCalendarModule `LegalCalendar.Candidate0001 "observed-0001.json" false
run_elab CorpusPreservationElaboration.readCalendarModule `LegalCalendar.Candidate0002 "observed-0002.json" false
run_elab CorpusPreservationElaboration.readCalendarModule `LegalCalendar.Candidate0003 "observed-0003.json" false
run_elab CorpusPreservationElaboration.readCalendarModule `LegalCalendar.Candidate0004 "observed-0004.json" false
