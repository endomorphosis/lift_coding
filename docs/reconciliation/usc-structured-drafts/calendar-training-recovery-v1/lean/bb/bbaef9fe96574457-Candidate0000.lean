import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "lock" [i.constant "Dorvessa Sample Warden", i.constant "the quartz cabinet"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":52,\"source_id\":\"fictional-joint-holdout-15331540e4883af194bf5ad0\",\"start_char\":0}"
end LegalCalendar.Candidate0000
