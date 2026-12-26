import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0001
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 822623 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ((¬ (((fun t => i.atom "outage" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "platform_index_logged" [] t) triggerTick) → (i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 11 ∧ (fun t => i.atom "paginate consecutively" [i.constant "transit warden", i.constant "fare coupon book"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":192,\"source_id\":\"retention-repair-eval/0043-modality-29\",\"start_char\":0}"
end LegalCalendar.Candidate0001
