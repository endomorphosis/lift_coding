import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0001
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "a notice is filed"] t) t)) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "check on" [i.constant "Garnfell Register Clerk", i.constant "The Fenwright Desk Steward"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":91,\"source_id\":\"ranktrain-norm-1190f4e357b07e7b8fbcc3e0\",\"start_char\":0}"
end LegalCalendar.Candidate0001
