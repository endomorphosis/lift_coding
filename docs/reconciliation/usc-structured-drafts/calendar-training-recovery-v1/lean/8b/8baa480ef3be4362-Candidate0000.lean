import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the bay is unavailable"] t) t)))) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "file" [i.constant "Glassfern Circuit Clerk", i.constant "the copper receipt"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":82,\"source_id\":\"object-presence-train-081abf7021ff9becbcbfc5e5\",\"start_char\":0}"
end LegalCalendar.Candidate0000
