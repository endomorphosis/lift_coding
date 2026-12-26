import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0001
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "application is complete"] t) t) ∧ ((fun t => i.atom "declared_qualifier" [i.constant "request is filed"] t) t) ∧ (¬ (((fun t => i.atom "declared_qualifier" [i.constant "inspection is pending"] t) t) ∨ ((fun t => i.atom "declared_qualifier" [i.constant "record is sealed"] t) t)))) → (i.modal "deontic:O" [] (some "explicit-clock:day") (fun origin => ∃ u, origin ≤ u ∧ u ≤ origin + 10 ∧ (fun t => i.atom "retain" [i.constant "agency", i.constant "dépôt record"] t) u)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":38,\"source_id\":\"flat:within\",\"start_char\":0}"
end LegalCalendar.Candidate0001
