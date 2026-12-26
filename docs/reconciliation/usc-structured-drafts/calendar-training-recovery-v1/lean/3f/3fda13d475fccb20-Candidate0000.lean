import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "a review is complete"] t) t)) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "archive" [i.constant "East Ridge Secretariat", i.constant "committee minutes"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":79,\"source_id\":\"natural-61ace70ed27bfb7a\",\"start_char\":0}"
end LegalCalendar.Candidate0000
