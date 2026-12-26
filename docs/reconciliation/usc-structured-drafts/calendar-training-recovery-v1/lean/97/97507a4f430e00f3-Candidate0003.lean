import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0003
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 791341 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "authorized" [] t) t) ∧ (¬ (((fun t => i.atom "outage" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "waybill_returned" [] t) triggerTick) → (i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 5 ∧ (fun t => i.atom "initial" [i.constant "depot evening purser", i.constant "loading winter stowlist"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":214,\"source_id\":\"phrase-role-eval/0018-model-output-15\",\"start_char\":0}"
end LegalCalendar.Candidate0003
