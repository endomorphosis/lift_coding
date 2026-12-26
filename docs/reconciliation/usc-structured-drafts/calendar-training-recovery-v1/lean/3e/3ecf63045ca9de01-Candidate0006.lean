import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "inspect an" [i.constant "The Materials Committee", i.constant "official reply"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":56,\"source_id\":\"coordinate-rehearsal-9e6d0d2fda3a201f3821\",\"start_char\":0}"
end LegalCalendar.Candidate0006
