import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0031
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 741868 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "requested" [] t) t) ∧ (¬ (((fun t => i.atom "outage" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "petition_signed" [] t) triggerTick) → (i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 5 ∧ (fun t => i.atom "felbirdeladmal under dalelkel" [i.constant "melnorul rintelern", i.constant "torfel advin"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":216,\"source_id\":\"phrase-modality-train/34/P\",\"start_char\":0}"
end LegalCalendar.Candidate0031

namespace LegalCalendar.Candidate0031.ActionO
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 741868 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "requested" [] t) t) ∧ (¬ (((fun t => i.atom "outage" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "petition_signed" [] t) triggerTick) → (i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 5 ∧ (fun t => i.atom "felbirdeladmal under dalelkel" [i.constant "melnorul rintelern", i.constant "torfel advin"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":216,\"source_id\":\"phrase-modality-train/34/P\",\"start_char\":0}"
end LegalCalendar.Candidate0031.ActionO

namespace LegalCalendar.Candidate0031.ActionF
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 741868 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "requested" [] t) t) ∧ (¬ (((fun t => i.atom "outage" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "petition_signed" [] t) triggerTick) → (i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 5 ∧ (fun t => i.atom "felbirdeladmal under dalelkel" [i.constant "melnorul rintelern", i.constant "torfel advin"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":216,\"source_id\":\"phrase-modality-train/34/P\",\"start_char\":0}"
end LegalCalendar.Candidate0031.ActionF
