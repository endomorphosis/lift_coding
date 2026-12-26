import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0002
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the kiln is closed"] t) t)) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "sort" [i.constant "Ulvren Glaze Aide", i.constant "if"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":55,\"source_id\":\"fictional-joint-holdout-e16a0aa9b5d9000726545c59\",\"start_char\":0}"
end LegalCalendar.Candidate0002
