import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "inspect" [i.constant "Glenhurst", i.constant "the glenhurst register number 125."] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":67,\"source_id\":\"grounding-train-816317dc604217034fb9\",\"start_char\":0}"
end LegalCalendar.Candidate0007
