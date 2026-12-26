import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0016
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 776929 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "section_marked" [] t) triggerTick) → (i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 5 ∧ (fun t => i.atom "file" [i.constant "agency", i.constant "report"] t) responseTick)) triggerTick)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":130,\"source_id\":\"open-vocabulary-eval/0039-readout-16\",\"start_char\":0}"
end LegalCalendar.Candidate0016
