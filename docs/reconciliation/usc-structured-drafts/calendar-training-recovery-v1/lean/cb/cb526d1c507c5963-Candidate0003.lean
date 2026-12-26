import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0003
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "summon" [i.constant "The Miravel Archive", i.constant "the Elder Fen Clerk"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":57,\"source_id\":\"contrast-norm-1f45eb3f26b5ba11763c1995\",\"start_char\":0}"
end LegalCalendar.Candidate0003
