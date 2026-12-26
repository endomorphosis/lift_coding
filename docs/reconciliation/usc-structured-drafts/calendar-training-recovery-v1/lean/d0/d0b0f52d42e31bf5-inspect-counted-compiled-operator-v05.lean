import Lean
import CountedTrace
open Lean LegalCountedTrace

def countedReferenceSuccessor : Option Nat :=
  match Nat.blt (LegalCountedTrace.origin + 1) frames.length with
  | true => some (LegalCountedTrace.origin + 1)
  | false => loopStart
def countedReferenceNext : Option Bool :=
  match successor with
  | some position => (frames.drop position).head?.map detailWithinCap
  | none =>
    match incomplete with
    | true => none
    | false => some false

run_elab do
  for (original, reference) in [(`LegalCountedTrace.successor, `countedReferenceSuccessor),
                                (`LegalCountedTrace.nextDetailWithinCap, `countedReferenceNext)] do
    let .defnInfo left ← getConstInfo original | throwError "missing original declaration"
    let .defnInfo right ← getConstInfo reference | throwError "missing reference declaration"
    logInfo m!"{original} alpha eq to reference? {left.value.eqv right.value}"
    logInfo m!"original helpers: {left.value.getUsedConstants.toList.filter (fun n => original.isPrefixOf n)}"
    logInfo m!"reference helpers: {right.value.getUsedConstants.toList.filter (fun n => reference.isPrefixOf n)}"
    let names := left.value.getUsedConstants.toList.filter (fun n => original.isPrefixOf n)
    let pairs := names.map (fun n => (n, Name.str reference n.getString!))
    let normalize := fun (e : Expr) => e.replace fun expr =>
      match expr with
      | .const name levels => (pairs.lookup name).map fun replacement => .const replacement levels
      | _ => none
    logInfo m!"normalized body match: {(normalize left.value).eqv right.value}"
    if !((normalize left.value).eqv right.value) then
      let leftNames := (normalize left.value).getUsedConstants
      let rightNames := right.value.getUsedConstants
      logInfo m!"varying original constants: {leftNames.toList.filter (fun n => !rightNames.contains n)}"
      logInfo m!"varying reference constants: {rightNames.toList.filter (fun n => !leftNames.contains n)}"
    for (before, after) in pairs do
      let .defnInfo lhs ← getConstInfo before | throwError "missing helper"
      let .defnInfo rhs ← getConstInfo after | throwError "missing reference helper"
      logInfo m!"helper {before}: {(normalize lhs.value).eqv rhs.value}, type {(normalize lhs.type).eqv rhs.type}, levels {lhs.levelParams == rhs.levelParams}"
