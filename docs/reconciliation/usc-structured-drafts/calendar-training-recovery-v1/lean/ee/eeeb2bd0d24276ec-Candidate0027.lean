import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0027
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 777602 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "authorized" [] t) t) ∧ (¬ (((fun t => i.atom "emergency" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "intake_confirmed" [] t) triggerTick) → (i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 8 ∧ (fun t => i.atom "bundle" [i.constant "panel_secretary", i.constant "hearing_packet"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":202,\"source_id\":\"open-vocabulary-eval/0044-readout-27\",\"start_char\":0}"
end LegalCalendar.Candidate0027
