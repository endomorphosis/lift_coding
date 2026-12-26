import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 855822 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "warp gauges align" [] t) t) ∧ (¬ (((fun t => i.atom "shuttle teeth are fractured" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "loom_card_stamped" [] t) triggerTick) → (i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 3 ∧ (fun t => i.atom "varnish" [i.constant "loomkeeper", i.constant "cedar heddle"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":218,\"source_id\":\"qualfresh-cedar-both-modality-6\",\"start_char\":0}"
end LegalCalendar.Candidate0006
