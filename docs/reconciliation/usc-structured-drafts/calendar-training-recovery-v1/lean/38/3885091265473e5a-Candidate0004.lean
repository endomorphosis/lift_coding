import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0004
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "seal" [i.constant "Rilvessa Foil Steward", i.constant "the mica catalog"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":50,\"source_id\":\"fictional-flat-operand-holdout-f7cd31d7ee9605f700a0ac1e\",\"start_char\":0}"
end LegalCalendar.Candidate0004
