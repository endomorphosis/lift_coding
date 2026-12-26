import Lean
import CountedTrace
open Lean

run_elab do
  for n in [`LegalCountedTrace.instBEqObject.beq, `LegalCountedTrace.instBEqEventFrame.beq,
            `LegalCountedTrace.instBEqTimeFrame.beq] do
    let .defnInfo info ← getConstInfo n | throwError "missing equality"
    logInfo m!"{n} {info.value.getUsedConstants.toList}"
    logInfo m!"{info.value}"

