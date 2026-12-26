import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0001
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "check" [i.constant "Belenne Market Bureau", i.constant "the tally stubs"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":48,\"source_id\":\"contrast-norm-bea387687d546857e05c13b8\",\"start_char\":0}"
end LegalCalendar.Candidate0001
