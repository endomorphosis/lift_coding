import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0057
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 740406 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "report_filed" [] t) triggerTick) → (i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 4 ∧ (fun t => i.atom "retain" [i.constant "agency", i.constant "report"] t) responseTick)) triggerTick)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":126,\"source_id\":\"head-fit-19-O\",\"start_char\":0}"
end LegalCalendar.Candidate0057

namespace LegalCalendar.Candidate0057.ActionP
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 740406 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "report_filed" [] t) triggerTick) → (i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 4 ∧ (fun t => i.atom "retain" [i.constant "agency", i.constant "report"] t) responseTick)) triggerTick)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":126,\"source_id\":\"head-fit-19-O\",\"start_char\":0}"
end LegalCalendar.Candidate0057.ActionP

namespace LegalCalendar.Candidate0057.ActionF
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 740406 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "report_filed" [] t) triggerTick) → (i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 4 ∧ (fun t => i.atom "retain" [i.constant "agency", i.constant "report"] t) responseTick)) triggerTick)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":126,\"source_id\":\"head-fit-19-O\",\"start_char\":0}"
end LegalCalendar.Candidate0057.ActionF
