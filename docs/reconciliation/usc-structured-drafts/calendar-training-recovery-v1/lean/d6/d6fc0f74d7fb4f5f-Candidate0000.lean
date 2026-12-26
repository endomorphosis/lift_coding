import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 789356 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "requested" [] t) t)) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "cargo_count_entered" [] t) triggerTick) → (i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 2 ∧ (fun t => i.atom "notarize" [i.constant "scrivener", i.constant "tallysheet"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":166,\"source_id\":\"phrase-role-eval/0029-model-output-24\",\"start_char\":0}"
end LegalCalendar.Candidate0000
