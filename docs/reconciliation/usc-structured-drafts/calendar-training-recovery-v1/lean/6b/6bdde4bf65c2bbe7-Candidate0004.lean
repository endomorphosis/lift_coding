import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0004
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the corridor is closed"] t) t)) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "escort" [i.constant "Brestorin Ridge", i.constant "Aldervek Wharf Marshal"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":87,\"source_id\":\"conditioned-rank-test-15a0b5913bcc814d15a39a28\",\"start_char\":0}"
end LegalCalendar.Candidate0004
