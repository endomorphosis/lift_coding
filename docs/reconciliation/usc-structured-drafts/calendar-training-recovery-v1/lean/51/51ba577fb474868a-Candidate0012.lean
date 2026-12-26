import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0012
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 862716 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ((¬ (((fun t => i.atom "the hinge rivets rust" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "folio_corners_examined" [] t) triggerTick) → (i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 2 ∧ (fun t => i.atom "gild" [i.constant "bookbinder", i.constant "ferrite clasps"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":182,\"source_id\":\"qualfresh-ferrite-exception_only-modality-12\",\"start_char\":0}"
end LegalCalendar.Candidate0012
