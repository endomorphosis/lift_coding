import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 793218 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "requested" [] t) t) ∧ (¬ (((fun t => i.atom "emergency" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "lantern_station_opened" [] t) triggerTick) → (i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 7 ∧ (fun t => i.atom "transcribe" [i.constant "allocations timekeeper", i.constant "nightshift duty hourform"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":223,\"source_id\":\"phrase-role-eval/0020-model-output-17\",\"start_char\":0}"
end LegalCalendar.Candidate0005
