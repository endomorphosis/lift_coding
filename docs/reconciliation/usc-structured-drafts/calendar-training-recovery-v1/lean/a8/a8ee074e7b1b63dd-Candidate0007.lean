import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the report arrives"] t) t)) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "carry forward" [i.constant "Gliwen Exhibit Board", i.constant "the written balance"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":95,\"source_id\":\"reranker-norm-ad23c1f49b2d9d75b45c5aed\",\"start_char\":0}"
end LegalCalendar.Candidate0007
