import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0009
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 868126 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "the frame may flex" [] t) t)) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "yard_glazing_counted" [] t) triggerTick) → (i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 9 ∧ (fun t => i.atom "polish with chalk" [i.constant "municipal salvage glazier", i.constant "peridot pane"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":203,\"source_id\":\"qualfresh-peridot-condition_only-modality-23\",\"start_char\":0}"
end LegalCalendar.Candidate0009
