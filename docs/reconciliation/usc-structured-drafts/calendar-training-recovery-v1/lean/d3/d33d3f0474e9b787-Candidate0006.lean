import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "a report is sealed"] t) t)))) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "publish" [i.constant "County Audit Division", i.constant "inspection summaries"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":86,\"source_id\":\"coordinate-rehearsal-1a966f51500467331b31\",\"start_char\":0}"
end LegalCalendar.Candidate0006
