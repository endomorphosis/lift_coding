import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0002
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "inspect" [i.constant "Zelverne Permit Officer", i.constant "Ardelm Freight Inspector"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":66,\"source_id\":\"ranktrain-norm-eb003adafbdd3e133d972ce8\",\"start_char\":0}"
end LegalCalendar.Candidate0002
