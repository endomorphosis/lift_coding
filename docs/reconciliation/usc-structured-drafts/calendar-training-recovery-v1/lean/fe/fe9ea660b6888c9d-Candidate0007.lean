import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 792535 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ((¬ (((fun t => i.atom "outage" [] t) t)))) → (fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "clock_drawer_unsealed" [] t) triggerTick) → (i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 9 ∧ (fun t => i.atom "publish" [i.constant "board", i.constant "notice"] t) responseTick)) triggerTick) t)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":156,\"source_id\":\"phrase-role-eval/0008-modality-7\",\"start_char\":0}"
end LegalCalendar.Candidate0007
