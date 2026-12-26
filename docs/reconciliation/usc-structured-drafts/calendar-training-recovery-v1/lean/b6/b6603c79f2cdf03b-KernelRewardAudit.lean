import LegalCalendar
open LegalCalendar

def kernelReference000 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 740406 ≤ origin) →
  (i.atom "requested" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "elael with elmalern" [i.constant "finsar balkelor edlor", i.constant "dormar maldorbir"] response) trigger))

theorem kernelReward000ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i origin =
    kernelReference000 Entity Agent i origin :=
  rfl
#print axioms kernelReward000ODirect

theorem kernelReward000ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i origin =
    kernelReference000 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward000ODetour

theorem kernelReward000PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0000.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference000 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward000PDirect

theorem kernelReward000PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0000.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference000 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward000PDetour

theorem kernelReward000FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0000.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference000 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward000FDirect

theorem kernelReward000FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0000.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference000 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward000FDetour

def kernelReference001 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 740406 ≤ origin) →
  (i.atom "requested" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "elael with elmalern" [i.constant "finsar balkelor edlor", i.constant "dormar maldorbir"] response) trigger))

theorem kernelReward001ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0001.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference001 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward001ODirect

theorem kernelReward001ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0001.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference001 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward001ODetour

theorem kernelReward001PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0001.qualifiedLegalFormula_0 i origin =
    kernelReference001 Entity Agent i origin :=
  rfl
#print axioms kernelReward001PDirect

theorem kernelReward001PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0001.qualifiedLegalFormula_0 i origin =
    kernelReference001 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward001PDetour

theorem kernelReward001FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0001.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference001 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward001FDirect

theorem kernelReward001FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0001.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference001 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward001FDetour

def kernelReference002 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 740406 ≤ origin) →
  (i.atom "requested" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "elael with elmalern" [i.constant "finsar balkelor edlor", i.constant "dormar maldorbir"] response) trigger))

theorem kernelReward002ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0002.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference002 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward002ODirect

theorem kernelReward002ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0002.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference002 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward002ODetour

theorem kernelReward002PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0002.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference002 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward002PDirect

theorem kernelReward002PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0002.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference002 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward002PDetour

theorem kernelReward002FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0002.qualifiedLegalFormula_0 i origin =
    kernelReference002 Entity Agent i origin :=
  rfl
#print axioms kernelReward002FDirect

theorem kernelReward002FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0002.qualifiedLegalFormula_0 i origin =
    kernelReference002 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward002FDetour

def kernelReference003 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 741868 ≤ origin) →
  (¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "henhen" [i.constant "balraldal", i.constant "aelern"] response) trigger))

theorem kernelReward003ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0003.qualifiedLegalFormula_0 i origin =
    kernelReference003 Entity Agent i origin :=
  rfl
#print axioms kernelReward003ODirect

theorem kernelReward003ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0003.qualifiedLegalFormula_0 i origin =
    kernelReference003 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward003ODetour

theorem kernelReward003PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0003.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference003 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward003PDirect

theorem kernelReward003PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0003.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference003 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward003PDetour

theorem kernelReward003FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0003.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference003 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward003FDirect

theorem kernelReward003FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0003.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference003 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward003FDetour

def kernelReference004 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 741868 ≤ origin) →
  (¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "henhen" [i.constant "balraldal", i.constant "aelern"] response) trigger))

theorem kernelReward004ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0004.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference004 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward004ODirect

theorem kernelReward004ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0004.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference004 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward004ODetour

theorem kernelReward004PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0004.qualifiedLegalFormula_0 i origin =
    kernelReference004 Entity Agent i origin :=
  rfl
#print axioms kernelReward004PDirect

theorem kernelReward004PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0004.qualifiedLegalFormula_0 i origin =
    kernelReference004 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward004PDetour

theorem kernelReward004FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0004.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference004 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward004FDirect

theorem kernelReward004FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0004.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference004 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward004FDetour

def kernelReference005 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 741868 ≤ origin) →
  (¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "henhen" [i.constant "balraldal", i.constant "aelern"] response) trigger))

theorem kernelReward005ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0005.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference005 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward005ODirect

theorem kernelReward005ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0005.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference005 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward005ODetour

theorem kernelReward005PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0005.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference005 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward005PDirect

theorem kernelReward005PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0005.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference005 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward005PDetour

theorem kernelReward005FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0005.qualifiedLegalFormula_0 i origin =
    kernelReference005 Entity Agent i origin :=
  rfl
#print axioms kernelReward005FDirect

theorem kernelReward005FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0005.qualifiedLegalFormula_0 i origin =
    kernelReference005 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward005FDetour

def kernelReference006 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 738944 ≤ origin) →
  (i.atom "authorized" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "report_filed" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "yarpra the ithed" [i.constant "ernadpra edvinmal", i.constant "pelkeltor birmar"] response) trigger))

theorem kernelReward006ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0006.qualifiedLegalFormula_0 i origin =
    kernelReference006 Entity Agent i origin :=
  rfl
#print axioms kernelReward006ODirect

theorem kernelReward006ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0006.qualifiedLegalFormula_0 i origin =
    kernelReference006 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward006ODetour

theorem kernelReward006PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0006.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference006 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward006PDirect

theorem kernelReward006PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0006.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference006 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward006PDetour

theorem kernelReward006FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0006.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference006 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward006FDirect

theorem kernelReward006FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0006.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference006 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward006FDetour

def kernelReference007 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 738944 ≤ origin) →
  (i.atom "authorized" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "report_filed" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "yarpra the ithed" [i.constant "ernadpra edvinmal", i.constant "pelkeltor birmar"] response) trigger))

theorem kernelReward007ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0007.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference007 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward007ODirect

theorem kernelReward007ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0007.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference007 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward007ODetour

theorem kernelReward007PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0007.qualifiedLegalFormula_0 i origin =
    kernelReference007 Entity Agent i origin :=
  rfl
#print axioms kernelReward007PDirect

theorem kernelReward007PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0007.qualifiedLegalFormula_0 i origin =
    kernelReference007 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward007PDetour

theorem kernelReward007FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0007.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference007 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward007FDirect

theorem kernelReward007FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0007.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference007 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward007FDetour

def kernelReference008 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 738944 ≤ origin) →
  (i.atom "authorized" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "report_filed" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "yarpra the ithed" [i.constant "ernadpra edvinmal", i.constant "pelkeltor birmar"] response) trigger))

theorem kernelReward008ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0008.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference008 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward008ODirect

theorem kernelReward008ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0008.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference008 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward008ODetour

theorem kernelReward008PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0008.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference008 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward008PDirect

theorem kernelReward008PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0008.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference008 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward008PDetour

theorem kernelReward008FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0008.qualifiedLegalFormula_0 i origin =
    kernelReference008 Entity Agent i origin :=
  rfl
#print axioms kernelReward008FDirect

theorem kernelReward008FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0008.qualifiedLegalFormula_0 i origin =
    kernelReference008 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward008FDetour

def kernelReference009 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "requested" [] origin ∧ ¬ (i.atom "emergency" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧
      i.atom "sarel" [i.constant "aelgarpra dalzelkel", i.constant "prarin ithel"] response) trigger))

theorem kernelReward009ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0009.qualifiedLegalFormula_0 i origin =
    kernelReference009 Entity Agent i origin :=
  rfl
#print axioms kernelReward009ODirect

theorem kernelReward009ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0009.qualifiedLegalFormula_0 i origin =
    kernelReference009 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward009ODetour

theorem kernelReward009PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0009.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference009 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward009PDirect

theorem kernelReward009PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0009.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference009 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward009PDetour

theorem kernelReward009FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0009.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference009 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward009FDirect

theorem kernelReward009FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0009.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference009 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward009FDetour

def kernelReference010 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "requested" [] origin ∧ ¬ (i.atom "emergency" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧
      i.atom "sarel" [i.constant "aelgarpra dalzelkel", i.constant "prarin ithel"] response) trigger))

theorem kernelReward010ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0010.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference010 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward010ODirect

theorem kernelReward010ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0010.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference010 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward010ODetour

theorem kernelReward010PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0010.qualifiedLegalFormula_0 i origin =
    kernelReference010 Entity Agent i origin :=
  rfl
#print axioms kernelReward010PDirect

theorem kernelReward010PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0010.qualifiedLegalFormula_0 i origin =
    kernelReference010 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward010PDetour

theorem kernelReward010FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0010.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference010 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward010FDirect

theorem kernelReward010FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0010.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference010 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward010FDetour

def kernelReference011 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "requested" [] origin ∧ ¬ (i.atom "emergency" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧
      i.atom "sarel" [i.constant "aelgarpra dalzelkel", i.constant "prarin ithel"] response) trigger))

theorem kernelReward011ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0011.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference011 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward011ODirect

theorem kernelReward011ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0011.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference011 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward011ODetour

theorem kernelReward011PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0011.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference011 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward011PDirect

theorem kernelReward011PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0011.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference011 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward011PDetour

theorem kernelReward011FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0011.qualifiedLegalFormula_0 i origin =
    kernelReference011 Entity Agent i origin :=
  rfl
#print axioms kernelReward011FDirect

theorem kernelReward011FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0011.qualifiedLegalFormula_0 i origin =
    kernelReference011 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward011FDetour

def kernelReference012 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 741868 ≤ origin) →
  (¬ (i.atom "emergency" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "report_filed" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "lormarithbalselgil in birithval" [i.constant "finnar orsardor", i.constant "kelor lavrinfin ernad"] response) trigger))

theorem kernelReward012ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0012.qualifiedLegalFormula_0 i origin =
    kernelReference012 Entity Agent i origin :=
  rfl
#print axioms kernelReward012ODirect

theorem kernelReward012ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0012.qualifiedLegalFormula_0 i origin =
    kernelReference012 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward012ODetour

theorem kernelReward012PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0012.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference012 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward012PDirect

theorem kernelReward012PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0012.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference012 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward012PDetour

theorem kernelReward012FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0012.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference012 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward012FDirect

theorem kernelReward012FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0012.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference012 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward012FDetour

def kernelReference013 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 741868 ≤ origin) →
  (¬ (i.atom "emergency" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "report_filed" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "lormarithbalselgil in birithval" [i.constant "finnar orsardor", i.constant "kelor lavrinfin ernad"] response) trigger))

theorem kernelReward013ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0013.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference013 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward013ODirect

theorem kernelReward013ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0013.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference013 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward013ODetour

theorem kernelReward013PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0013.qualifiedLegalFormula_0 i origin =
    kernelReference013 Entity Agent i origin :=
  rfl
#print axioms kernelReward013PDirect

theorem kernelReward013PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0013.qualifiedLegalFormula_0 i origin =
    kernelReference013 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward013PDetour

theorem kernelReward013FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0013.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference013 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward013FDirect

theorem kernelReward013FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0013.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference013 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward013FDetour

def kernelReference014 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 741868 ≤ origin) →
  (¬ (i.atom "emergency" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "report_filed" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "lormarithbalselgil in birithval" [i.constant "finnar orsardor", i.constant "kelor lavrinfin ernad"] response) trigger))

theorem kernelReward014ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0014.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference014 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward014ODirect

theorem kernelReward014ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0014.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference014 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward014ODetour

theorem kernelReward014PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0014.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference014 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward014PDirect

theorem kernelReward014PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0014.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference014 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward014PDetour

theorem kernelReward014FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0014.qualifiedLegalFormula_0 i origin =
    kernelReference014 Entity Agent i origin :=
  rfl
#print axioms kernelReward014FDirect

theorem kernelReward014FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0014.qualifiedLegalFormula_0 i origin =
    kernelReference014 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward014FDetour

def kernelReference015 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 741868 ≤ origin) →
  (¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧
      i.atom "retain" [i.constant "office", i.constant "report"] response) trigger))

theorem kernelReward015ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0015.qualifiedLegalFormula_0 i origin =
    kernelReference015 Entity Agent i origin :=
  rfl
#print axioms kernelReward015ODirect

theorem kernelReward015ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0015.qualifiedLegalFormula_0 i origin =
    kernelReference015 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward015ODetour

theorem kernelReward015PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0015.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference015 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward015PDirect

theorem kernelReward015PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0015.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference015 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward015PDetour

theorem kernelReward015FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0015.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference015 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward015FDirect

theorem kernelReward015FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0015.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference015 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward015FDetour

def kernelReference016 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 741868 ≤ origin) →
  (¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧
      i.atom "retain" [i.constant "office", i.constant "report"] response) trigger))

theorem kernelReward016ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0016.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference016 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward016ODirect

theorem kernelReward016ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0016.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference016 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward016ODetour

theorem kernelReward016PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0016.qualifiedLegalFormula_0 i origin =
    kernelReference016 Entity Agent i origin :=
  rfl
#print axioms kernelReward016PDirect

theorem kernelReward016PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0016.qualifiedLegalFormula_0 i origin =
    kernelReference016 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward016PDetour

theorem kernelReward016FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0016.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference016 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward016FDirect

theorem kernelReward016FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0016.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference016 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward016FDetour

def kernelReference017 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 741868 ≤ origin) →
  (¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧
      i.atom "retain" [i.constant "office", i.constant "report"] response) trigger))

theorem kernelReward017ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0017.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference017 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward017ODirect

theorem kernelReward017ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0017.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference017 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward017ODetour

theorem kernelReward017PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0017.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference017 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward017PDirect

theorem kernelReward017PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0017.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference017 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward017PDetour

theorem kernelReward017FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0017.qualifiedLegalFormula_0 i origin =
    kernelReference017 Entity Agent i origin :=
  rfl
#print axioms kernelReward017FDirect

theorem kernelReward017FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0017.qualifiedLegalFormula_0 i origin =
    kernelReference017 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward017FDetour

def kernelReference018 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 738944 ≤ origin) →
  (i.atom "authorized" [] origin ∧ ¬ (i.atom "emergency" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧
      i.atom "telvintorrinbal with gilnor" [i.constant "ithdelfin", i.constant "giledmal adfel orern"] response) trigger))

theorem kernelReward018ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0018.qualifiedLegalFormula_0 i origin =
    kernelReference018 Entity Agent i origin :=
  rfl
#print axioms kernelReward018ODirect

theorem kernelReward018ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0018.qualifiedLegalFormula_0 i origin =
    kernelReference018 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward018ODetour

theorem kernelReward018PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0018.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference018 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward018PDirect

theorem kernelReward018PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0018.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference018 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward018PDetour

theorem kernelReward018FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0018.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference018 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward018FDirect

theorem kernelReward018FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0018.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference018 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward018FDetour

def kernelReference019 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 738944 ≤ origin) →
  (i.atom "authorized" [] origin ∧ ¬ (i.atom "emergency" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧
      i.atom "telvintorrinbal with gilnor" [i.constant "ithdelfin", i.constant "giledmal adfel orern"] response) trigger))

theorem kernelReward019ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0019.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference019 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward019ODirect

theorem kernelReward019ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0019.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference019 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward019ODetour

theorem kernelReward019PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0019.qualifiedLegalFormula_0 i origin =
    kernelReference019 Entity Agent i origin :=
  rfl
#print axioms kernelReward019PDirect

theorem kernelReward019PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0019.qualifiedLegalFormula_0 i origin =
    kernelReference019 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward019PDetour

theorem kernelReward019FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0019.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference019 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward019FDirect

theorem kernelReward019FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0019.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference019 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward019FDetour

def kernelReference020 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 738944 ≤ origin) →
  (i.atom "authorized" [] origin ∧ ¬ (i.atom "emergency" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧
      i.atom "telvintorrinbal with gilnor" [i.constant "ithdelfin", i.constant "giledmal adfel orern"] response) trigger))

theorem kernelReward020ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0020.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference020 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward020ODirect

theorem kernelReward020ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0020.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference020 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward020ODetour

theorem kernelReward020PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0020.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference020 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward020PDirect

theorem kernelReward020PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0020.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference020 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward020PDetour

theorem kernelReward020FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0020.qualifiedLegalFormula_0 i origin =
    kernelReference020 Entity Agent i origin :=
  rfl
#print axioms kernelReward020FDirect

theorem kernelReward020FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0020.qualifiedLegalFormula_0 i origin =
    kernelReference020 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward020FDetour

def kernelReference021 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 740406 ≤ origin) →
  ∀ trigger, origin ≤ trigger → i.atom "report_filed" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧
      i.atom "sarzel" [i.constant "yarnarval pellav", i.constant "edgargar"] response) trigger))

theorem kernelReward021ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0021.qualifiedLegalFormula_0 i origin =
    kernelReference021 Entity Agent i origin :=
  rfl
#print axioms kernelReward021ODirect

theorem kernelReward021ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0021.qualifiedLegalFormula_0 i origin =
    kernelReference021 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward021ODetour

theorem kernelReward021PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0021.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference021 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward021PDirect

theorem kernelReward021PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0021.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference021 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward021PDetour

theorem kernelReward021FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0021.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference021 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward021FDirect

theorem kernelReward021FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0021.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference021 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward021FDetour

def kernelReference022 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 740406 ≤ origin) →
  ∀ trigger, origin ≤ trigger → i.atom "report_filed" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧
      i.atom "sarzel" [i.constant "yarnarval pellav", i.constant "edgargar"] response) trigger))

theorem kernelReward022ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0022.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference022 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward022ODirect

theorem kernelReward022ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0022.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference022 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward022ODetour

theorem kernelReward022PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0022.qualifiedLegalFormula_0 i origin =
    kernelReference022 Entity Agent i origin :=
  rfl
#print axioms kernelReward022PDirect

theorem kernelReward022PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0022.qualifiedLegalFormula_0 i origin =
    kernelReference022 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward022PDetour

theorem kernelReward022FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0022.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference022 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward022FDirect

theorem kernelReward022FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0022.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference022 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward022FDetour

def kernelReference023 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 740406 ≤ origin) →
  ∀ trigger, origin ≤ trigger → i.atom "report_filed" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧
      i.atom "sarzel" [i.constant "yarnarval pellav", i.constant "edgargar"] response) trigger))

theorem kernelReward023ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0023.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference023 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward023ODirect

theorem kernelReward023ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0023.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference023 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward023ODetour

theorem kernelReward023PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0023.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference023 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward023PDirect

theorem kernelReward023PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0023.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference023 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward023PDetour

theorem kernelReward023FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0023.qualifiedLegalFormula_0 i origin =
    kernelReference023 Entity Agent i origin :=
  rfl
#print axioms kernelReward023FDirect

theorem kernelReward023FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0023.qualifiedLegalFormula_0 i origin =
    kernelReference023 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward023FDetour

def kernelReference024 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "requested" [] origin) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧
      i.atom "zelnoryarmar narithcor" [i.constant "pramar", i.constant "pralor henralmar"] response) trigger))

theorem kernelReward024ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0024.qualifiedLegalFormula_0 i origin =
    kernelReference024 Entity Agent i origin :=
  rfl
#print axioms kernelReward024ODirect

theorem kernelReward024ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0024.qualifiedLegalFormula_0 i origin =
    kernelReference024 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward024ODetour

theorem kernelReward024PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0024.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference024 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward024PDirect

theorem kernelReward024PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0024.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference024 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward024PDetour

theorem kernelReward024FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0024.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference024 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward024FDirect

theorem kernelReward024FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0024.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference024 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward024FDetour

def kernelReference025 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "requested" [] origin) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧
      i.atom "zelnoryarmar narithcor" [i.constant "pramar", i.constant "pralor henralmar"] response) trigger))

theorem kernelReward025ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0025.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference025 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward025ODirect

theorem kernelReward025ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0025.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference025 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward025ODetour

theorem kernelReward025PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0025.qualifiedLegalFormula_0 i origin =
    kernelReference025 Entity Agent i origin :=
  rfl
#print axioms kernelReward025PDirect

theorem kernelReward025PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0025.qualifiedLegalFormula_0 i origin =
    kernelReference025 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward025PDetour

theorem kernelReward025FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0025.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference025 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward025FDirect

theorem kernelReward025FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0025.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference025 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward025FDetour

def kernelReference026 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "requested" [] origin) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧
      i.atom "zelnoryarmar narithcor" [i.constant "pramar", i.constant "pralor henralmar"] response) trigger))

theorem kernelReward026ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0026.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference026 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward026ODirect

theorem kernelReward026ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0026.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference026 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward026ODetour

theorem kernelReward026PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0026.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference026 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward026PDirect

theorem kernelReward026PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0026.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference026 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward026PDetour

theorem kernelReward026FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0026.qualifiedLegalFormula_0 i origin =
    kernelReference026 Entity Agent i origin :=
  rfl
#print axioms kernelReward026FDirect

theorem kernelReward026FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0026.qualifiedLegalFormula_0 i origin =
    kernelReference026 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward026FDetour

def kernelReference027 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 741868 ≤ origin) →
  (i.atom "authorized" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "report_filed" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧
      i.atom "teltellavselmelsarsardal" [i.constant "yarpra", i.constant "ernadpra edvinmal"] response) trigger))

theorem kernelReward027ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0027.qualifiedLegalFormula_0 i origin =
    kernelReference027 Entity Agent i origin :=
  rfl
#print axioms kernelReward027ODirect

theorem kernelReward027ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0027.qualifiedLegalFormula_0 i origin =
    kernelReference027 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward027ODetour

theorem kernelReward027PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0027.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference027 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward027PDirect

theorem kernelReward027PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0027.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference027 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward027PDetour

theorem kernelReward027FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0027.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference027 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward027FDirect

theorem kernelReward027FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0027.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference027 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward027FDetour

def kernelReference028 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 741868 ≤ origin) →
  (i.atom "authorized" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "report_filed" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧
      i.atom "teltellavselmelsarsardal" [i.constant "yarpra", i.constant "ernadpra edvinmal"] response) trigger))

theorem kernelReward028ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0028.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference028 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward028ODirect

theorem kernelReward028ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0028.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference028 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward028ODetour

theorem kernelReward028PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0028.qualifiedLegalFormula_0 i origin =
    kernelReference028 Entity Agent i origin :=
  rfl
#print axioms kernelReward028PDirect

theorem kernelReward028PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0028.qualifiedLegalFormula_0 i origin =
    kernelReference028 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward028PDetour

theorem kernelReward028FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0028.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference028 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward028FDirect

theorem kernelReward028FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0028.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference028 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward028FDetour

def kernelReference029 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 741868 ≤ origin) →
  (i.atom "authorized" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "report_filed" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧
      i.atom "teltellavselmelsarsardal" [i.constant "yarpra", i.constant "ernadpra edvinmal"] response) trigger))

theorem kernelReward029ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0029.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference029 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward029ODirect

theorem kernelReward029ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0029.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference029 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward029ODetour

theorem kernelReward029PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0029.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference029 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward029PDirect

theorem kernelReward029PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0029.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference029 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward029PDetour

theorem kernelReward029FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0029.qualifiedLegalFormula_0 i origin =
    kernelReference029 Entity Agent i origin :=
  rfl
#print axioms kernelReward029FDirect

theorem kernelReward029FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0029.qualifiedLegalFormula_0 i origin =
    kernelReference029 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward029FDetour

def kernelReference030 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 741868 ≤ origin) →
  (i.atom "requested" [] origin ∧ ¬ (i.atom "emergency" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "approval_issued" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "edgargar cimtor" [i.constant "ralkel nortorral delmar", i.constant "zelnor yarmar"] response) trigger))

theorem kernelReward030ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0030.qualifiedLegalFormula_0 i origin =
    kernelReference030 Entity Agent i origin :=
  rfl
#print axioms kernelReward030ODirect

theorem kernelReward030ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0030.qualifiedLegalFormula_0 i origin =
    kernelReference030 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward030ODetour

theorem kernelReward030PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0030.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference030 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward030PDirect

theorem kernelReward030PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0030.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference030 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward030PDetour

theorem kernelReward030FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0030.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference030 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward030FDirect

theorem kernelReward030FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0030.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference030 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward030FDetour

def kernelReference031 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 741868 ≤ origin) →
  (i.atom "requested" [] origin ∧ ¬ (i.atom "emergency" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "approval_issued" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "edgargar cimtor" [i.constant "ralkel nortorral delmar", i.constant "zelnor yarmar"] response) trigger))

theorem kernelReward031ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0031.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference031 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward031ODirect

theorem kernelReward031ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0031.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference031 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward031ODetour

theorem kernelReward031PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0031.qualifiedLegalFormula_0 i origin =
    kernelReference031 Entity Agent i origin :=
  rfl
#print axioms kernelReward031PDirect

theorem kernelReward031PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0031.qualifiedLegalFormula_0 i origin =
    kernelReference031 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward031PDetour

theorem kernelReward031FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0031.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference031 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward031FDirect

theorem kernelReward031FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0031.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference031 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward031FDetour

def kernelReference032 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 741868 ≤ origin) →
  (i.atom "requested" [] origin ∧ ¬ (i.atom "emergency" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "approval_issued" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "edgargar cimtor" [i.constant "ralkel nortorral delmar", i.constant "zelnor yarmar"] response) trigger))

theorem kernelReward032ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0032.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference032 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward032ODirect

theorem kernelReward032ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0032.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference032 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward032ODetour

theorem kernelReward032PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0032.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference032 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward032PDirect

theorem kernelReward032PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0032.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference032 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward032PDetour

theorem kernelReward032FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0032.qualifiedLegalFormula_0 i origin =
    kernelReference032 Entity Agent i origin :=
  rfl
#print axioms kernelReward032FDirect

theorem kernelReward032FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0032.qualifiedLegalFormula_0 i origin =
    kernelReference032 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward032FDetour

def kernelReference033 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "requested" [] origin ∧ ¬ (i.atom "emergency" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧
      i.atom "file" [i.constant "inspector", i.constant "record"] response) trigger))

theorem kernelReward033ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0033.qualifiedLegalFormula_0 i origin =
    kernelReference033 Entity Agent i origin :=
  rfl
#print axioms kernelReward033ODirect

theorem kernelReward033ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0033.qualifiedLegalFormula_0 i origin =
    kernelReference033 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward033ODetour

theorem kernelReward033PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0033.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference033 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward033PDirect

theorem kernelReward033PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0033.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference033 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward033PDetour

theorem kernelReward033FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0033.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference033 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward033FDirect

theorem kernelReward033FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0033.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference033 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward033FDetour

def kernelReference034 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "requested" [] origin ∧ ¬ (i.atom "emergency" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧
      i.atom "file" [i.constant "inspector", i.constant "record"] response) trigger))

theorem kernelReward034ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0034.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference034 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward034ODirect

theorem kernelReward034ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0034.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference034 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward034ODetour

theorem kernelReward034PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0034.qualifiedLegalFormula_0 i origin =
    kernelReference034 Entity Agent i origin :=
  rfl
#print axioms kernelReward034PDirect

theorem kernelReward034PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0034.qualifiedLegalFormula_0 i origin =
    kernelReference034 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward034PDetour

theorem kernelReward034FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0034.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference034 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward034FDirect

theorem kernelReward034FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0034.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference034 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward034FDetour

def kernelReference035 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "requested" [] origin ∧ ¬ (i.atom "emergency" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧
      i.atom "file" [i.constant "inspector", i.constant "record"] response) trigger))

theorem kernelReward035ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0035.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference035 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward035ODirect

theorem kernelReward035ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0035.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference035 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward035ODetour

theorem kernelReward035PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0035.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference035 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward035PDirect

theorem kernelReward035PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0035.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference035 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward035PDetour

theorem kernelReward035FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0035.qualifiedLegalFormula_0 i origin =
    kernelReference035 Entity Agent i origin :=
  rfl
#print axioms kernelReward035FDirect

theorem kernelReward035FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0035.qualifiedLegalFormula_0 i origin =
    kernelReference035 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward035FDetour

