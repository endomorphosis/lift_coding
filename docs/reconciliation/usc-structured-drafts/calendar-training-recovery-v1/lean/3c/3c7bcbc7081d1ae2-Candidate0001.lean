import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0001
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the permit is active"] t) t)) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "turn over" [i.constant "Delsaran Ledger Warden", i.constant "the entry tallies"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":80,\"source_id\":\"ranktrain-norm-ecb7fda8f01cb9e0b78b68fb\",\"start_char\":0}"
end LegalCalendar.Candidate0001
