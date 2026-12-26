import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0002
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "a notice is filed"] t) t)) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "check on" [i.constant "The Fenwright Desk Steward", i.constant "Garnfell Register Clerk"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":91,\"source_id\":\"ranktrain-norm-52c55b7bbb9ea39aacdddcd2\",\"start_char\":0}"
end LegalCalendar.Candidate0002
