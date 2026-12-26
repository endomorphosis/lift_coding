import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0020
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 738944 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "authorized" [] t) t) ∧ (¬ (((fun t => i.atom "emergency" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "notice_received" [] t) triggerTick) → (i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 1 ∧ (fun t => i.atom "telvintorrinbal with gilnor" [i.constant "ithdelfin", i.constant "giledmal adfel orern"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":221,\"source_id\":\"phrase-modality-train/18/F\",\"start_char\":0}"
end LegalCalendar.Candidate0020

namespace LegalCalendar.Candidate0020.ActionO
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 738944 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "authorized" [] t) t) ∧ (¬ (((fun t => i.atom "emergency" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "notice_received" [] t) triggerTick) → (i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 1 ∧ (fun t => i.atom "telvintorrinbal with gilnor" [i.constant "ithdelfin", i.constant "giledmal adfel orern"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":221,\"source_id\":\"phrase-modality-train/18/F\",\"start_char\":0}"
end LegalCalendar.Candidate0020.ActionO

namespace LegalCalendar.Candidate0020.ActionP
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 738944 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "authorized" [] t) t) ∧ (¬ (((fun t => i.atom "emergency" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "notice_received" [] t) triggerTick) → (i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 1 ∧ (fun t => i.atom "telvintorrinbal with gilnor" [i.constant "ithdelfin", i.constant "giledmal adfel orern"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":221,\"source_id\":\"phrase-modality-train/18/F\",\"start_char\":0}"
end LegalCalendar.Candidate0020.ActionP
