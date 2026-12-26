import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0011
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 816898 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "requested" [] t) t)) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "gazebo_pitch_confirmed" [] t) triggerTick) → (i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 3 ∧ (fun t => i.atom "laminate on site" [i.constant "café market steward", i.constant "vendor credential"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":195,\"source_id\":\"retention-repair-eval/0035-modality-25\",\"start_char\":0}"
end LegalCalendar.Candidate0011
