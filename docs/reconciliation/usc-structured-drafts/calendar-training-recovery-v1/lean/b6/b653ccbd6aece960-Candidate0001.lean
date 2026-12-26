import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0001
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the baffle is open"] t) t)) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "photograph" [i.constant "Sondri Weave Clerk", i.constant "the weave card"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":71,\"source_id\":\"fictional-joint-holdout-4040e98a18d214e0c26d27fd\",\"start_char\":0}"
end LegalCalendar.Candidate0001
