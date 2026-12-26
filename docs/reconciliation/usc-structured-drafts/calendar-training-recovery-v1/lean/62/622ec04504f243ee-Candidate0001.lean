import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0001
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "a revision is published"] t) t)))) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "submit" [i.constant "The Field Reviewer", i.constant "sealed permit notices"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":89,\"source_id\":\"coordinate-rehearsal-576826bc84c62218f825\",\"start_char\":0}"
end LegalCalendar.Candidate0001
