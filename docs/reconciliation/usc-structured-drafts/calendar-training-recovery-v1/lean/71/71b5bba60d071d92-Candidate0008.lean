import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0008
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 737484 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ((¬ (((fun t => i.atom "outage" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "notice_received" [] t) triggerTick) → (i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 5 ∧ (fun t => i.atom "retain" [i.constant "board", i.constant "notice"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":154,\"source_id\":\"head-fit-02-F\",\"start_char\":0}"
end LegalCalendar.Candidate0008

namespace LegalCalendar.Candidate0008.ActionO
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 737484 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ((¬ (((fun t => i.atom "outage" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "notice_received" [] t) triggerTick) → (i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 5 ∧ (fun t => i.atom "retain" [i.constant "board", i.constant "notice"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":154,\"source_id\":\"head-fit-02-F\",\"start_char\":0}"
end LegalCalendar.Candidate0008.ActionO

namespace LegalCalendar.Candidate0008.ActionP
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 737484 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ((¬ (((fun t => i.atom "outage" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "notice_received" [] t) triggerTick) → (i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 5 ∧ (fun t => i.atom "retain" [i.constant "board", i.constant "notice"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":154,\"source_id\":\"head-fit-02-F\",\"start_char\":0}"
end LegalCalendar.Candidate0008.ActionP
