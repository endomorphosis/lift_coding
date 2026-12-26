import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0003
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "pack" [i.constant "Nexali Dye Porter", i.constant "the violet sailcloth tags"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":53,\"source_id\":\"fictional-joint-holdout-8ae684671f8fd13c63938947\",\"start_char\":0}"
end LegalCalendar.Candidate0003
