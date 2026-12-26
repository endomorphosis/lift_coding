import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0064
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 737484 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ((¬ (((fun t => i.atom "emergency" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "report_filed" [] t) triggerTick) → (i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 4 ∧ (fun t => i.atom "file" [i.constant "agency", i.constant "report"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":148,\"source_id\":\"head-fit-21-P\",\"start_char\":0}"
end LegalCalendar.Candidate0064

namespace LegalCalendar.Candidate0064.ActionO
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 737484 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ((¬ (((fun t => i.atom "emergency" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "report_filed" [] t) triggerTick) → (i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 4 ∧ (fun t => i.atom "file" [i.constant "agency", i.constant "report"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":148,\"source_id\":\"head-fit-21-P\",\"start_char\":0}"
end LegalCalendar.Candidate0064.ActionO

namespace LegalCalendar.Candidate0064.ActionF
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 737484 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ((¬ (((fun t => i.atom "emergency" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "report_filed" [] t) triggerTick) → (i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 4 ∧ (fun t => i.atom "file" [i.constant "agency", i.constant "report"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":148,\"source_id\":\"head-fit-21-P\",\"start_char\":0}"
end LegalCalendar.Candidate0064.ActionF
