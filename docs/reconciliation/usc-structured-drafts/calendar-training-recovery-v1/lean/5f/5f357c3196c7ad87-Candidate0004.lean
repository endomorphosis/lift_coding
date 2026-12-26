import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0004
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 814915 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "entrance_ribbon_issued" [] t) triggerTick) → (i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 1 ∧ (fun t => i.atom "file" [i.constant "district admissions clerk", i.constant "visitor placard"] t) responseTick)) triggerTick)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":165,\"source_id\":\"retention-repair-eval/0007-modality-4\",\"start_char\":0}"
end LegalCalendar.Candidate0004
