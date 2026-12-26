import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "notify" [i.constant "The Dunvale Load Examiner", i.constant "the Kelmar Pier Warden"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":61,\"source_id\":\"contrast-norm-8dd4b003772769e39964ce45\",\"start_char\":0}"
end LegalCalendar.Candidate0007
