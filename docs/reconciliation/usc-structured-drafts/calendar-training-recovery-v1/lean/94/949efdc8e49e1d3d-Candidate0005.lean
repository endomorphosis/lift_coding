import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "set" [i.constant "Jorven Lantern Surveyor", i.constant "aside the tallow counter"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":68,\"source_id\":\"conditioned-rank-test-1fba6cce4fef583addf98fb8\",\"start_char\":0}"
end LegalCalendar.Candidate0005
