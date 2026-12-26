import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0014
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 741868 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "authorized" [] t) t)) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "report_filed" [] t) triggerTick) → (i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 4 ∧ (fun t => i.atom "fincimyardaldel dellorgar" [i.constant "gildal", i.constant "kellor gilsel pelvin"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":189,\"source_id\":\"phrase-modality-train/28/F\",\"start_char\":0}"
end LegalCalendar.Candidate0014

namespace LegalCalendar.Candidate0014.ActionO
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 741868 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "authorized" [] t) t)) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "report_filed" [] t) triggerTick) → (i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 4 ∧ (fun t => i.atom "fincimyardaldel dellorgar" [i.constant "gildal", i.constant "kellor gilsel pelvin"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":189,\"source_id\":\"phrase-modality-train/28/F\",\"start_char\":0}"
end LegalCalendar.Candidate0014.ActionO

namespace LegalCalendar.Candidate0014.ActionP
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 741868 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "authorized" [] t) t)) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "report_filed" [] t) triggerTick) → (i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 4 ∧ (fun t => i.atom "fincimyardaldel dellorgar" [i.constant "gildal", i.constant "kellor gilsel pelvin"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":189,\"source_id\":\"phrase-modality-train/28/F\",\"start_char\":0}"
end LegalCalendar.Candidate0014.ActionP
