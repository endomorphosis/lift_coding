import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0002
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "identify Glador" [i.constant "Narven Quay Assessor", i.constant "Parcel Evaluator"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":63,\"source_id\":\"reranker-norm-501867391b2113ef2f3dc5cf\",\"start_char\":0}"
end LegalCalendar.Candidate0002
