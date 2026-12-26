import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "file" [i.constant "Pevorin Glaze Keeper", i.constant "Zalverin Copper Tablet"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":59,\"source_id\":\"fictional-flat-operand-holdout-23be3830f055d7b547a3f1bb\",\"start_char\":0}"
end LegalCalendar.Candidate0000
