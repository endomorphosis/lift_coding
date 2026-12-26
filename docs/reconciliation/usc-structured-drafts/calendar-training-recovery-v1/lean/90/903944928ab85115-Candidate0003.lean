import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0003
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "inspect" [i.constant "Tavresin Lens Clerk", i.constant "Cavrelon Mirror Register"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":59,\"source_id\":\"fictional-flat-operand-holdout-d2598d00409f8a99c0d796e6\",\"start_char\":0}"
end LegalCalendar.Candidate0003
