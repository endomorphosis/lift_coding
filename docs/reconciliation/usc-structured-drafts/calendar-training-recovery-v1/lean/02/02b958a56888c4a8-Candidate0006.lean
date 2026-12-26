import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the schedule is approved"] t) t)) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "submit" [i.constant "the Materials Committee", i.constant "the certified roll"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":85,\"source_id\":\"coordinate-rehearsal-a827a1cce07c042e4362\",\"start_char\":0}"
end LegalCalendar.Candidate0006
