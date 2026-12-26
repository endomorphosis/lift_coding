import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0003
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "retain" [i.constant "County Audit Division", i.constant "sealed manifests"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":50,\"source_id\":\"coordinate-rehearsal-02af7b92a2efbe9588f6\",\"start_char\":0}"
end LegalCalendar.Candidate0003
