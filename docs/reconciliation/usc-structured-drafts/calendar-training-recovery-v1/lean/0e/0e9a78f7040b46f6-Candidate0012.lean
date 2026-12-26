import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0012
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 830986 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "cargo will not move" [] t) t) ∧ (¬ (((fun t => i.atom "emergency" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "mooring_bell_registered" [] t) triggerTick) → (i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 3 ∧ (fun t => i.atom "reappraise" [i.constant "harbor dispute assessor", i.constant "timber claim"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":228,\"source_id\":\"wide-reward-heldout/030-modality-26\",\"start_char\":0}"
end LegalCalendar.Candidate0012
