import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0016
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 765243 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "requested" [] t) t) ∧ (¬ (((fun t => i.atom "outage" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "delegation_logged" [] t) triggerTick) → (i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 7 ∧ (fun t => i.atom "file" [i.constant "agency", i.constant "record"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":175,\"source_id\":\"kernel-holdout/0019-16\",\"start_char\":0}"
end LegalCalendar.Candidate0016
