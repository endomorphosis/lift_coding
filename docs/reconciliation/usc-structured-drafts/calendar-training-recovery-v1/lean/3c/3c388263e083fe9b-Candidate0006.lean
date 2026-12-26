import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 826603 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "inspectors may reconvene" [] t) t)) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "brass_seal_recovered" [] t) triggerTick) → (i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 1 ∧ (fun t => i.atom "annotate" [i.constant "watchmaker", i.constant "shipment folio"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":191,\"source_id\":\"wide-reward-heldout/008-modality-6\",\"start_char\":0}"
end LegalCalendar.Candidate0006
