import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "inspect" [i.constant "Wexford shall", i.constant "the wexford register number 101"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":54,\"source_id\":\"grounding-train-cf9bc717c8d74e027f22\",\"start_char\":0}"
end LegalCalendar.Candidate0006
