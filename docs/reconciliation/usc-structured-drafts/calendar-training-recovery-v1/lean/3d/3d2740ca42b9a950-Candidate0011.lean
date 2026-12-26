import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0011
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 865848 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "the sun clears the yard" [] t) t) ∧ (¬ (((fun t => i.atom "sudden fog obscures sightlines" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "lattice_filter_seated" [] t) triggerTick) → (i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 4 ∧ (fun t => i.atom "photograph in raking light" [i.constant "météorologiste", i.constant "pollen lattice"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":255,\"source_id\":\"qualfresh-pollen-both-modality-25\",\"start_char\":0}"
end LegalCalendar.Candidate0011
