import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0002
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "weigh" [i.constant "Pellwinter Wharf Assessor", i.constant "the cedar ballot"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":55,\"source_id\":\"object-presence-train-5c389cee9eaa40524ad53579\",\"start_char\":0}"
end LegalCalendar.Candidate0002
