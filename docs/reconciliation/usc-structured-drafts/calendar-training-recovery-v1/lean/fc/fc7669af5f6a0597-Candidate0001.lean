import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0001
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "an invoice is valid"] t) t)))) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "inspect" [i.constant "The Lookout", i.constant "return receipts"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":79,\"source_id\":\"fresh-norm-589420d263e6b8b3\",\"start_char\":0}"
end LegalCalendar.Candidate0001
