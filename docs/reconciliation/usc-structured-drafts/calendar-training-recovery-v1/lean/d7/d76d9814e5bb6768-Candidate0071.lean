import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0071
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 741868 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "requested" [] t) t)) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "petition_signed" [] t) triggerTick) → (i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 5 ∧ (fun t => i.atom "file" [i.constant "board", i.constant "notice"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":155,\"source_id\":\"head-fit-23-F\",\"start_char\":0}"
end LegalCalendar.Candidate0071

namespace LegalCalendar.Candidate0071.ActionO
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 741868 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "requested" [] t) t)) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "petition_signed" [] t) triggerTick) → (i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 5 ∧ (fun t => i.atom "file" [i.constant "board", i.constant "notice"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":155,\"source_id\":\"head-fit-23-F\",\"start_char\":0}"
end LegalCalendar.Candidate0071.ActionO

namespace LegalCalendar.Candidate0071.ActionP
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 741868 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "requested" [] t) t)) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "petition_signed" [] t) triggerTick) → (i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 5 ∧ (fun t => i.atom "file" [i.constant "board", i.constant "notice"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":155,\"source_id\":\"head-fit-23-F\",\"start_char\":0}"
end LegalCalendar.Candidate0071.ActionP
