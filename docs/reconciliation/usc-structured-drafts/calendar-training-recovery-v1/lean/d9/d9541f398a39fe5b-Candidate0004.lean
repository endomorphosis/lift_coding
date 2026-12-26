import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0004
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 876197 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "the groover must not slip" [] t) t) ∧ (¬ (((fun t => i.atom "dial tolerances exceed nominal" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "mold_blank_inspected" [] t) triggerTick) → (i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 10 ∧ (fun t => i.atom "incise along edges" [i.constant "regional die engraver", i.constant "jasper counter"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":261,\"source_id\":\"qualfresh-jasper-both-modality-18\",\"start_char\":0}"
end LegalCalendar.Candidate0004
