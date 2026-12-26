import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "verify" [i.constant "County Audit Division", i.constant "all appointment cards"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":65,\"source_id\":\"coordinate-rehearsal-12c546fca6a138994db4\",\"start_char\":0}"
end LegalCalendar.Candidate0007
