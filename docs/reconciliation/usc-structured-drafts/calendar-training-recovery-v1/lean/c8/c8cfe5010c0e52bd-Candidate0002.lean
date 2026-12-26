import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0002
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "direct" [i.constant "The Rill Patrol Officer", i.constant "Cinnabar Wharf Ranger"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":59,\"source_id\":\"flat-eval-4f558d11fe51b290cc12edd8\",\"start_char\":0}"
end LegalCalendar.Candidate0002
