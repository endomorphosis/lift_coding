import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "wait for" [i.constant "The Orrick Docket Supervisor", i.constant "Nalderra"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":53,\"source_id\":\"ranktrain-norm-288893a5015595aa9725b6ff\",\"start_char\":0}"
end LegalCalendar.Candidate0005
