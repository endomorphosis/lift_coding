import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0003
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 790079 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ((¬ (((fun t => i.atom "emergency" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "shift_card_issued" [] t) triggerTick) → (i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 4 ∧ (fun t => i.atom "authenticate" [i.constant "comptroller", i.constant "workfolio"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":174,\"source_id\":\"phrase-role-eval/0049-model-output-39\",\"start_char\":0}"
end LegalCalendar.Candidate0003
