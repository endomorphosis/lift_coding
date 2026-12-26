import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "appeal" [i.constant "Urvellan Glass Clerk", i.constant "the narrow permit denial"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":57,\"source_id\":\"conditioned-rank-test-9388a54ecf9692f85bcdd12b\",\"start_char\":0}"
end LegalCalendar.Candidate0007
