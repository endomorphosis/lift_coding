import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "notify" [i.constant "Kestren Bay Verifier", i.constant "Ravdell Quay Examiner"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":55,\"source_id\":\"conditioned-rank-test-b38a5f632e1b2a84b310a755\",\"start_char\":0}"
end LegalCalendar.Candidate0000
