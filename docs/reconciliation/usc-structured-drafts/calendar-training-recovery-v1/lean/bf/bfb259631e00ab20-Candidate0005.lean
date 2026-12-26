import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the file is open"] t) t) ∧ (¬ (((fun t => i.atom "declared_qualifier" [i.constant "an inquiry is pending"] t) t)))) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "inspect" [i.constant "River Surveying Board", i.constant "visitor records"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":103,\"source_id\":\"coordinate-rehearsal-b3df4730c260754ff2b5\",\"start_char\":0}"
end LegalCalendar.Candidate0005
