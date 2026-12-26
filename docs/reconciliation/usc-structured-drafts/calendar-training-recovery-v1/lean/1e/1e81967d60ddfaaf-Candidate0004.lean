import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0004
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "notify" [i.constant "Ravdell Quay Examiner", i.constant "Kestren Bay Verifier"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":55,\"source_id\":\"conditioned-rank-test-5f6879c356f5f7ca4f5b60a9\",\"start_char\":0}"
end LegalCalendar.Candidate0004
