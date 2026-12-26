import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0012
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 766704 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "authorized" [] t) t) ∧ (¬ (((fun t => i.atom "emergency" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "brief_acknowledged" [] t) triggerTick) → (i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 9 ∧ (fun t => i.atom "retain" [i.constant "inspector", i.constant "notice"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":186,\"source_id\":\"kernel-holdout/0005-12\",\"start_char\":0}"
end LegalCalendar.Candidate0012
