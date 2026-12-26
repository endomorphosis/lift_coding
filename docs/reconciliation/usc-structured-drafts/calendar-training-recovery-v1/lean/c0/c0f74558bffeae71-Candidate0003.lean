import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0003
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 781725 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "requested" [] t) t)) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "tram_arrived" [] t) triggerTick) → (i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 2 ∧ (fun t => i.atom "retain" [i.constant "agency", i.constant "notice"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":155,\"source_id\":\"role-reward-eval/0034-prediction-27\",\"start_char\":0}"
end LegalCalendar.Candidate0003
