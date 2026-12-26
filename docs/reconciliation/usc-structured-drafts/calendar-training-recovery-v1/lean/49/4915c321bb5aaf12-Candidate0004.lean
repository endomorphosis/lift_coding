import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0004
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the request arrives"] t) t)) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "submit" [i.constant "the Birch Directorate", i.constant "staff bulletins"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":78,\"source_id\":\"coordinate-rehearsal-adba95c599b2cdf72492\",\"start_char\":0}"
end LegalCalendar.Candidate0004
