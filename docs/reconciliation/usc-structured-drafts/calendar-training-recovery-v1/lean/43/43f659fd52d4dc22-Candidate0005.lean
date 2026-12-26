import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 790079 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ((¬ (((fun t => i.atom "emergency" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "shift_card_issued" [] t) triggerTick) → (i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 4 ∧ (fun t => i.atom "authenticate" [i.constant "rotation comptroller", i.constant "unlocked workfolio"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":192,\"source_id\":\"phrase-role-eval/0036-model-output-29\",\"start_char\":0}"
end LegalCalendar.Candidate0005
