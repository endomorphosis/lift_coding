import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0010
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 832447 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ((¬ (((fun t => i.atom "visitors will not enter" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "crucible_stamp_logged" [] t) triggerTick) → (i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 5 ∧ (fun t => i.atom "grade by assay" [i.constant "union foundry metallurgist", i.constant "nickel sample"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":208,\"source_id\":\"wide-reward-heldout/014-modality-10\",\"start_char\":0}"
end LegalCalendar.Candidate0010
