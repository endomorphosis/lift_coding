import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0003
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:hour") (fun origin => ∀ u, origin ≤ u → u ≤ origin + 2 → (¬ (((fun t => i.atom "declared_qualifier" [i.constant "facility is closed"] t) u)) → (fun t => i.atom "retain" [i.constant "agency", i.constant "record"] t) u)))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":40,\"source_id\":\"flat:per-tick\",\"start_char\":0}"
end LegalCalendar.Candidate0003
