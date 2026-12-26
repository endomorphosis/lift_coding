import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the authorization is active"] t) t)))) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "question Phira" [i.constant "Vora Kestrel Clerk", i.constant "Hall Mediator"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":94,\"source_id\":\"reranker-norm-a382fbeeb47c91ba0dbd075e\",\"start_char\":0}"
end LegalCalendar.Candidate0007
