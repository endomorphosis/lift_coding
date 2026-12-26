import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the gate is closed"] t) t)))) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "take back" [i.constant "Iskend Register Curator", i.constant "the checkout lists"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":87,\"source_id\":\"ranktrain-norm-3d78563e4114e9a48895a358\",\"start_char\":0}"
end LegalCalendar.Candidate0007
