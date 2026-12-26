import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0001
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "assist" [i.constant "Xandrel", i.constant "The Yarlwick Desk Supervisor."] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":48,\"source_id\":\"ranktrain-norm-3a9adfef4f24379c4757569f\",\"start_char\":0}"
end LegalCalendar.Candidate0001
