import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0009
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 784235 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ((¬ (((fun t => i.atom "outage" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "corridor_reopened" [] t) triggerTick) → (i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 6 ∧ (fun t => i.atom "file" [i.constant "board", i.constant "record"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":154,\"source_id\":\"role-reward-eval/0045-prediction-33\",\"start_char\":0}"
end LegalCalendar.Candidate0009
