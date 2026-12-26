import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "notify" [i.constant "The Kelmar Pier Warden", i.constant "the Dunvale Load Examiner"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":61,\"source_id\":\"contrast-norm-c95a0e5d004e46e0ba6a42ba\",\"start_char\":0}"
end LegalCalendar.Candidate0005
