import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0003
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 801631 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "requested" [] t) t)) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "serial_roll_replaced" [] t) triggerTick) → (i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 2 ∧ (fun t => i.atom "reissue in duplicate" [i.constant "licensing desk", i.constant "replacement coupon"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":192,\"source_id\":\"phrase-action-eval/0048-action-model-27\",\"start_char\":0}"
end LegalCalendar.Candidate0003
