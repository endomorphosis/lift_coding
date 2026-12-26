import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0003
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "a report is sealed"] t) t)))) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "review" [i.constant "The Birch Directorate", i.constant "all transfer forms"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":90,\"source_id\":\"coordinate-rehearsal-bbbfd111cb30b026a14c\",\"start_char\":0}"
end LegalCalendar.Candidate0003
