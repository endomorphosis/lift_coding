import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 817837 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ((¬ (((fun t => i.atom "emergency" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "nursery_stock_counted" [] t) triggerTick) → (i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 8 ∧ (fun t => i.atom "relabel promptly" [i.constant "orchard council", i.constant "seed voucher"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":189,\"source_id\":\"retention-repair-eval/0049-modality-33\",\"start_char\":0}"
end LegalCalendar.Candidate0005
