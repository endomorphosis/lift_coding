import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0004
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the delivery is pending"] t) t)))) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "watch over" [i.constant "Kalmerr Evidence Clerk", i.constant "Jervold Supervisor"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":100,\"source_id\":\"ranktrain-norm-e4afe07abef9a24c961d6cb2\",\"start_char\":0}"
end LegalCalendar.Candidate0004
