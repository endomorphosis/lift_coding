import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0001
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "carry" [i.constant "Calvorn Mosaic Custodian", i.constant "the alder warrant"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":59,\"source_id\":\"conditioned-rank-test-7094e75fe9f1cf1794c5a3ca\",\"start_char\":0}"
end LegalCalendar.Candidate0001
