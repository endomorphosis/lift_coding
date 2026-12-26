import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0001
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 785645 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "requested" [] t) t)) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "docket_number_reserved" [] t) triggerTick) → (i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 9 ∧ (fun t => i.atom "annotate_copy" [i.constant "records_custodian", i.constant "intake_summary"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":187,\"source_id\":\"role-reward-eval/0003-prediction-1\",\"start_char\":0}"
end LegalCalendar.Candidate0001
