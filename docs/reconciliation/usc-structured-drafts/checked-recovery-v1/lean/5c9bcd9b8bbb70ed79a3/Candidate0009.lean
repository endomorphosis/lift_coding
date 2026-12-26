import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0009
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:day") (fun origin => ∀ u, origin ≤ u → u ≤ origin + 2 → (fun t => i.atom "retain" [i.constant "agency", i.constant "record"] t) u))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":56,\"source_id\":\"flat-countermodel:minimum-two\",\"start_char\":0}"
end LegalCalendar.Candidate0009
