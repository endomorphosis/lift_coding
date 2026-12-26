import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "print" [i.constant "Quenvar Registry", i.constant "NORTH—only if OPEN"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":50,\"source_id\":\"fixture:flat-action-phrases\",\"start_char\":0}"
end LegalCalendar.Candidate0000
