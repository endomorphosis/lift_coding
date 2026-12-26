import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the permit is active"] t) t)) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "mark up" [i.constant "Falnwick Schedule Clerk", i.constant "the roster sheets"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":84,\"source_id\":\"ranktrain-norm-c588fe813d1570fc820a507d\",\"start_char\":0}"
end LegalCalendar.Candidate0007
