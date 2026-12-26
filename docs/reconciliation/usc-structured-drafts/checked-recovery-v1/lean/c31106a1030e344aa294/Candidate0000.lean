import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the notice is sealed"] t) t) ∧ (¬ (((fun t => i.atom "declared_qualifier" [i.constant "the chamber is closed"] t) t)))) → (i.modal "deontic:O" [] (some "explicit-clock:day") (fun origin => ∃ u, origin ≤ u ∧ u ≤ origin + 2 ∧ (fun t => i.atom "retain" [i.constant "Agency", i.constant "records"] t) u)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":183,\"source_id\":\"qualifier-swap\",\"start_char\":0}"
def qualifiedLegalFormula_1 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the file is valid"] t) t) ∧ (¬ (((fun t => i.atom "declared_qualifier" [i.constant "the office is closed"] t) t)))) → (i.modal "deontic:O" [] (some "explicit-clock:day") (fun origin => ∃ u, origin ≤ u ∧ u ≤ origin + 1 ∧ (fun t => i.atom "file" [i.constant "Board", i.constant "notices"] t) u)) t)
def originalFormulaProvenance_1 : String := "{\"citation\":null,\"end_char\":183,\"source_id\":\"qualifier-swap\",\"start_char\":0}"
end LegalCalendar.Candidate0000
