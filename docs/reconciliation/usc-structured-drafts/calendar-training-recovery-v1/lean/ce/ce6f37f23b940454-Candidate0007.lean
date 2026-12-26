import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the appeal log is closed"] t) t)))) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "call" [i.constant "Fallowwick Intake Steward", i.constant "back"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":83,\"source_id\":\"object-presence-train-b30d216a8bc6870a200d2817\",\"start_char\":0}"
end LegalCalendar.Candidate0007
