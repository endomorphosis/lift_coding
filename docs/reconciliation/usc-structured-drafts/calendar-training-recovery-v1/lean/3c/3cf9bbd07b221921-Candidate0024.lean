import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0024
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 740406 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "requested" [] t) t) ∧ (¬ (((fun t => i.atom "emergency" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "report_filed" [] t) triggerTick) → (i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 1 ∧ (fun t => i.atom "zelelyarerntelelfin gilnorrin" [i.constant "gilcim dalor birlav", i.constant "gardal gilern praorpel"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":227,\"source_id\":\"phrase-modality-train/32/O\",\"start_char\":0}"
end LegalCalendar.Candidate0024

namespace LegalCalendar.Candidate0024.ActionP
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 740406 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "requested" [] t) t) ∧ (¬ (((fun t => i.atom "emergency" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "report_filed" [] t) triggerTick) → (i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 1 ∧ (fun t => i.atom "zelelyarerntelelfin gilnorrin" [i.constant "gilcim dalor birlav", i.constant "gardal gilern praorpel"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":227,\"source_id\":\"phrase-modality-train/32/O\",\"start_char\":0}"
end LegalCalendar.Candidate0024.ActionP

namespace LegalCalendar.Candidate0024.ActionF
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 740406 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "requested" [] t) t) ∧ (¬ (((fun t => i.atom "emergency" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "report_filed" [] t) triggerTick) → (i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 1 ∧ (fun t => i.atom "zelelyarerntelelfin gilnorrin" [i.constant "gilcim dalor birlav", i.constant "gardal gilern praorpel"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":227,\"source_id\":\"phrase-modality-train/32/O\",\"start_char\":0}"
end LegalCalendar.Candidate0024.ActionF
