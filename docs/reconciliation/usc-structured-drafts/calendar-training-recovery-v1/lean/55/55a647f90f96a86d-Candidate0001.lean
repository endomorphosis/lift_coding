import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0001
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "wait for" [i.constant "Nalderra", i.constant "The Orrick Docket Supervisor"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":53,\"source_id\":\"ranktrain-norm-bc7a4e27c897bb32181a2e23\",\"start_char\":0}"
end LegalCalendar.Candidate0001
