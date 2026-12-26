import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0014
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 758244 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "requested" [] t) t)) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "ledger_delivered" [] t) triggerTick) → (i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 2 ∧ (fun t => i.atom "publish" [i.constant "office", i.constant "record"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":156,\"source_id\":\"kernel-holdout/0016-14\",\"start_char\":0}"
end LegalCalendar.Candidate0014
