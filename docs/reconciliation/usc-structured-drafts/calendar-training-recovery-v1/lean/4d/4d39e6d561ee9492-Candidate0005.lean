import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the stairwell is sealed"] t) t)))) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "escort" [i.constant "Ossi Circuit Secretary", i.constant "Malune Bench Inspector"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":88,\"source_id\":\"reranker-norm-9d7514f505effbed6e939d71\",\"start_char\":0}"
end LegalCalendar.Candidate0005
