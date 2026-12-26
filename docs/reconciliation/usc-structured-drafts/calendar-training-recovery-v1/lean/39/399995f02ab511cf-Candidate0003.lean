import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0003
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the authorization is active"] t) t)))) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "question" [i.constant "Phira Hall Mediator", i.constant "Vora Kestrel Clerk"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":94,\"source_id\":\"reranker-norm-eff37f73033cbb48fc8fee2f\",\"start_char\":0}"
end LegalCalendar.Candidate0003
