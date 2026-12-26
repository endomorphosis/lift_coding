import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0009
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 817837 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => (((fun t => i.atom "requested" [] t) t) ∧ (¬ (((fun t => i.atom "outage" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "galley_tray_sorted" [] t) triggerTick) → (i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 2 ∧ (fun t => i.atom "paginate in triplicate" [i.constant "mobile annex typesetter", i.constant "trial pamphlet"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":220,\"source_id\":\"width-transfer-heldout/026-modality-23\",\"start_char\":0}"
end LegalCalendar.Candidate0009
