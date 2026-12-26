import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0085
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 738944 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "report_filed" [] t) triggerTick) → (i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 1 ∧ (fun t => i.atom "retain" [i.constant "inspector", i.constant "report"] t) responseTick)) triggerTick)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":127,\"source_id\":\"head-fit-28-P\",\"start_char\":0}"
end LegalCalendar.Candidate0085

namespace LegalCalendar.Candidate0085.ActionO
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 738944 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "report_filed" [] t) triggerTick) → (i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 1 ∧ (fun t => i.atom "retain" [i.constant "inspector", i.constant "report"] t) responseTick)) triggerTick)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":127,\"source_id\":\"head-fit-28-P\",\"start_char\":0}"
end LegalCalendar.Candidate0085.ActionO

namespace LegalCalendar.Candidate0085.ActionF
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 738944 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "report_filed" [] t) triggerTick) → (i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 1 ∧ (fun t => i.atom "retain" [i.constant "inspector", i.constant "report"] t) responseTick)) triggerTick)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":127,\"source_id\":\"head-fit-28-P\",\"start_char\":0}"
end LegalCalendar.Candidate0085.ActionF
