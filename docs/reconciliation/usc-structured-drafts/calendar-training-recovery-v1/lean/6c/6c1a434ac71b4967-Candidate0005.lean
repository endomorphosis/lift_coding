import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:day") (fun origin => ∃ u, origin ≤ u ∧ u ≤ origin + 8 ∧ (fun t => i.atom "submit" [i.constant "The Records Steward", i.constant "audit packets"] t) u))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":65,\"source_id\":\"natural-534ad1cf6ebaad28\",\"start_char\":0}"
end LegalCalendar.Candidate0005
