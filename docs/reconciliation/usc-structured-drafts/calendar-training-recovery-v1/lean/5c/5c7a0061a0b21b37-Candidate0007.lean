import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "a review is complete"] t) t)))) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "archive" [i.constant "East Ridge Secretariat", i.constant "committee minutes"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":83,\"source_id\":\"natural-0cc051dde8c9a577\",\"start_char\":0}"
end LegalCalendar.Candidate0007
