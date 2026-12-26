import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0008
def effectiveFromActive_0 : Nat → Prop := fun t => 1 ≤ t ∧ 788618 ≤ t
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => 1 ≤ t ∧ (effectiveFromActive_0 t → ((fun t => ∀ triggerTick, t ≤ triggerTick → ((fun t => i.atom "vault_bell_marked" [] t) triggerTick) → (i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ responseTick, triggerTick ≤ responseTick ∧ responseTick ≤ triggerTick + 1 ∧ (fun t => i.atom "enumerate" [i.constant "claviger", i.constant "pergament"] t) responseTick)) triggerTick)) t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":142,\"source_id\":\"phrase-role-eval/0039-model-output-32\",\"start_char\":0}"
end LegalCalendar.Candidate0008
