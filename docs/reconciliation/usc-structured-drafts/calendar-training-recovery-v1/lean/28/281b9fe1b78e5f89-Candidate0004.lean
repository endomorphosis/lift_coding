import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0004
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "notify" [i.constant "Werrath Receipt Officer", i.constant "Valhend Finance Examiner"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":62,\"source_id\":\"ranktrain-norm-b1856ec57419560b5b2fe09e\",\"start_char\":0}"
end LegalCalendar.Candidate0004
