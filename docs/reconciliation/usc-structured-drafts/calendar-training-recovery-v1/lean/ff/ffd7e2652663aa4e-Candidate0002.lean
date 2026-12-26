import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0002
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 793218 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "requested" [] t) t) ∧ (¬ (((fun t => i.atom "emergency" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "lantern_station_opened" [] t) triggerTick) → (i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 7 ∧ (fun t => i.atom "file" [i.constant "inspector", i.constant "notice"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":191,\"source_id\":\"phrase-role-eval/0032-model-output-26\",\"start_char\":0}"
end LegalCalendar.Candidate0002
