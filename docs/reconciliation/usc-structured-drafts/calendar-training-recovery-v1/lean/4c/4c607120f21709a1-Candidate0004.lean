import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0004
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "stand behind" [i.constant "Tremvale Ledger Registrar", i.constant "The Sarveld Quarter Steward"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":76,\"source_id\":\"ranktrain-norm-a38f70a1f6f4fed9ac8fc8fc\",\"start_char\":0}"
end LegalCalendar.Candidate0004
