import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0002
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "summon" [i.constant "The Elder Fen Clerk", i.constant "the Miravel Archive Scout"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":57,\"source_id\":\"contrast-norm-1cc8b019e0c5bbab27e748c7\",\"start_char\":0}"
end LegalCalendar.Candidate0002
