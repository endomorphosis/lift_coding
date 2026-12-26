import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0028
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 738944 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "authorized" [] t) t) ∧ (¬ (((fun t => i.atom "emergency" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "approval_issued" [] t) triggerTick) → (i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 5 ∧ (fun t => i.atom "publish" [i.constant "office", i.constant "report"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":180,\"source_id\":\"phrase-modality-train/33/P\",\"start_char\":0}"
end LegalCalendar.Candidate0028

namespace LegalCalendar.Candidate0028.ActionO
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 738944 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "authorized" [] t) t) ∧ (¬ (((fun t => i.atom "emergency" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "approval_issued" [] t) triggerTick) → (i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 5 ∧ (fun t => i.atom "publish" [i.constant "office", i.constant "report"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":180,\"source_id\":\"phrase-modality-train/33/P\",\"start_char\":0}"
end LegalCalendar.Candidate0028.ActionO

namespace LegalCalendar.Candidate0028.ActionF
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 738944 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "authorized" [] t) t) ∧ (¬ (((fun t => i.atom "emergency" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "approval_issued" [] t) triggerTick) → (i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 5 ∧ (fun t => i.atom "publish" [i.constant "office", i.constant "report"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":180,\"source_id\":\"phrase-modality-train/33/P\",\"start_char\":0}"
end LegalCalendar.Candidate0028.ActionF
