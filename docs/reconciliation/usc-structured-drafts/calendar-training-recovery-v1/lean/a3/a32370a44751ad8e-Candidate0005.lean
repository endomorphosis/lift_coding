import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 817146 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "pattern_scroll_approved" [] t) triggerTick) → (i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 8 ∧ (fun t => i.atom "emboss manually" [i.constant "guild embroiderer", i.constant "canopy emblem"] t) responseTick)) triggerTick)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":163,\"source_id\":\"width-transfer-heldout/030-action-model-17\",\"start_char\":0}"
end LegalCalendar.Candidate0005
