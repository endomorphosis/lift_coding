import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0002
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "cut" [i.constant "Lethron Works Supervisor", i.constant "the water supply"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":55,\"source_id\":\"ranktrain-norm-433f3e8ce939ab3a8ad8fa03\",\"start_char\":0}"
end LegalCalendar.Candidate0002
