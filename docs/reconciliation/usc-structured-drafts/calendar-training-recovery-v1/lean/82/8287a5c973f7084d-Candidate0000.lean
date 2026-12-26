import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the gate is closed"] t) t)))) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "take the checkout" [i.constant "Iskend Register Curator", i.constant "lists"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":82,\"source_id\":\"ranktrain-norm-6274ed3ec3effac87ce0b891\",\"start_char\":0}"
end LegalCalendar.Candidate0000
