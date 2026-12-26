import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "stamp" [i.constant "The Driftglass Keeper", i.constant "."] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":33,\"source_id\":\"flat-eval-1f6c18c62262d75ab8b745f2\",\"start_char\":0}"
end LegalCalendar.Candidate0005
