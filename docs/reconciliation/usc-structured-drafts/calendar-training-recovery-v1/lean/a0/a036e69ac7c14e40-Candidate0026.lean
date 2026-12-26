import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0026
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 737484 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ((¬ (((fun t => i.atom "outage" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "petition_signed" [] t) triggerTick) → (i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 1 ∧ (fun t => i.atom "giltelvinprapra by sarlorgar" [i.constant "vinfin", i.constant "sarfel"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":176,\"source_id\":\"phrase-modality-train/08/F\",\"start_char\":0}"
end LegalCalendar.Candidate0026

namespace LegalCalendar.Candidate0026.ActionO
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 737484 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ((¬ (((fun t => i.atom "outage" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "petition_signed" [] t) triggerTick) → (i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 1 ∧ (fun t => i.atom "giltelvinprapra by sarlorgar" [i.constant "vinfin", i.constant "sarfel"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":176,\"source_id\":\"phrase-modality-train/08/F\",\"start_char\":0}"
end LegalCalendar.Candidate0026.ActionO

namespace LegalCalendar.Candidate0026.ActionP
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 737484 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ((¬ (((fun t => i.atom "outage" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "petition_signed" [] t) triggerTick) → (i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 1 ∧ (fun t => i.atom "giltelvinprapra by sarlorgar" [i.constant "vinfin", i.constant "sarfel"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":176,\"source_id\":\"phrase-modality-train/08/F\",\"start_char\":0}"
end LegalCalendar.Candidate0026.ActionP
