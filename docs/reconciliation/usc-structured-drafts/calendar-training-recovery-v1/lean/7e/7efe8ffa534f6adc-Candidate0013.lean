import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0013
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 760801 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "authorized" [] t) t) ∧ (¬ (((fun t => i.atom "outage" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "stamp_cancelled" [] t) triggerTick) → (i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 5 ∧ (fun t => i.atom "publish" [i.constant "inspector", i.constant "report"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":181,\"source_id\":\"kernel-holdout/0010-13\",\"start_char\":0}"
end LegalCalendar.Candidate0013
