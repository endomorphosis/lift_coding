import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "inspect Zelverne" [i.constant "Ardelm Freight Inspector", i.constant "Permit Officer"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":66,\"source_id\":\"ranktrain-norm-460d4edf34e9d567ffaac333\",\"start_char\":0}"
end LegalCalendar.Candidate0000
