import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the delivery is pending"] t) t)))) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "look" [i.constant "The Lorven File Custodian", i.constant "after Merrav Shipping Registrar"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":102,\"source_id\":\"ranktrain-norm-04c82a5ae361e9c77f262605\",\"start_char\":0}"
end LegalCalendar.Candidate0006
