import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0015
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 775940 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "authorized" [] t) t) ∧ (¬ (((fun t => i.atom "outage" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "review_concluded" [] t) triggerTick) → (i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 4 ∧ (fun t => i.atom "retain" [i.constant "inspector", i.constant "notice"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":180,\"source_id\":\"open-vocabulary-eval/0038-readout-15\",\"start_char\":0}"
end LegalCalendar.Candidate0015
