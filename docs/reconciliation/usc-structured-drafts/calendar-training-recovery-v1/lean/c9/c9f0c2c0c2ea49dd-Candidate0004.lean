import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0004
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "check over" [i.constant "Belenne Market Bureau", i.constant "the tally stubs"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":53,\"source_id\":\"contrast-norm-f90d877abc4a3e386b44f46f\",\"start_char\":0}"
end LegalCalendar.Candidate0004
