import Lean
import CountedTrace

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


private def countedName (leaf : String) : Name :=
  Name.str `LegalCountedTrace leaf

private def countedOwner : Elab.Term.TermElabM ModuleIdx := do
  let env ← getEnv
  let some owner := env.getModuleIdx? `CountedTrace | throwError "missing CountedTrace module"
  let imports := env.header.moduleData[owner.toNat]!.imports.toList.map (·.module)
  unless imports.filter (· != `Init) == [] do
    throwError "unexpected direct CountedTrace imports"
  return owner

private def countedOwns (owner : ModuleIdx) (name : Name) : Elab.Term.TermElabM Unit := do
  unless (← getEnv).getModuleIdxFor? name == some owner do
    throwError "counted declaration is not owned by CountedTrace"

private def countedValue (owner : ModuleIdx) (leaf : String) : Elab.Term.TermElabM Expr := do
  let name := countedName leaf
  countedOwns owner name
  let .defnInfo info ← getConstInfo name | throwError "expected a counted trace definition"
  if info.value.hasLooseBVars || info.value.hasFVar || info.value.hasMVar then
    throwError "counted trace declaration is not closed"
  return info.value

private def countedVector (value : Expr) (limit : Nat) : Elab.Term.TermElabM Json := do
  -- Lean splits large literal lists into let-bound blocks.
  let mut tail ← Lean.Meta.zetaReduce value (zetaDelta := false) (beta := false)
  let mut items := #[]
  for _ in [:limit + 1] do
    let fn := tail.getAppFn
    let args := tail.getAppArgs
    if fn.isConstOf ``List.nil && args.size == 1 then
      return toJson items
    unless fn.isConstOf ``List.cons && args.size == 3 && items.size < limit do
      throwError "expected a bounded literal list in CountedTrace"
    items := items.push (← exprJson args[1]!)
    tail := args[2]!
  throwError "counted trace list exceeds its bound"

private def countedConstructors (owner : ModuleIdx) (leaf : String) :
    Elab.Term.TermElabM Json := do
  let name := countedName leaf
  countedOwns owner name
  let .inductInfo info ← getConstInfo name | throwError "expected a finite counted carrier"
  unless info.numParams == 0 && info.numIndices == 0 do
    throwError "counted carrier must have no parameters or indices"
  for constructor in info.ctors do
    countedOwns owner constructor
    let .ctorInfo ctor ← getConstInfo constructor | throwError "expected a constructor"
    unless ctor.numParams == 0 && ctor.numFields == 0 do
      throwError "counted carrier constructors must be nullary"
  return toJson (info.ctors.map Name.toString)

def observeCountedTrace (scalars : List String) (vectors : List (String × Nat))
    (carriers : List String) (path : String) : Elab.Term.TermElabM Unit := do
  let owner ← countedOwner
  for leaf in ["membersAt", "detailsAt", "memberWithinCap", "detailWithinCap",
      "detailImpliesMember", "successor", "nextDetailWithinCap"] do
    let _ ← countedValue owner leaf
  let values ← scalars.mapM fun leaf => do
    return (leaf, ← exprJson (← countedValue owner leaf))
  let lists ← vectors.mapM fun (leaf, limit) => do
    return (leaf, ← countedVector (← countedValue owner leaf) limit)
  let names ← carriers.mapM fun leaf => do
    return (leaf, ← countedConstructors owner leaf)
  IO.FS.writeFile path ((Json.mkObj (values ++ lists ++ names)).compress ++ "\n")
end CorpusPreservationElaboration

run_elab CorpusPreservationElaboration.observeCountedTrace ["fixedActor", "maximum", "sourceTraceId", "requestSha256", "origin", "loopStart", "incomplete"] [("objectNames", 64), ("eventFrameNames", 128), ("timeFrameNames", 128), ("objects", 64), ("traceEventIds", 128), ("frames", 128), ("memberRows", 2048), ("detailRows", 2048)] ["Object", "EventFrame", "TimeFrame"] "observed-counted-trace.json"
