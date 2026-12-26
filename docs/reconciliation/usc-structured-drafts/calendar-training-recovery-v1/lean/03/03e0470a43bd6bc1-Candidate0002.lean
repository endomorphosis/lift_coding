import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0002
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "sift" [i.constant "Istren Seed Clerk", i.constant "reed dust"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":37,\"source_id\":\"source-cue-dd1dce27fec7266e4b781e3c\",\"start_char\":0}"
end LegalCalendar.Candidate0002
