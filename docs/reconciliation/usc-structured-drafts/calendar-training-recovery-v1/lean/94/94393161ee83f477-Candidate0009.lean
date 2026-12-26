import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0009
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 788618 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "vault_bell_marked" [] t) triggerTick) → (i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 1 ∧ (fun t => i.atom "enumerate" [i.constant "reservoir reserve claviger", i.constant "arrival pergament"] t) responseTick)) triggerTick)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":163,\"source_id\":\"phrase-role-eval/0024-modality-23\",\"start_char\":0}"
end LegalCalendar.Candidate0009
