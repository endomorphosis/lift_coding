import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0003
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "wipe" [i.constant "Mardel Spring Surveyor", i.constant "slate gauge"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":50,\"source_id\":\"source-cue-dc3673e7cd7a235989e0596c\",\"start_char\":0}"
end LegalCalendar.Candidate0003
