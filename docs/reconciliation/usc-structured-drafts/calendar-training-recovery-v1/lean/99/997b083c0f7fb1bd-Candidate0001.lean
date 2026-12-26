import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0001
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "stamp" [i.constant "Tersali Drum Binder", i.constant "the ochre tablet"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":52,\"source_id\":\"fictional-joint-holdout-6f933089d1739b234302213d\",\"start_char\":0}"
end LegalCalendar.Candidate0001
