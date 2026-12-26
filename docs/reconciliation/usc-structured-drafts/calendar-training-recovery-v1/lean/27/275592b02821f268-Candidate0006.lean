import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "lock" [i.constant "Ledge Officer", i.constant "the birch register"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":51,\"source_id\":\"conditioned-rank-test-7a202afe28988305a01ab7c9\",\"start_char\":0}"
end LegalCalendar.Candidate0006
