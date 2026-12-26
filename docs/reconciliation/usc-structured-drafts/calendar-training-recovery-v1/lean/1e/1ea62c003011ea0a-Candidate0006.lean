import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "weigh" [i.constant "Pellwinter Wharf Assessor"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":38,\"source_id\":\"object-presence-train-9a25b953e137fa77db200ac6\",\"start_char\":0}"
end LegalCalendar.Candidate0006
