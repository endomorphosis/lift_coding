import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0002
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 871893 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ((¬ (((fun t => i.atom "vapors may impair curing" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "kiln_stone_weighed" [] t) triggerTick) → (i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 3 ∧ (fun t => i.atom "fire at dawn" [i.constant "ceramics régleuse", i.constant "indigo tile"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":198,\"source_id\":\"qualfresh-indigo-exception_only-modality-16\",\"start_char\":0}"
end LegalCalendar.Candidate0002
