import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0001
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "cut off" [i.constant "Lethron Works Supervisor", i.constant "the water supply"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":59,\"source_id\":\"ranktrain-norm-a9208ef4c315d84c912541c5\",\"start_char\":0}"
end LegalCalendar.Candidate0001
