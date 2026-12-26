import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0001
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "direct" [i.constant "Cinnabar Wharf Ranger"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":59,\"source_id\":\"flat-eval-896a3b91b0ce70de49431395\",\"start_char\":0}"
end LegalCalendar.Candidate0001
