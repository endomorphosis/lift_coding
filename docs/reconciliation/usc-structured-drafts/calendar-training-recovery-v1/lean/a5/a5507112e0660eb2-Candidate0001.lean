import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0001
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the storage drawer is closed"] t) t)))) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "set aside" [i.constant "Tavren Archive Custodian", i.constant "the linen docket"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":93,\"source_id\":\"reranker-norm-7a61005f571e966fd4614fda\",\"start_char\":0}"
end LegalCalendar.Candidate0001
