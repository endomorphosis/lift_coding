import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the evidence room is closed"] t) t)))) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "inspect" [i.constant "Merestone Cast Steward"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":80,\"source_id\":\"flat-eval-50536c74db0e495b67365e43\",\"start_char\":0}"
end LegalCalendar.Candidate0007
