import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0001
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "review grant" [i.constant "Port Assessor", i.constant "account extracts"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":53,\"source_id\":\"coordinate-rehearsal-558341ae3c9822c09ec1\",\"start_char\":0}"
end LegalCalendar.Candidate0001
