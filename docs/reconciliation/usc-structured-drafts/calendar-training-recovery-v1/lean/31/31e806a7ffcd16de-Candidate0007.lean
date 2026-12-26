import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 832448 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ((¬ (((fun t => i.atom "an order is stayed" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "entry_certified" [] t) triggerTick) → (i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 7 ∧ (fun t => i.atom "publish" [i.constant "commissioner", i.constant "report"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":352,\"source_id\":\"calendar-document-2815\",\"start_char\":0}"
def effectiveFromActive_1 : Nat → Prop := fun t => 1 ≤ t ∧ 832447 ≤ t
def qualifiedLegalFormula_1 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_1 t → ((fun t => (((fun t => i.atom "the hearing is open" [] t) t)) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "decision_announced" [] t) triggerTick) → (i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 5 ∧ (fun t => i.atom "file a copy" [i.constant "commissioner", i.constant "report"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_1 : String := "{\"citation\":null,\"end_char\":352,\"source_id\":\"calendar-document-2815\",\"start_char\":0}"
end LegalCalendar.Candidate0007
