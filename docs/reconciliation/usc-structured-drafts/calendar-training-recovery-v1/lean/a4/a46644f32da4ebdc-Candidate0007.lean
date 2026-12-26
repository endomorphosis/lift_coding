import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the request arrives"] t) t) ∧ (¬ (((fun t => i.atom "declared_qualifier" [i.constant "the docket is closed"] t) t)))) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "retain" [i.constant "the Birch Directorate", i.constant "three paper receipts"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":118,\"source_id\":\"coordinate-rehearsal-95cd33b0bafeb635084f\",\"start_char\":0}"
end LegalCalendar.Candidate0007
