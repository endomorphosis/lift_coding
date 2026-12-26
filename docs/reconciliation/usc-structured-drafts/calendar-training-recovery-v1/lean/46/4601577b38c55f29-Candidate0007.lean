import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "look" [i.constant "Rilvessa Foil Steward", i.constant "catalog"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":55,\"source_id\":\"fictional-flat-operand-holdout-8558a08beccd8624179728d4\",\"start_char\":0}"
end LegalCalendar.Candidate0007
