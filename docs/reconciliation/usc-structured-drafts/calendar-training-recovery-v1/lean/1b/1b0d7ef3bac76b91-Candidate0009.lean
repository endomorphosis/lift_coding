import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0009
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 820178 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "authorized" [] t) t)) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "sluice_lever_marked" [] t) triggerTick) → (i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 5 ∧ (fun t => i.atom "docket under lamplight" [i.constant "aqueduct gatekeeper", i.constant "ceramic tally"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":195,\"source_id\":\"width-transfer-heldout/012-action-model-9\",\"start_char\":0}"
end LegalCalendar.Candidate0009
