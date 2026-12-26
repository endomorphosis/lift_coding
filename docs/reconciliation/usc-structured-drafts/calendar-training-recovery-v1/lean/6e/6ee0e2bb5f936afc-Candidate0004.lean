import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0004
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "a notice is filed"] t) t)) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "escort" [i.constant "Bravenor Parcel Marshal", i.constant "The Caldrin Docket Agent if"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":82,\"source_id\":\"ranktrain-norm-cdc7ff9ddaea1be552e9975a\",\"start_char\":0}"
end LegalCalendar.Candidate0004
