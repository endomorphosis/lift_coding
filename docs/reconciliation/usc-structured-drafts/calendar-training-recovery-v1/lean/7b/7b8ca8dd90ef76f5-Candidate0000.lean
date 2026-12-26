import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 813557 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ((¬ (((fun t => i.atom "an appeal is pending" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "inventory_posted" [] t) triggerTick) → (i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 4 ∧ (fun t => i.atom "inspect" [i.constant "auditor", i.constant "equipment"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":376,\"source_id\":\"calendar-document-3058\",\"start_char\":0}"
def effectiveFromActive_1 : Nat → Prop := fun t => 1 ≤ t ∧ 813556 ≤ t
def qualifiedLegalFormula_1 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_1 t → ((fun t => (((fun t => i.atom "a witness is available" [] t) t) ∧ (¬ (((fun t => i.atom "the site is closed" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "visit_scheduled" [] t) triggerTick) → (i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 2 ∧ (fun t => i.atom "inspect" [i.constant "auditor", i.constant "warehouse"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_1 : String := "{\"citation\":null,\"end_char\":376,\"source_id\":\"calendar-document-3058\",\"start_char\":0}"
end LegalCalendar.Candidate0000
