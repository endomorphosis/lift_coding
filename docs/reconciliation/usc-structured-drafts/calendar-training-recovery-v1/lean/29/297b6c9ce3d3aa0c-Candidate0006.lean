import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 790236 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "the screen is locked" [] t) t) ∧ (¬ (((fun t => i.atom "the clerk is absent" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "objection_entered" [] t) triggerTick) → (i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 6 ∧ (fun t => i.atom "review" [i.constant "registrar", i.constant "appeal"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":373,\"source_id\":\"calendar-document-6839\",\"start_char\":0}"
def effectiveFromActive_1 : Nat → Prop := fun t => 1 ≤ t ∧ 790233 ≤ t
def qualifiedLegalFormula_1 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_1 t → ((fun t => (((fun t => i.atom "the request is valid" [] t) t)) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "mail_entered" [] t) triggerTick) → (i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 1 ∧ (fun t => i.atom "review" [i.constant "registrar", i.constant "notice"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_1 : String := "{\"citation\":null,\"end_char\":373,\"source_id\":\"calendar-document-6839\",\"start_char\":0}"
end LegalCalendar.Candidate0006
