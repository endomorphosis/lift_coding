import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0002
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the ledger is unavailable"] t) t)) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "disclose" [i.constant "Ash Processing Committee", i.constant "service manuals"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":84,\"source_id\":\"coordinate-rehearsal-e580c9ec685aaa129b1d\",\"start_char\":0}"
end LegalCalendar.Candidate0002
