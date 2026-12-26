import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0003
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "identify" [i.constant "Glador Parcel Evaluator", i.constant "Narven Quay Assessor"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":63,\"source_id\":\"reranker-norm-fae15cce1b76894d0d5f5414\",\"start_char\":0}"
end LegalCalendar.Candidate0003
