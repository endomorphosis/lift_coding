import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0001
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "a notice is filed"] t) t)) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "escort Bravenor Parcel" [i.constant "The Caldrin Docket Agent", i.constant "Marshal if"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":82,\"source_id\":\"ranktrain-norm-f0b31358aa3fabf487142a40\",\"start_char\":0}"
end LegalCalendar.Candidate0001
