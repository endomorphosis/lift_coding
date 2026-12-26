import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the agenda is complete"] t) t)))) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "dictate" [i.constant "Dársena Hearing Clerk", i.constant "the witness summary"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":96,\"source_id\":\"object-presence-train-ec5bb2378c0c74fb4f97c181\",\"start_char\":0}"
end LegalCalendar.Candidate0006
