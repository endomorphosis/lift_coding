import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "assist" [i.constant "The Yarlwick Desk Supervisor", i.constant "Xandrel"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":48,\"source_id\":\"ranktrain-norm-ff218c007f55c1696931a1a8\",\"start_char\":0}"
end LegalCalendar.Candidate0007
