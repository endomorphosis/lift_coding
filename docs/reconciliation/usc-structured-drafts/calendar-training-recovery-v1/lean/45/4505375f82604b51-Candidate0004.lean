import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0004
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "wipe" [i.constant "Mardel Spring", i.constant "down slate gauge"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":55,\"source_id\":\"source-cue-b5a7c38ded30229f4af2ff86\",\"start_char\":0}"
end LegalCalendar.Candidate0004
