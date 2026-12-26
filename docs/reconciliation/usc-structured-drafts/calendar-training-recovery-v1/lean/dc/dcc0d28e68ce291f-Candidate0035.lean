import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0035
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 737484 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "requested" [] t) t) ∧ (¬ (((fun t => i.atom "emergency" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "notice_received" [] t) triggerTick) → (i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 2 ∧ (fun t => i.atom "file" [i.constant "inspector", i.constant "record"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":184,\"source_id\":\"phrase-modality-train/23/F\",\"start_char\":0}"
end LegalCalendar.Candidate0035

namespace LegalCalendar.Candidate0035.ActionO
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 737484 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "requested" [] t) t) ∧ (¬ (((fun t => i.atom "emergency" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "notice_received" [] t) triggerTick) → (i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 2 ∧ (fun t => i.atom "file" [i.constant "inspector", i.constant "record"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":184,\"source_id\":\"phrase-modality-train/23/F\",\"start_char\":0}"
end LegalCalendar.Candidate0035.ActionO

namespace LegalCalendar.Candidate0035.ActionP
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 737484 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "requested" [] t) t) ∧ (¬ (((fun t => i.atom "emergency" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "notice_received" [] t) triggerTick) → (i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 2 ∧ (fun t => i.atom "file" [i.constant "inspector", i.constant "record"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":184,\"source_id\":\"phrase-modality-train/23/F\",\"start_char\":0}"
end LegalCalendar.Candidate0035.ActionP
