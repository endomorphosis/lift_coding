import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the corridor is closed"] t) t)) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "escort" [i.constant "Aldervek Wharf Marshal", i.constant "Brestorin Ridge Warden"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":87,\"source_id\":\"conditioned-rank-test-d7daca274b1547719b2b7f6a\",\"start_char\":0}"
end LegalCalendar.Candidate0006
