import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the authorization is active"] t) t)))) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "question Vora Kestrel" [i.constant "Phira Hall Mediator", i.constant "Clerk"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":94,\"source_id\":\"reranker-norm-eff37f73033cbb48fc8fee2f\",\"start_char\":0}"
end LegalCalendar.Candidate0000
