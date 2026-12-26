import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0004
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the report arrives"] t) t)) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "carry" [i.constant "Gliwen Exhibit Board", i.constant "the written balance"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":87,\"source_id\":\"reranker-norm-c1fe323a06f3b7d1c9bdf0a7\",\"start_char\":0}"
end LegalCalendar.Candidate0004
