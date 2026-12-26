import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0010
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 792535 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ((¬ (((fun t => i.atom "outage" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "clock_drawer_unsealed" [] t) triggerTick) → (i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 9 ∧ (fun t => i.atom "countersign" [i.constant "eastwing circuit watchkeeper", i.constant "paired tagboard"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":193,\"source_id\":\"phrase-role-eval/0042-model-output-34\",\"start_char\":0}"
end LegalCalendar.Candidate0010
