import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0012
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 865848 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ((¬ (((fun t => i.atom "sudden fog obscures sightlines" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "lattice_filter_seated" [] t) triggerTick) → (i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 4 ∧ (fun t => i.atom "photograph in raking light" [i.constant "météorologiste", i.constant "pollen lattice"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":216,\"source_id\":\"qualfresh-pollen-exception_only-modality-26\",\"start_char\":0}"
end LegalCalendar.Candidate0012
