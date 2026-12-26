import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0003
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "lock" [i.constant "Oskir Ferry Recorder", i.constant "up parcel quiver"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":52,\"source_id\":\"source-cue-bc22fc644e9ddd8a84e3b403\",\"start_char\":0}"
end LegalCalendar.Candidate0003
