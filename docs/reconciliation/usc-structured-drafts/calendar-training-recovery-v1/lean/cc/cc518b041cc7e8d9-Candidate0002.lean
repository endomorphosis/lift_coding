import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0002
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the stairwell is sealed"] t) t)))) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "escort Ossi Circuit" [i.constant "Malune Bench Inspector", i.constant "Secretary"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":88,\"source_id\":\"reranker-norm-efebf94e03e8fb380be38de8\",\"start_char\":0}"
end LegalCalendar.Candidate0002
