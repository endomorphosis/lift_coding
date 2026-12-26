import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "request is approved"] t) t)) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "retain" [i.constant "agency", i.constant "record"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":52,\"source_id\":\"flat-countermodel:request\",\"start_char\":0}"
end LegalCalendar.Candidate0005
