import Lean
import CountedTrace
open Lean LegalCountedTrace

def countedReferenceSuccessor : Option Nat :=
  match Nat.blt (origin + 1) frames.length with
  | true => some (origin + 1)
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
    if !left.value.eqv right.value then
      logInfo m!"original: {repr left.value}"
      logInfo m!"reference: {repr right.value}"
