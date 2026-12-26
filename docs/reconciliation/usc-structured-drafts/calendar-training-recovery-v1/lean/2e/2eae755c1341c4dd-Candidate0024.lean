import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0024
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 774008 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "requested" [] t) t)) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "dispatch_started" [] t) triggerTick) → (i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 1 ∧ (fun t => i.atom "map" [i.constant "surveyor", i.constant "easement"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":155,\"source_id\":\"open-vocabulary-eval/0016-readout-24\",\"start_char\":0}"
end LegalCalendar.Candidate0024
