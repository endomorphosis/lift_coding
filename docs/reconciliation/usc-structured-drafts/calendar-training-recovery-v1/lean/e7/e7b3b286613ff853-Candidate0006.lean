import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 829916 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "authorized" [] t) t) ∧ (¬ (((fun t => i.atom "ballots must remain sealed" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "sunken_stair_cleared" [] t) triggerTick) → (i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 2 ∧ (fun t => i.atom "countersign promptly" [i.constant "district notary", i.constant "ward petition"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":236,\"source_id\":\"wide-reward-heldout/024-modality-20\",\"start_char\":0}"
end LegalCalendar.Candidate0006
