import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0002
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the delivery is pending"] t) t)))) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "look" [i.constant "Merrav Shipping Registrar", i.constant "after The Lorven File Custodian"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":102,\"source_id\":\"ranktrain-norm-d337e4372935cf9a29aff384\",\"start_char\":0}"
end LegalCalendar.Candidate0002
