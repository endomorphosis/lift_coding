import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0018
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 775940 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "authorized" [] t) t) ∧ (¬ (((fun t => i.atom "outage" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "review_concluded" [] t) triggerTick) → (i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 4 ∧ (fun t => i.atom "label" [i.constant "curator", i.constant "parcel"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":177,\"source_id\":\"open-vocabulary-eval/0043-readout-18\",\"start_char\":0}"
end LegalCalendar.Candidate0018
