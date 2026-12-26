import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0003
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the tally is invalid"] t) t)))) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "attest the wax" [i.constant "Oakhaven Ballot Marshal", i.constant "return"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":80,\"source_id\":\"flat-eval-a728f3dbbce6ed1190e4e36b\",\"start_char\":0}"
end LegalCalendar.Candidate0003
