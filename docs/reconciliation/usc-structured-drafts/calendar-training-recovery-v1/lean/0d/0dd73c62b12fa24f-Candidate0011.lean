import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0011
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 862716 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "the leather takes polish" [] t) t)) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "folio_corners_examined" [] t) triggerTick) → (i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 2 ∧ (fun t => i.atom "gild" [i.constant "bookbinder", i.constant "ferrite clasps"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":185,\"source_id\":\"qualfresh-ferrite-condition_only-modality-11\",\"start_char\":0}"
end LegalCalendar.Candidate0011
