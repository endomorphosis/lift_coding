import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0001
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the permit is active"] t) t)) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "turn" [i.constant "Delsaran Ledger Warden", i.constant "the entry tallies"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":75,\"source_id\":\"ranktrain-norm-dce394d80bdd41d984bf6d46\",\"start_char\":0}"
end LegalCalendar.Candidate0001
