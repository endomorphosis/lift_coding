import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0004
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the baffle is open"] t) t)))) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "photograph" [i.constant "Sondri Weave Clerk", i.constant "the weave card"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":75,\"source_id\":\"fictional-joint-holdout-3a8e281b48d7950f8c8afb3e\",\"start_char\":0}"
end LegalCalendar.Candidate0004
