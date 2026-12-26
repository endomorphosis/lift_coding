import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "summon Navdorin" [i.constant "Merrenwick Lens Custodian", i.constant "Hull Reader"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":58,\"source_id\":\"conditioned-rank-test-cf59fd80bda96ed873c64edf\",\"start_char\":0}"
end LegalCalendar.Candidate0007
