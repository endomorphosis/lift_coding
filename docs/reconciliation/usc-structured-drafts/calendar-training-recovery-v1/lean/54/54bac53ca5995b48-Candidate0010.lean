import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0010
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "mark Zalverin" [i.constant "Pevorin Glaze Keeper", i.constant "Copper Tablet"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":59,\"source_id\":\"fictional-flat-operand-holdout-2da835cfb0f1de38bb6d539f\",\"start_char\":0}"
end LegalCalendar.Candidate0010
