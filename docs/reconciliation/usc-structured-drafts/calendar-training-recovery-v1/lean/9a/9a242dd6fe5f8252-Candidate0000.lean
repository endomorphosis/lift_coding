import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 814915 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "requested" [] t) t)) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "chart_case_opened" [] t) triggerTick) → (i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 1 ∧ (fun t => i.atom "redraw" [i.constant "district contour géomètre", i.constant "estuary plates"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":186,\"source_id\":\"width-transfer-heldout/021-action-model-12\",\"start_char\":0}"
end LegalCalendar.Candidate0000
