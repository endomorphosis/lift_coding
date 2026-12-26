import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "summon" [i.constant "Navdorin Hull Reader", i.constant "Merrenwick Lens Custodian"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":58,\"source_id\":\"conditioned-rank-test-1d09cfffc4e5b36fcbdf6b5b\",\"start_char\":0}"
end LegalCalendar.Candidate0005
