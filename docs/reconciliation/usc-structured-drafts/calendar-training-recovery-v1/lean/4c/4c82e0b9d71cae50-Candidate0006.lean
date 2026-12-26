import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "lock down" [i.constant "Dorvessa Sample Warden", i.constant "the quartz cabinet"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":57,\"source_id\":\"fictional-joint-holdout-767837dc080dcbccb2089611\",\"start_char\":0}"
end LegalCalendar.Candidate0006
