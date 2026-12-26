import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "issue" [i.constant "Urdevin Print Warden", i.constant "the pearl tally only as authorized under Rule Osprey Eight"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":90,\"source_id\":\"source-cue-f91acbdb9f9b86901962aad1\",\"start_char\":0}"
end LegalCalendar.Candidate0000
