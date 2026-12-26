import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the docket is closed"] t) t)))) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "verify" [i.constant "The Birch Directorate", i.constant "the requested abstracts"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":96,\"source_id\":\"coordinate-rehearsal-2c3cb9b71c9fb9c5c01b\",\"start_char\":0}"
end LegalCalendar.Candidate0006
