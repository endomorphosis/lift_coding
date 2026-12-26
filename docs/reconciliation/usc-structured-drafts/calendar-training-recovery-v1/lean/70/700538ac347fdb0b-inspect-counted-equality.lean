import Lean
import CountedTrace
open Lean

run_elab do
  for n in [`LegalCountedTrace.instBEqObject, `LegalCountedTrace.instBEqEventFrame,
            `LegalCountedTrace.instBEqTimeFrame] do
    let .defnInfo info ← getConstInfo n | throwError "missing equality"
    logInfo m!"{n} {info.value.getUsedConstants.toList}"
    logInfo m!"{info.value}"

namespace CountedReferenceEquality
deriving instance BEq for LegalCountedTrace.Object
deriving instance BEq for LegalCountedTrace.EventFrame
deriving instance BEq for LegalCountedTrace.TimeFrame

run_elab do
  for n in [`CountedReferenceEquality.instBEqObject, `CountedReferenceEquality.instBEqEventFrame,
            `CountedReferenceEquality.instBEqTimeFrame] do
    let .defnInfo info ← getConstInfo n | throwError "missing reference equality"
    logInfo m!"{n} {info.value.getUsedConstants.toList}"
    logInfo m!"{info.value}"
end CountedReferenceEquality
