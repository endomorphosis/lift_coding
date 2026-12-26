import LegalCalendar
open LegalCalendar

def kernelReference000 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "requested" [] origin) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧
      i.atom "retain" [i.constant "office", i.constant "report"] response) trigger))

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
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "requested" [] origin) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧
      i.atom "retain" [i.constant "office", i.constant "report"] response) trigger))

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
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "requested" [] origin) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧
      i.atom "retain" [i.constant "office", i.constant "report"] response) trigger))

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
  (¬ (i.atom "emergency" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧
      i.atom "publish" [i.constant "board", i.constant "record"] response) trigger))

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
  (¬ (i.atom "emergency" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧
      i.atom "publish" [i.constant "board", i.constant "record"] response) trigger))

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
  (¬ (i.atom "emergency" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧
      i.atom "publish" [i.constant "board", i.constant "record"] response) trigger))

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
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "retain" [i.constant "board", i.constant "notice"] response) trigger))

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
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "retain" [i.constant "board", i.constant "notice"] response) trigger))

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
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "retain" [i.constant "board", i.constant "notice"] response) trigger))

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
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 741868 ≤ origin) →
  (i.atom "authorized" [] origin ∧ ¬ (i.atom "emergency" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "report_filed" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧
      i.atom "file" [i.constant "board", i.constant "notice"] response) trigger))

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
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 741868 ≤ origin) →
  (i.atom "authorized" [] origin ∧ ¬ (i.atom "emergency" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "report_filed" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧
      i.atom "file" [i.constant "board", i.constant "notice"] response) trigger))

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
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 741868 ≤ origin) →
  (i.atom "authorized" [] origin ∧ ¬ (i.atom "emergency" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "report_filed" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧
      i.atom "file" [i.constant "board", i.constant "notice"] response) trigger))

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
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  ∀ trigger, origin ≤ trigger → i.atom "report_filed" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "file" [i.constant "board", i.constant "report"] response) trigger))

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
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  ∀ trigger, origin ≤ trigger → i.atom "report_filed" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "file" [i.constant "board", i.constant "report"] response) trigger))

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
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  ∀ trigger, origin ≤ trigger → i.atom "report_filed" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "file" [i.constant "board", i.constant "report"] response) trigger))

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
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 740406 ≤ origin) →
  (¬ (i.atom "emergency" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "approval_issued" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "retain" [i.constant "inspector", i.constant "notice"] response) trigger))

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
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 740406 ≤ origin) →
  (¬ (i.atom "emergency" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "approval_issued" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "retain" [i.constant "inspector", i.constant "notice"] response) trigger))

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
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 740406 ≤ origin) →
  (¬ (i.atom "emergency" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "approval_issued" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "retain" [i.constant "inspector", i.constant "notice"] response) trigger))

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
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 741868 ≤ origin) →
  (¬ (i.atom "emergency" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "file" [i.constant "inspector", i.constant "notice"] response) trigger))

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
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 741868 ≤ origin) →
  (¬ (i.atom "emergency" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "file" [i.constant "inspector", i.constant "notice"] response) trigger))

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
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 741868 ≤ origin) →
  (¬ (i.atom "emergency" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "file" [i.constant "inspector", i.constant "notice"] response) trigger))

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
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 738944 ≤ origin) →
  (i.atom "authorized" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "approval_issued" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧
      i.atom "retain" [i.constant "board", i.constant "notice"] response) trigger))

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
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 738944 ≤ origin) →
  (i.atom "authorized" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "approval_issued" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧
      i.atom "retain" [i.constant "board", i.constant "notice"] response) trigger))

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
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 738944 ≤ origin) →
  (i.atom "authorized" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "approval_issued" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧
      i.atom "retain" [i.constant "board", i.constant "notice"] response) trigger))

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
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 741868 ≤ origin) →
  (i.atom "authorized" [] origin) →
  ∀ trigger, origin ≤ trigger → i.atom "report_filed" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "publish" [i.constant "inspector", i.constant "report"] response) trigger))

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
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 741868 ≤ origin) →
  (i.atom "authorized" [] origin) →
  ∀ trigger, origin ≤ trigger → i.atom "report_filed" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "publish" [i.constant "inspector", i.constant "report"] response) trigger))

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
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 741868 ≤ origin) →
  (i.atom "authorized" [] origin) →
  ∀ trigger, origin ≤ trigger → i.atom "report_filed" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "publish" [i.constant "inspector", i.constant "report"] response) trigger))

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
  (i.atom "requested" [] origin) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧
      i.atom "file" [i.constant "inspector", i.constant "report"] response) trigger))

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
  (i.atom "requested" [] origin) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧
      i.atom "file" [i.constant "inspector", i.constant "report"] response) trigger))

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
  (i.atom "requested" [] origin) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧
      i.atom "file" [i.constant "inspector", i.constant "report"] response) trigger))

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
  (¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "retain" [i.constant "agency", i.constant "report"] response) trigger))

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
  (¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "retain" [i.constant "agency", i.constant "report"] response) trigger))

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
  (¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "retain" [i.constant "agency", i.constant "report"] response) trigger))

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
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 738944 ≤ origin) →
  (i.atom "requested" [] origin) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧
      i.atom "file" [i.constant "board", i.constant "notice"] response) trigger))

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
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 738944 ≤ origin) →
  (i.atom "requested" [] origin) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧
      i.atom "file" [i.constant "board", i.constant "notice"] response) trigger))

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
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 738944 ≤ origin) →
  (i.atom "requested" [] origin) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧
      i.atom "file" [i.constant "board", i.constant "notice"] response) trigger))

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

def kernelReference036 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 738944 ≤ origin) →
  (¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧
      i.atom "publish" [i.constant "board", i.constant "report"] response) trigger))

theorem kernelReward036ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0036.qualifiedLegalFormula_0 i origin =
    kernelReference036 Entity Agent i origin :=
  rfl
#print axioms kernelReward036ODirect

theorem kernelReward036ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0036.qualifiedLegalFormula_0 i origin =
    kernelReference036 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward036ODetour

theorem kernelReward036PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0036.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference036 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward036PDirect

theorem kernelReward036PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0036.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference036 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward036PDetour

theorem kernelReward036FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0036.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference036 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward036FDirect

theorem kernelReward036FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0036.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference036 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward036FDetour

def kernelReference037 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 738944 ≤ origin) →
  (¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧
      i.atom "publish" [i.constant "board", i.constant "report"] response) trigger))

theorem kernelReward037ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0037.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference037 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward037ODirect

theorem kernelReward037ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0037.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference037 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward037ODetour

theorem kernelReward037PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0037.qualifiedLegalFormula_0 i origin =
    kernelReference037 Entity Agent i origin :=
  rfl
#print axioms kernelReward037PDirect

theorem kernelReward037PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0037.qualifiedLegalFormula_0 i origin =
    kernelReference037 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward037PDetour

theorem kernelReward037FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0037.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference037 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward037FDirect

theorem kernelReward037FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0037.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference037 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward037FDetour

def kernelReference038 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 738944 ≤ origin) →
  (¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧
      i.atom "publish" [i.constant "board", i.constant "report"] response) trigger))

theorem kernelReward038ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0038.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference038 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward038ODirect

theorem kernelReward038ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0038.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference038 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward038ODetour

theorem kernelReward038PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0038.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference038 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward038PDirect

theorem kernelReward038PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0038.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference038 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward038PDetour

theorem kernelReward038FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0038.qualifiedLegalFormula_0 i origin =
    kernelReference038 Entity Agent i origin :=
  rfl
#print axioms kernelReward038FDirect

theorem kernelReward038FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0038.qualifiedLegalFormula_0 i origin =
    kernelReference038 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward038FDetour

def kernelReference039 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 740406 ≤ origin) →
  (i.atom "authorized" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧
      i.atom "file" [i.constant "office", i.constant "report"] response) trigger))

theorem kernelReward039ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0039.qualifiedLegalFormula_0 i origin =
    kernelReference039 Entity Agent i origin :=
  rfl
#print axioms kernelReward039ODirect

theorem kernelReward039ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0039.qualifiedLegalFormula_0 i origin =
    kernelReference039 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward039ODetour

theorem kernelReward039PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0039.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference039 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward039PDirect

theorem kernelReward039PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0039.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference039 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward039PDetour

theorem kernelReward039FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0039.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference039 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward039FDirect

theorem kernelReward039FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0039.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference039 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward039FDetour

def kernelReference040 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 740406 ≤ origin) →
  (i.atom "authorized" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧
      i.atom "file" [i.constant "office", i.constant "report"] response) trigger))

theorem kernelReward040ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0040.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference040 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward040ODirect

theorem kernelReward040ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0040.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference040 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward040ODetour

theorem kernelReward040PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0040.qualifiedLegalFormula_0 i origin =
    kernelReference040 Entity Agent i origin :=
  rfl
#print axioms kernelReward040PDirect

theorem kernelReward040PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0040.qualifiedLegalFormula_0 i origin =
    kernelReference040 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward040PDetour

theorem kernelReward040FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0040.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference040 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward040FDirect

theorem kernelReward040FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0040.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference040 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward040FDetour

def kernelReference041 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 740406 ≤ origin) →
  (i.atom "authorized" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧
      i.atom "file" [i.constant "office", i.constant "report"] response) trigger))

theorem kernelReward041ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0041.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference041 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward041ODirect

theorem kernelReward041ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0041.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference041 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward041ODetour

theorem kernelReward041PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0041.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference041 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward041PDirect

theorem kernelReward041PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0041.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference041 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward041PDetour

theorem kernelReward041FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0041.qualifiedLegalFormula_0 i origin =
    kernelReference041 Entity Agent i origin :=
  rfl
#print axioms kernelReward041FDirect

theorem kernelReward041FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0041.qualifiedLegalFormula_0 i origin =
    kernelReference041 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward041FDetour

def kernelReference042 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "authorized" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧
      i.atom "retain" [i.constant "board", i.constant "report"] response) trigger))

theorem kernelReward042ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0042.qualifiedLegalFormula_0 i origin =
    kernelReference042 Entity Agent i origin :=
  rfl
#print axioms kernelReward042ODirect

theorem kernelReward042ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0042.qualifiedLegalFormula_0 i origin =
    kernelReference042 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward042ODetour

theorem kernelReward042PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0042.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference042 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward042PDirect

theorem kernelReward042PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0042.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference042 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward042PDetour

theorem kernelReward042FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0042.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference042 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward042FDirect

theorem kernelReward042FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0042.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference042 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward042FDetour

def kernelReference043 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "authorized" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧
      i.atom "retain" [i.constant "board", i.constant "report"] response) trigger))

theorem kernelReward043ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0043.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference043 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward043ODirect

theorem kernelReward043ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0043.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference043 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward043ODetour

theorem kernelReward043PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0043.qualifiedLegalFormula_0 i origin =
    kernelReference043 Entity Agent i origin :=
  rfl
#print axioms kernelReward043PDirect

theorem kernelReward043PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0043.qualifiedLegalFormula_0 i origin =
    kernelReference043 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward043PDetour

theorem kernelReward043FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0043.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference043 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward043FDirect

theorem kernelReward043FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0043.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference043 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward043FDetour

def kernelReference044 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "authorized" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧
      i.atom "retain" [i.constant "board", i.constant "report"] response) trigger))

theorem kernelReward044ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0044.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference044 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward044ODirect

theorem kernelReward044ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0044.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference044 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward044ODetour

theorem kernelReward044PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0044.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference044 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward044PDirect

theorem kernelReward044PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0044.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference044 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward044PDetour

theorem kernelReward044FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0044.qualifiedLegalFormula_0 i origin =
    kernelReference044 Entity Agent i origin :=
  rfl
#print axioms kernelReward044FDirect

theorem kernelReward044FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0044.qualifiedLegalFormula_0 i origin =
    kernelReference044 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward044FDetour

def kernelReference045 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 740406 ≤ origin) →
  (¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧
      i.atom "file" [i.constant "board", i.constant "report"] response) trigger))

theorem kernelReward045ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0045.qualifiedLegalFormula_0 i origin =
    kernelReference045 Entity Agent i origin :=
  rfl
#print axioms kernelReward045ODirect

theorem kernelReward045ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0045.qualifiedLegalFormula_0 i origin =
    kernelReference045 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward045ODetour

theorem kernelReward045PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0045.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference045 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward045PDirect

theorem kernelReward045PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0045.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference045 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward045PDetour

theorem kernelReward045FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0045.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference045 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward045FDirect

theorem kernelReward045FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0045.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference045 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward045FDetour

def kernelReference046 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 740406 ≤ origin) →
  (¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧
      i.atom "file" [i.constant "board", i.constant "report"] response) trigger))

theorem kernelReward046ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0046.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference046 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward046ODirect

theorem kernelReward046ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0046.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference046 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward046ODetour

theorem kernelReward046PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0046.qualifiedLegalFormula_0 i origin =
    kernelReference046 Entity Agent i origin :=
  rfl
#print axioms kernelReward046PDirect

theorem kernelReward046PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0046.qualifiedLegalFormula_0 i origin =
    kernelReference046 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward046PDetour

theorem kernelReward046FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0046.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference046 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward046FDirect

theorem kernelReward046FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0046.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference046 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward046FDetour

def kernelReference047 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 740406 ≤ origin) →
  (¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧
      i.atom "file" [i.constant "board", i.constant "report"] response) trigger))

theorem kernelReward047ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0047.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference047 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward047ODirect

theorem kernelReward047ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0047.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference047 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward047ODetour

theorem kernelReward047PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0047.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference047 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward047PDirect

theorem kernelReward047PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0047.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference047 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward047PDetour

theorem kernelReward047FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0047.qualifiedLegalFormula_0 i origin =
    kernelReference047 Entity Agent i origin :=
  rfl
#print axioms kernelReward047FDirect

theorem kernelReward047FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0047.qualifiedLegalFormula_0 i origin =
    kernelReference047 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward047FDetour

def kernelReference048 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "requested" [] origin) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧
      i.atom "publish" [i.constant "office", i.constant "record"] response) trigger))

theorem kernelReward048ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0048.qualifiedLegalFormula_0 i origin =
    kernelReference048 Entity Agent i origin :=
  rfl
#print axioms kernelReward048ODirect

theorem kernelReward048ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0048.qualifiedLegalFormula_0 i origin =
    kernelReference048 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward048ODetour

theorem kernelReward048PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0048.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference048 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward048PDirect

theorem kernelReward048PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0048.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference048 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward048PDetour

theorem kernelReward048FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0048.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference048 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward048FDirect

theorem kernelReward048FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0048.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference048 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward048FDetour

def kernelReference049 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "requested" [] origin) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧
      i.atom "publish" [i.constant "office", i.constant "record"] response) trigger))

theorem kernelReward049ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0049.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference049 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward049ODirect

theorem kernelReward049ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0049.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference049 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward049ODetour

theorem kernelReward049PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0049.qualifiedLegalFormula_0 i origin =
    kernelReference049 Entity Agent i origin :=
  rfl
#print axioms kernelReward049PDirect

theorem kernelReward049PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0049.qualifiedLegalFormula_0 i origin =
    kernelReference049 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward049PDetour

theorem kernelReward049FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0049.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference049 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward049FDirect

theorem kernelReward049FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0049.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference049 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward049FDetour

def kernelReference050 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "requested" [] origin) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧
      i.atom "publish" [i.constant "office", i.constant "record"] response) trigger))

theorem kernelReward050ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0050.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference050 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward050ODirect

theorem kernelReward050ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0050.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference050 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward050ODetour

theorem kernelReward050PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0050.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference050 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward050PDirect

theorem kernelReward050PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0050.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference050 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward050PDetour

theorem kernelReward050FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0050.qualifiedLegalFormula_0 i origin =
    kernelReference050 Entity Agent i origin :=
  rfl
#print axioms kernelReward050FDirect

theorem kernelReward050FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0050.qualifiedLegalFormula_0 i origin =
    kernelReference050 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward050FDetour

def kernelReference051 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "requested" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "publish" [i.constant "board", i.constant "report"] response) trigger))

theorem kernelReward051ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0051.qualifiedLegalFormula_0 i origin =
    kernelReference051 Entity Agent i origin :=
  rfl
#print axioms kernelReward051ODirect

theorem kernelReward051ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0051.qualifiedLegalFormula_0 i origin =
    kernelReference051 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward051ODetour

theorem kernelReward051PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0051.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference051 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward051PDirect

theorem kernelReward051PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0051.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference051 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward051PDetour

theorem kernelReward051FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0051.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference051 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward051FDirect

theorem kernelReward051FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0051.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference051 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward051FDetour

def kernelReference052 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "requested" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "publish" [i.constant "board", i.constant "report"] response) trigger))

theorem kernelReward052ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0052.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference052 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward052ODirect

theorem kernelReward052ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0052.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference052 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward052ODetour

theorem kernelReward052PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0052.qualifiedLegalFormula_0 i origin =
    kernelReference052 Entity Agent i origin :=
  rfl
#print axioms kernelReward052PDirect

theorem kernelReward052PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0052.qualifiedLegalFormula_0 i origin =
    kernelReference052 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward052PDetour

theorem kernelReward052FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0052.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference052 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward052FDirect

theorem kernelReward052FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0052.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference052 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward052FDetour

def kernelReference053 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "requested" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "publish" [i.constant "board", i.constant "report"] response) trigger))

theorem kernelReward053ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0053.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference053 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward053ODirect

theorem kernelReward053ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0053.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference053 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward053ODetour

theorem kernelReward053PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0053.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference053 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward053PDirect

theorem kernelReward053PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0053.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference053 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward053PDetour

theorem kernelReward053FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0053.qualifiedLegalFormula_0 i origin =
    kernelReference053 Entity Agent i origin :=
  rfl
#print axioms kernelReward053FDirect

theorem kernelReward053FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0053.qualifiedLegalFormula_0 i origin =
    kernelReference053 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward053FDetour

def kernelReference054 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "requested" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "approval_issued" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧
      i.atom "file" [i.constant "office", i.constant "notice"] response) trigger))

theorem kernelReward054ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0054.qualifiedLegalFormula_0 i origin =
    kernelReference054 Entity Agent i origin :=
  rfl
#print axioms kernelReward054ODirect

theorem kernelReward054ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0054.qualifiedLegalFormula_0 i origin =
    kernelReference054 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward054ODetour

theorem kernelReward054PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0054.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference054 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward054PDirect

theorem kernelReward054PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0054.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference054 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward054PDetour

theorem kernelReward054FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0054.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference054 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward054FDirect

theorem kernelReward054FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0054.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference054 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward054FDetour

def kernelReference055 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "requested" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "approval_issued" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧
      i.atom "file" [i.constant "office", i.constant "notice"] response) trigger))

theorem kernelReward055ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0055.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference055 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward055ODirect

theorem kernelReward055ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0055.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference055 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward055ODetour

theorem kernelReward055PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0055.qualifiedLegalFormula_0 i origin =
    kernelReference055 Entity Agent i origin :=
  rfl
#print axioms kernelReward055PDirect

theorem kernelReward055PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0055.qualifiedLegalFormula_0 i origin =
    kernelReference055 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward055PDetour

theorem kernelReward055FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0055.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference055 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward055FDirect

theorem kernelReward055FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0055.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference055 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward055FDetour

def kernelReference056 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "requested" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "approval_issued" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧
      i.atom "file" [i.constant "office", i.constant "notice"] response) trigger))

theorem kernelReward056ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0056.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference056 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward056ODirect

theorem kernelReward056ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0056.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference056 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward056ODetour

theorem kernelReward056PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0056.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference056 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward056PDirect

theorem kernelReward056PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0056.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference056 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward056PDetour

theorem kernelReward056FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0056.qualifiedLegalFormula_0 i origin =
    kernelReference056 Entity Agent i origin :=
  rfl
#print axioms kernelReward056FDirect

theorem kernelReward056FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0056.qualifiedLegalFormula_0 i origin =
    kernelReference056 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward056FDetour

def kernelReference057 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 740406 ≤ origin) →
  ∀ trigger, origin ≤ trigger → i.atom "report_filed" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧
      i.atom "retain" [i.constant "agency", i.constant "report"] response) trigger))

theorem kernelReward057ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0057.qualifiedLegalFormula_0 i origin =
    kernelReference057 Entity Agent i origin :=
  rfl
#print axioms kernelReward057ODirect

theorem kernelReward057ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0057.qualifiedLegalFormula_0 i origin =
    kernelReference057 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward057ODetour

theorem kernelReward057PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0057.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference057 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward057PDirect

theorem kernelReward057PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0057.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference057 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward057PDetour

theorem kernelReward057FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0057.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference057 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward057FDirect

theorem kernelReward057FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0057.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference057 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward057FDetour

def kernelReference058 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 740406 ≤ origin) →
  ∀ trigger, origin ≤ trigger → i.atom "report_filed" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧
      i.atom "retain" [i.constant "agency", i.constant "report"] response) trigger))

theorem kernelReward058ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0058.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference058 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward058ODirect

theorem kernelReward058ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0058.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference058 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward058ODetour

theorem kernelReward058PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0058.qualifiedLegalFormula_0 i origin =
    kernelReference058 Entity Agent i origin :=
  rfl
#print axioms kernelReward058PDirect

theorem kernelReward058PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0058.qualifiedLegalFormula_0 i origin =
    kernelReference058 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward058PDetour

theorem kernelReward058FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0058.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference058 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward058FDirect

theorem kernelReward058FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0058.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference058 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward058FDetour

def kernelReference059 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 740406 ≤ origin) →
  ∀ trigger, origin ≤ trigger → i.atom "report_filed" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧
      i.atom "retain" [i.constant "agency", i.constant "report"] response) trigger))

theorem kernelReward059ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0059.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference059 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward059ODirect

theorem kernelReward059ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0059.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference059 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward059ODetour

theorem kernelReward059PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0059.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference059 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward059PDirect

theorem kernelReward059PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0059.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference059 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward059PDetour

theorem kernelReward059FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0059.qualifiedLegalFormula_0 i origin =
    kernelReference059 Entity Agent i origin :=
  rfl
#print axioms kernelReward059FDirect

theorem kernelReward059FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0059.qualifiedLegalFormula_0 i origin =
    kernelReference059 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward059FDetour

def kernelReference060 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "requested" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "file" [i.constant "agency", i.constant "record"] response) trigger))

theorem kernelReward060ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0060.qualifiedLegalFormula_0 i origin =
    kernelReference060 Entity Agent i origin :=
  rfl
#print axioms kernelReward060ODirect

theorem kernelReward060ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0060.qualifiedLegalFormula_0 i origin =
    kernelReference060 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward060ODetour

theorem kernelReward060PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0060.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference060 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward060PDirect

theorem kernelReward060PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0060.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference060 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward060PDetour

theorem kernelReward060FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0060.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference060 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward060FDirect

theorem kernelReward060FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0060.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference060 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward060FDetour

def kernelReference061 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "requested" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "file" [i.constant "agency", i.constant "record"] response) trigger))

theorem kernelReward061ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0061.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference061 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward061ODirect

theorem kernelReward061ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0061.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference061 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward061ODetour

theorem kernelReward061PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0061.qualifiedLegalFormula_0 i origin =
    kernelReference061 Entity Agent i origin :=
  rfl
#print axioms kernelReward061PDirect

theorem kernelReward061PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0061.qualifiedLegalFormula_0 i origin =
    kernelReference061 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward061PDetour

theorem kernelReward061FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0061.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference061 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward061FDirect

theorem kernelReward061FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0061.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference061 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward061FDetour

def kernelReference062 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "requested" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "file" [i.constant "agency", i.constant "record"] response) trigger))

theorem kernelReward062ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0062.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference062 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward062ODirect

theorem kernelReward062ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0062.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference062 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward062ODetour

theorem kernelReward062PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0062.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference062 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward062PDirect

theorem kernelReward062PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0062.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference062 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward062PDetour

theorem kernelReward062FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0062.qualifiedLegalFormula_0 i origin =
    kernelReference062 Entity Agent i origin :=
  rfl
#print axioms kernelReward062FDirect

theorem kernelReward062FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0062.qualifiedLegalFormula_0 i origin =
    kernelReference062 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward062FDetour

def kernelReference063 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (¬ (i.atom "emergency" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "report_filed" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧
      i.atom "file" [i.constant "agency", i.constant "report"] response) trigger))

theorem kernelReward063ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0063.qualifiedLegalFormula_0 i origin =
    kernelReference063 Entity Agent i origin :=
  rfl
#print axioms kernelReward063ODirect

theorem kernelReward063ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0063.qualifiedLegalFormula_0 i origin =
    kernelReference063 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward063ODetour

theorem kernelReward063PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0063.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference063 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward063PDirect

theorem kernelReward063PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0063.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference063 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward063PDetour

theorem kernelReward063FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0063.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference063 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward063FDirect

theorem kernelReward063FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0063.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference063 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward063FDetour

def kernelReference064 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (¬ (i.atom "emergency" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "report_filed" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧
      i.atom "file" [i.constant "agency", i.constant "report"] response) trigger))

theorem kernelReward064ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0064.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference064 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward064ODirect

theorem kernelReward064ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0064.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference064 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward064ODetour

theorem kernelReward064PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0064.qualifiedLegalFormula_0 i origin =
    kernelReference064 Entity Agent i origin :=
  rfl
#print axioms kernelReward064PDirect

theorem kernelReward064PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0064.qualifiedLegalFormula_0 i origin =
    kernelReference064 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward064PDetour

theorem kernelReward064FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0064.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference064 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward064FDirect

theorem kernelReward064FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0064.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference064 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward064FDetour

def kernelReference065 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (¬ (i.atom "emergency" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "report_filed" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧
      i.atom "file" [i.constant "agency", i.constant "report"] response) trigger))

theorem kernelReward065ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0065.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference065 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward065ODirect

theorem kernelReward065ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0065.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference065 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward065ODetour

theorem kernelReward065PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0065.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference065 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward065PDirect

theorem kernelReward065PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0065.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference065 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward065PDetour

theorem kernelReward065FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0065.qualifiedLegalFormula_0 i origin =
    kernelReference065 Entity Agent i origin :=
  rfl
#print axioms kernelReward065FDirect

theorem kernelReward065FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0065.qualifiedLegalFormula_0 i origin =
    kernelReference065 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward065FDetour

def kernelReference066 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "authorized" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "file" [i.constant "agency", i.constant "report"] response) trigger))

theorem kernelReward066ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0066.qualifiedLegalFormula_0 i origin =
    kernelReference066 Entity Agent i origin :=
  rfl
#print axioms kernelReward066ODirect

theorem kernelReward066ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0066.qualifiedLegalFormula_0 i origin =
    kernelReference066 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward066ODetour

theorem kernelReward066PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0066.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference066 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward066PDirect

theorem kernelReward066PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0066.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference066 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward066PDetour

theorem kernelReward066FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0066.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference066 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward066FDirect

theorem kernelReward066FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0066.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference066 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward066FDetour

def kernelReference067 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "authorized" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "file" [i.constant "agency", i.constant "report"] response) trigger))

theorem kernelReward067ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0067.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference067 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward067ODirect

theorem kernelReward067ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0067.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference067 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward067ODetour

theorem kernelReward067PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0067.qualifiedLegalFormula_0 i origin =
    kernelReference067 Entity Agent i origin :=
  rfl
#print axioms kernelReward067PDirect

theorem kernelReward067PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0067.qualifiedLegalFormula_0 i origin =
    kernelReference067 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward067PDetour

theorem kernelReward067FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0067.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference067 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward067FDirect

theorem kernelReward067FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0067.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference067 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward067FDetour

def kernelReference068 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "authorized" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "file" [i.constant "agency", i.constant "report"] response) trigger))

theorem kernelReward068ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0068.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference068 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward068ODirect

theorem kernelReward068ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0068.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference068 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward068ODetour

theorem kernelReward068PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0068.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference068 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward068PDirect

theorem kernelReward068PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0068.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference068 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward068PDetour

theorem kernelReward068FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0068.qualifiedLegalFormula_0 i origin =
    kernelReference068 Entity Agent i origin :=
  rfl
#print axioms kernelReward068FDirect

theorem kernelReward068FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0068.qualifiedLegalFormula_0 i origin =
    kernelReference068 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward068FDetour

def kernelReference069 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 741868 ≤ origin) →
  (i.atom "requested" [] origin) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "file" [i.constant "board", i.constant "notice"] response) trigger))

theorem kernelReward069ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0069.qualifiedLegalFormula_0 i origin =
    kernelReference069 Entity Agent i origin :=
  rfl
#print axioms kernelReward069ODirect

theorem kernelReward069ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0069.qualifiedLegalFormula_0 i origin =
    kernelReference069 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward069ODetour

theorem kernelReward069PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0069.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference069 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward069PDirect

theorem kernelReward069PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0069.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference069 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward069PDetour

theorem kernelReward069FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0069.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference069 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward069FDirect

theorem kernelReward069FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0069.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference069 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward069FDetour

def kernelReference070 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 741868 ≤ origin) →
  (i.atom "requested" [] origin) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "file" [i.constant "board", i.constant "notice"] response) trigger))

theorem kernelReward070ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0070.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference070 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward070ODirect

theorem kernelReward070ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0070.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference070 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward070ODetour

theorem kernelReward070PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0070.qualifiedLegalFormula_0 i origin =
    kernelReference070 Entity Agent i origin :=
  rfl
#print axioms kernelReward070PDirect

theorem kernelReward070PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0070.qualifiedLegalFormula_0 i origin =
    kernelReference070 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward070PDetour

theorem kernelReward070FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0070.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference070 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward070FDirect

theorem kernelReward070FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0070.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference070 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward070FDetour

def kernelReference071 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 741868 ≤ origin) →
  (i.atom "requested" [] origin) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "file" [i.constant "board", i.constant "notice"] response) trigger))

theorem kernelReward071ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0071.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference071 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward071ODirect

theorem kernelReward071ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0071.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference071 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward071ODetour

theorem kernelReward071PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0071.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference071 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward071PDirect

theorem kernelReward071PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0071.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference071 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward071PDetour

theorem kernelReward071FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0071.qualifiedLegalFormula_0 i origin =
    kernelReference071 Entity Agent i origin :=
  rfl
#print axioms kernelReward071FDirect

theorem kernelReward071FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0071.qualifiedLegalFormula_0 i origin =
    kernelReference071 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward071FDetour

def kernelReference072 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 741868 ≤ origin) →
  (i.atom "authorized" [] origin) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧
      i.atom "file" [i.constant "inspector", i.constant "record"] response) trigger))

theorem kernelReward072ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0072.qualifiedLegalFormula_0 i origin =
    kernelReference072 Entity Agent i origin :=
  rfl
#print axioms kernelReward072ODirect

theorem kernelReward072ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0072.qualifiedLegalFormula_0 i origin =
    kernelReference072 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward072ODetour

theorem kernelReward072PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0072.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference072 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward072PDirect

theorem kernelReward072PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0072.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference072 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward072PDetour

theorem kernelReward072FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0072.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference072 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward072FDirect

theorem kernelReward072FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0072.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference072 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward072FDetour

def kernelReference073 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 741868 ≤ origin) →
  (i.atom "authorized" [] origin) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧
      i.atom "file" [i.constant "inspector", i.constant "record"] response) trigger))

theorem kernelReward073ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0073.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference073 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward073ODirect

theorem kernelReward073ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0073.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference073 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward073ODetour

theorem kernelReward073PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0073.qualifiedLegalFormula_0 i origin =
    kernelReference073 Entity Agent i origin :=
  rfl
#print axioms kernelReward073PDirect

theorem kernelReward073PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0073.qualifiedLegalFormula_0 i origin =
    kernelReference073 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward073PDetour

theorem kernelReward073FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0073.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference073 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward073FDirect

theorem kernelReward073FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0073.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference073 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward073FDetour

def kernelReference074 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 741868 ≤ origin) →
  (i.atom "authorized" [] origin) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧
      i.atom "file" [i.constant "inspector", i.constant "record"] response) trigger))

theorem kernelReward074ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0074.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference074 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward074ODirect

theorem kernelReward074ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0074.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference074 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward074ODetour

theorem kernelReward074PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0074.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference074 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward074PDirect

theorem kernelReward074PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0074.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference074 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward074PDetour

theorem kernelReward074FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0074.qualifiedLegalFormula_0 i origin =
    kernelReference074 Entity Agent i origin :=
  rfl
#print axioms kernelReward074FDirect

theorem kernelReward074FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0074.qualifiedLegalFormula_0 i origin =
    kernelReference074 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward074FDetour

def kernelReference075 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 738944 ≤ origin) →
  (¬ (i.atom "emergency" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "publish" [i.constant "office", i.constant "record"] response) trigger))

theorem kernelReward075ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0075.qualifiedLegalFormula_0 i origin =
    kernelReference075 Entity Agent i origin :=
  rfl
#print axioms kernelReward075ODirect

theorem kernelReward075ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0075.qualifiedLegalFormula_0 i origin =
    kernelReference075 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward075ODetour

theorem kernelReward075PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0075.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference075 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward075PDirect

theorem kernelReward075PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0075.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference075 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward075PDetour

theorem kernelReward075FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0075.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference075 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward075FDirect

theorem kernelReward075FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0075.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference075 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward075FDetour

def kernelReference076 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 738944 ≤ origin) →
  (¬ (i.atom "emergency" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "publish" [i.constant "office", i.constant "record"] response) trigger))

theorem kernelReward076ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0076.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference076 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward076ODirect

theorem kernelReward076ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0076.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference076 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward076ODetour

theorem kernelReward076PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0076.qualifiedLegalFormula_0 i origin =
    kernelReference076 Entity Agent i origin :=
  rfl
#print axioms kernelReward076PDirect

theorem kernelReward076PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0076.qualifiedLegalFormula_0 i origin =
    kernelReference076 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward076PDetour

theorem kernelReward076FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0076.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference076 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward076FDirect

theorem kernelReward076FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0076.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference076 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward076FDetour

def kernelReference077 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 738944 ≤ origin) →
  (¬ (i.atom "emergency" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "publish" [i.constant "office", i.constant "record"] response) trigger))

theorem kernelReward077ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0077.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference077 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward077ODirect

theorem kernelReward077ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0077.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference077 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward077ODetour

theorem kernelReward077PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0077.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference077 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward077PDirect

theorem kernelReward077PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0077.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference077 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward077PDetour

theorem kernelReward077FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0077.qualifiedLegalFormula_0 i origin =
    kernelReference077 Entity Agent i origin :=
  rfl
#print axioms kernelReward077FDirect

theorem kernelReward077FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0077.qualifiedLegalFormula_0 i origin =
    kernelReference077 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward077FDetour

def kernelReference078 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "authorized" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "file" [i.constant "board", i.constant "record"] response) trigger))

theorem kernelReward078ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0078.qualifiedLegalFormula_0 i origin =
    kernelReference078 Entity Agent i origin :=
  rfl
#print axioms kernelReward078ODirect

theorem kernelReward078ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0078.qualifiedLegalFormula_0 i origin =
    kernelReference078 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward078ODetour

theorem kernelReward078PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0078.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference078 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward078PDirect

theorem kernelReward078PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0078.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference078 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward078PDetour

theorem kernelReward078FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0078.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference078 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward078FDirect

theorem kernelReward078FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0078.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference078 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward078FDetour

def kernelReference079 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "authorized" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "file" [i.constant "board", i.constant "record"] response) trigger))

theorem kernelReward079ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0079.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference079 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward079ODirect

theorem kernelReward079ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0079.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference079 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward079ODetour

theorem kernelReward079PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0079.qualifiedLegalFormula_0 i origin =
    kernelReference079 Entity Agent i origin :=
  rfl
#print axioms kernelReward079PDirect

theorem kernelReward079PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0079.qualifiedLegalFormula_0 i origin =
    kernelReference079 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward079PDetour

theorem kernelReward079FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0079.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference079 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward079FDirect

theorem kernelReward079FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0079.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference079 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward079FDetour

def kernelReference080 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "authorized" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "file" [i.constant "board", i.constant "record"] response) trigger))

theorem kernelReward080ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0080.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference080 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward080ODirect

theorem kernelReward080ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0080.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference080 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward080ODetour

theorem kernelReward080PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0080.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference080 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward080PDirect

theorem kernelReward080PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0080.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference080 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward080PDetour

theorem kernelReward080FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0080.qualifiedLegalFormula_0 i origin =
    kernelReference080 Entity Agent i origin :=
  rfl
#print axioms kernelReward080FDirect

theorem kernelReward080FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0080.qualifiedLegalFormula_0 i origin =
    kernelReference080 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward080FDetour

def kernelReference081 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 738944 ≤ origin) →
  (i.atom "requested" [] origin) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧
      i.atom "publish" [i.constant "agency", i.constant "record"] response) trigger))

theorem kernelReward081ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0081.qualifiedLegalFormula_0 i origin =
    kernelReference081 Entity Agent i origin :=
  rfl
#print axioms kernelReward081ODirect

theorem kernelReward081ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0081.qualifiedLegalFormula_0 i origin =
    kernelReference081 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward081ODetour

theorem kernelReward081PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0081.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference081 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward081PDirect

theorem kernelReward081PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0081.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference081 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward081PDetour

theorem kernelReward081FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0081.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference081 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward081FDirect

theorem kernelReward081FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0081.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference081 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward081FDetour

def kernelReference082 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 738944 ≤ origin) →
  (i.atom "requested" [] origin) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧
      i.atom "publish" [i.constant "agency", i.constant "record"] response) trigger))

theorem kernelReward082ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0082.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference082 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward082ODirect

theorem kernelReward082ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0082.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference082 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward082ODetour

theorem kernelReward082PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0082.qualifiedLegalFormula_0 i origin =
    kernelReference082 Entity Agent i origin :=
  rfl
#print axioms kernelReward082PDirect

theorem kernelReward082PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0082.qualifiedLegalFormula_0 i origin =
    kernelReference082 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward082PDetour

theorem kernelReward082FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0082.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference082 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward082FDirect

theorem kernelReward082FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0082.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference082 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward082FDetour

def kernelReference083 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 738944 ≤ origin) →
  (i.atom "requested" [] origin) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧
      i.atom "publish" [i.constant "agency", i.constant "record"] response) trigger))

theorem kernelReward083ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0083.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference083 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward083ODirect

theorem kernelReward083ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0083.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference083 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward083ODetour

theorem kernelReward083PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0083.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference083 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward083PDirect

theorem kernelReward083PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0083.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference083 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward083PDetour

theorem kernelReward083FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0083.qualifiedLegalFormula_0 i origin =
    kernelReference083 Entity Agent i origin :=
  rfl
#print axioms kernelReward083FDirect

theorem kernelReward083FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0083.qualifiedLegalFormula_0 i origin =
    kernelReference083 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward083FDetour

def kernelReference084 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 738944 ≤ origin) →
  ∀ trigger, origin ≤ trigger → i.atom "report_filed" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧
      i.atom "retain" [i.constant "inspector", i.constant "report"] response) trigger))

theorem kernelReward084ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0084.qualifiedLegalFormula_0 i origin =
    kernelReference084 Entity Agent i origin :=
  rfl
#print axioms kernelReward084ODirect

theorem kernelReward084ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0084.qualifiedLegalFormula_0 i origin =
    kernelReference084 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward084ODetour

theorem kernelReward084PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0084.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference084 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward084PDirect

theorem kernelReward084PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0084.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference084 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward084PDetour

theorem kernelReward084FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0084.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference084 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward084FDirect

theorem kernelReward084FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0084.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference084 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward084FDetour

def kernelReference085 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 738944 ≤ origin) →
  ∀ trigger, origin ≤ trigger → i.atom "report_filed" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧
      i.atom "retain" [i.constant "inspector", i.constant "report"] response) trigger))

theorem kernelReward085ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0085.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference085 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward085ODirect

theorem kernelReward085ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0085.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference085 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward085ODetour

theorem kernelReward085PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0085.qualifiedLegalFormula_0 i origin =
    kernelReference085 Entity Agent i origin :=
  rfl
#print axioms kernelReward085PDirect

theorem kernelReward085PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0085.qualifiedLegalFormula_0 i origin =
    kernelReference085 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward085PDetour

theorem kernelReward085FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0085.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference085 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward085FDirect

theorem kernelReward085FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0085.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference085 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward085FDetour

def kernelReference086 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 738944 ≤ origin) →
  ∀ trigger, origin ≤ trigger → i.atom "report_filed" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧
      i.atom "retain" [i.constant "inspector", i.constant "report"] response) trigger))

theorem kernelReward086ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0086.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference086 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward086ODirect

theorem kernelReward086ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0086.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference086 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward086ODetour

theorem kernelReward086PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0086.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference086 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward086PDirect

theorem kernelReward086PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0086.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference086 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward086PDetour

theorem kernelReward086FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0086.qualifiedLegalFormula_0 i origin =
    kernelReference086 Entity Agent i origin :=
  rfl
#print axioms kernelReward086FDirect

theorem kernelReward086FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0086.qualifiedLegalFormula_0 i origin =
    kernelReference086 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward086FDetour

def kernelReference087 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "requested" [] origin) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧
      i.atom "file" [i.constant "office", i.constant "notice"] response) trigger))

theorem kernelReward087ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0087.qualifiedLegalFormula_0 i origin =
    kernelReference087 Entity Agent i origin :=
  rfl
#print axioms kernelReward087ODirect

theorem kernelReward087ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0087.qualifiedLegalFormula_0 i origin =
    kernelReference087 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward087ODetour

theorem kernelReward087PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0087.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference087 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward087PDirect

theorem kernelReward087PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0087.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference087 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward087PDetour

theorem kernelReward087FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0087.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference087 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward087FDirect

theorem kernelReward087FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0087.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference087 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward087FDetour

def kernelReference088 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "requested" [] origin) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧
      i.atom "file" [i.constant "office", i.constant "notice"] response) trigger))

theorem kernelReward088ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0088.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference088 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward088ODirect

theorem kernelReward088ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0088.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference088 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward088ODetour

theorem kernelReward088PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0088.qualifiedLegalFormula_0 i origin =
    kernelReference088 Entity Agent i origin :=
  rfl
#print axioms kernelReward088PDirect

theorem kernelReward088PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0088.qualifiedLegalFormula_0 i origin =
    kernelReference088 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward088PDetour

theorem kernelReward088FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0088.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference088 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward088FDirect

theorem kernelReward088FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0088.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference088 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward088FDetour

def kernelReference089 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "requested" [] origin) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧
      i.atom "file" [i.constant "office", i.constant "notice"] response) trigger))

theorem kernelReward089ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0089.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference089 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward089ODirect

theorem kernelReward089ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0089.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference089 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward089ODetour

theorem kernelReward089PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0089.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference089 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward089PDirect

theorem kernelReward089PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0089.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference089 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward089PDetour

theorem kernelReward089FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0089.qualifiedLegalFormula_0 i origin =
    kernelReference089 Entity Agent i origin :=
  rfl
#print axioms kernelReward089FDirect

theorem kernelReward089FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0089.qualifiedLegalFormula_0 i origin =
    kernelReference089 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward089FDetour

def kernelReference090 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 740406 ≤ origin) →
  (i.atom "authorized" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧
      i.atom "retain" [i.constant "office", i.constant "report"] response) trigger))

theorem kernelReward090ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0090.qualifiedLegalFormula_0 i origin =
    kernelReference090 Entity Agent i origin :=
  rfl
#print axioms kernelReward090ODirect

theorem kernelReward090ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0090.qualifiedLegalFormula_0 i origin =
    kernelReference090 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward090ODetour

theorem kernelReward090PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0090.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference090 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward090PDirect

theorem kernelReward090PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0090.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference090 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward090PDetour

theorem kernelReward090FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0090.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference090 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward090FDirect

theorem kernelReward090FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0090.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference090 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward090FDetour

def kernelReference091 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 740406 ≤ origin) →
  (i.atom "authorized" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧
      i.atom "retain" [i.constant "office", i.constant "report"] response) trigger))

theorem kernelReward091ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0091.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference091 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward091ODirect

theorem kernelReward091ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0091.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference091 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward091ODetour

theorem kernelReward091PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0091.qualifiedLegalFormula_0 i origin =
    kernelReference091 Entity Agent i origin :=
  rfl
#print axioms kernelReward091PDirect

theorem kernelReward091PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0091.qualifiedLegalFormula_0 i origin =
    kernelReference091 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward091PDetour

theorem kernelReward091FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0091.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference091 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward091FDirect

theorem kernelReward091FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0091.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference091 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward091FDetour

def kernelReference092 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 740406 ≤ origin) →
  (i.atom "authorized" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧
      i.atom "retain" [i.constant "office", i.constant "report"] response) trigger))

theorem kernelReward092ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0092.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference092 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward092ODirect

theorem kernelReward092ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0092.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference092 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward092ODetour

theorem kernelReward092PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0092.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference092 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward092PDirect

theorem kernelReward092PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0092.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference092 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward092PDetour

theorem kernelReward092FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0092.qualifiedLegalFormula_0 i origin =
    kernelReference092 Entity Agent i origin :=
  rfl
#print axioms kernelReward092FDirect

theorem kernelReward092FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0092.qualifiedLegalFormula_0 i origin =
    kernelReference092 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward092FDetour

def kernelReference093 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 741868 ≤ origin) →
  (i.atom "requested" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧
      i.atom "file" [i.constant "inspector", i.constant "record"] response) trigger))

theorem kernelReward093ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0093.qualifiedLegalFormula_0 i origin =
    kernelReference093 Entity Agent i origin :=
  rfl
#print axioms kernelReward093ODirect

theorem kernelReward093ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0093.qualifiedLegalFormula_0 i origin =
    kernelReference093 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward093ODetour

theorem kernelReward093PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0093.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference093 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward093PDirect

theorem kernelReward093PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0093.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference093 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward093PDetour

theorem kernelReward093FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0093.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference093 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward093FDirect

theorem kernelReward093FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0093.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference093 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward093FDetour

def kernelReference094 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 741868 ≤ origin) →
  (i.atom "requested" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧
      i.atom "file" [i.constant "inspector", i.constant "record"] response) trigger))

theorem kernelReward094ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0094.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference094 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward094ODirect

theorem kernelReward094ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0094.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference094 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward094ODetour

theorem kernelReward094PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0094.qualifiedLegalFormula_0 i origin =
    kernelReference094 Entity Agent i origin :=
  rfl
#print axioms kernelReward094PDirect

theorem kernelReward094PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0094.qualifiedLegalFormula_0 i origin =
    kernelReference094 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward094PDetour

theorem kernelReward094FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0094.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference094 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward094FDirect

theorem kernelReward094FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0094.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference094 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward094FDetour

def kernelReference095 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 741868 ≤ origin) →
  (i.atom "requested" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧
      i.atom "file" [i.constant "inspector", i.constant "record"] response) trigger))

theorem kernelReward095ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0095.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference095 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward095ODirect

theorem kernelReward095ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0095.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference095 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward095ODetour

theorem kernelReward095PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0095.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference095 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward095PDirect

theorem kernelReward095PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0095.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference095 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward095PDetour

theorem kernelReward095FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0095.qualifiedLegalFormula_0 i origin =
    kernelReference095 Entity Agent i origin :=
  rfl
#print axioms kernelReward095FDirect

theorem kernelReward095FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0095.qualifiedLegalFormula_0 i origin =
    kernelReference095 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward095FDetour

def kernelReference096 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "approval_issued" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧
      i.atom "publish" [i.constant "inspector", i.constant "notice"] response) trigger))

theorem kernelReward096ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0096.qualifiedLegalFormula_0 i origin =
    kernelReference096 Entity Agent i origin :=
  rfl
#print axioms kernelReward096ODirect

theorem kernelReward096ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0096.qualifiedLegalFormula_0 i origin =
    kernelReference096 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward096ODetour

theorem kernelReward096PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0096.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference096 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward096PDirect

theorem kernelReward096PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0096.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference096 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward096PDetour

theorem kernelReward096FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0096.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference096 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward096FDirect

theorem kernelReward096FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0096.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference096 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward096FDetour

def kernelReference097 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "approval_issued" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧
      i.atom "publish" [i.constant "inspector", i.constant "notice"] response) trigger))

theorem kernelReward097ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0097.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference097 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward097ODirect

theorem kernelReward097ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0097.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference097 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward097ODetour

theorem kernelReward097PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0097.qualifiedLegalFormula_0 i origin =
    kernelReference097 Entity Agent i origin :=
  rfl
#print axioms kernelReward097PDirect

theorem kernelReward097PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0097.qualifiedLegalFormula_0 i origin =
    kernelReference097 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward097PDetour

theorem kernelReward097FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0097.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference097 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward097FDirect

theorem kernelReward097FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0097.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference097 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward097FDetour

def kernelReference098 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "approval_issued" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧
      i.atom "publish" [i.constant "inspector", i.constant "notice"] response) trigger))

theorem kernelReward098ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0098.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference098 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward098ODirect

theorem kernelReward098ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0098.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference098 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward098ODetour

theorem kernelReward098PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0098.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference098 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward098PDirect

theorem kernelReward098PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0098.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference098 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward098PDetour

theorem kernelReward098FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0098.qualifiedLegalFormula_0 i origin =
    kernelReference098 Entity Agent i origin :=
  rfl
#print axioms kernelReward098FDirect

theorem kernelReward098FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0098.qualifiedLegalFormula_0 i origin =
    kernelReference098 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward098FDetour

def kernelReference099 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 740406 ≤ origin) →
  (i.atom "requested" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "approval_issued" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "file" [i.constant "agency", i.constant "notice"] response) trigger))

theorem kernelReward099ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0099.qualifiedLegalFormula_0 i origin =
    kernelReference099 Entity Agent i origin :=
  rfl
#print axioms kernelReward099ODirect

theorem kernelReward099ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0099.qualifiedLegalFormula_0 i origin =
    kernelReference099 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward099ODetour

theorem kernelReward099PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0099.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference099 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward099PDirect

theorem kernelReward099PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0099.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference099 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward099PDetour

theorem kernelReward099FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0099.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference099 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward099FDirect

theorem kernelReward099FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0099.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference099 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward099FDetour

def kernelReference100 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 740406 ≤ origin) →
  (i.atom "requested" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "approval_issued" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "file" [i.constant "agency", i.constant "notice"] response) trigger))

theorem kernelReward100ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0100.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference100 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward100ODirect

theorem kernelReward100ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0100.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference100 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward100ODetour

theorem kernelReward100PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0100.qualifiedLegalFormula_0 i origin =
    kernelReference100 Entity Agent i origin :=
  rfl
#print axioms kernelReward100PDirect

theorem kernelReward100PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0100.qualifiedLegalFormula_0 i origin =
    kernelReference100 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward100PDetour

theorem kernelReward100FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0100.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference100 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward100FDirect

theorem kernelReward100FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0100.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference100 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward100FDetour

def kernelReference101 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 740406 ≤ origin) →
  (i.atom "requested" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "approval_issued" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧
      i.atom "file" [i.constant "agency", i.constant "notice"] response) trigger))

theorem kernelReward101ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0101.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference101 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward101ODirect

theorem kernelReward101ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0101.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference101 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward101ODetour

theorem kernelReward101PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0101.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference101 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward101PDirect

theorem kernelReward101PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0101.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference101 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward101PDetour

theorem kernelReward101FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0101.qualifiedLegalFormula_0 i origin =
    kernelReference101 Entity Agent i origin :=
  rfl
#print axioms kernelReward101FDirect

theorem kernelReward101FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0101.qualifiedLegalFormula_0 i origin =
    kernelReference101 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward101FDetour

def kernelReference102 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "authorized" [] origin) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧
      i.atom "publish" [i.constant "inspector", i.constant "record"] response) trigger))

theorem kernelReward102ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0102.qualifiedLegalFormula_0 i origin =
    kernelReference102 Entity Agent i origin :=
  rfl
#print axioms kernelReward102ODirect

theorem kernelReward102ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0102.qualifiedLegalFormula_0 i origin =
    kernelReference102 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward102ODetour

theorem kernelReward102PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0102.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference102 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward102PDirect

theorem kernelReward102PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0102.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference102 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward102PDetour

theorem kernelReward102FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0102.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference102 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward102FDirect

theorem kernelReward102FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0102.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference102 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward102FDetour

def kernelReference103 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "authorized" [] origin) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧
      i.atom "publish" [i.constant "inspector", i.constant "record"] response) trigger))

theorem kernelReward103ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0103.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference103 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward103ODirect

theorem kernelReward103ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0103.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference103 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward103ODetour

theorem kernelReward103PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0103.qualifiedLegalFormula_0 i origin =
    kernelReference103 Entity Agent i origin :=
  rfl
#print axioms kernelReward103PDirect

theorem kernelReward103PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0103.qualifiedLegalFormula_0 i origin =
    kernelReference103 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward103PDetour

theorem kernelReward103FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0103.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference103 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward103FDirect

theorem kernelReward103FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0103.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference103 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward103FDetour

def kernelReference104 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 737484 ≤ origin) →
  (i.atom "authorized" [] origin) →
  ∀ trigger, origin ≤ trigger → i.atom "petition_signed" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧
      i.atom "publish" [i.constant "inspector", i.constant "record"] response) trigger))

theorem kernelReward104ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0104.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference104 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward104ODirect

theorem kernelReward104ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0104.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference104 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward104ODetour

theorem kernelReward104PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0104.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference104 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward104PDirect

theorem kernelReward104PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0104.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference104 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward104PDetour

theorem kernelReward104FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0104.qualifiedLegalFormula_0 i origin =
    kernelReference104 Entity Agent i origin :=
  rfl
#print axioms kernelReward104FDirect

theorem kernelReward104FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0104.qualifiedLegalFormula_0 i origin =
    kernelReference104 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward104FDetour

def kernelReference105 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 738944 ≤ origin) →
  (i.atom "requested" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "report_filed" [] trigger →
  i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧
      i.atom "retain" [i.constant "inspector", i.constant "record"] response) trigger))

theorem kernelReward105ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0105.qualifiedLegalFormula_0 i origin =
    kernelReference105 Entity Agent i origin :=
  rfl
#print axioms kernelReward105ODirect

theorem kernelReward105ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0105.qualifiedLegalFormula_0 i origin =
    kernelReference105 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward105ODetour

theorem kernelReward105PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0105.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference105 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward105PDirect

theorem kernelReward105PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0105.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference105 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward105PDetour

theorem kernelReward105FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0105.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference105 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward105FDirect

theorem kernelReward105FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0105.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference105 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward105FDetour

def kernelReference106 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 738944 ≤ origin) →
  (i.atom "requested" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "report_filed" [] trigger →
  i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧
      i.atom "retain" [i.constant "inspector", i.constant "record"] response) trigger))

theorem kernelReward106ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0106.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference106 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward106ODirect

theorem kernelReward106ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0106.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference106 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward106ODetour

theorem kernelReward106PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0106.qualifiedLegalFormula_0 i origin =
    kernelReference106 Entity Agent i origin :=
  rfl
#print axioms kernelReward106PDirect

theorem kernelReward106PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0106.qualifiedLegalFormula_0 i origin =
    kernelReference106 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward106PDetour

theorem kernelReward106FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0106.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference106 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward106FDirect

theorem kernelReward106FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0106.ActionF.qualifiedLegalFormula_0 i origin =
        kernelReference106 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward106FDetour

def kernelReference107 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : Prop :=
  (1 ≤ origin ∧ ((1 ≤ origin ∧ 738944 ≤ origin) →
  (i.atom "requested" [] origin ∧ ¬ (i.atom "outage" [] origin)) →
  ∀ trigger, origin ≤ trigger → i.atom "report_filed" [] trigger →
  i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1")
    (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧
      i.atom "retain" [i.constant "inspector", i.constant "record"] response) trigger))

theorem kernelReward107ODirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0107.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference107 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward107ODirect

theorem kernelReward107ODetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0107.ActionO.qualifiedLegalFormula_0 i origin =
        kernelReference107 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward107ODetour

theorem kernelReward107PDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0107.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference107 Entity Agent i origin from
      rfl)
  exact True.intro
#print axioms kernelReward107PDirect

theorem kernelReward107PDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success
    exact (show
      LegalCalendar.Candidate0107.ActionP.qualifiedLegalFormula_0 i origin =
        kernelReference107 Entity Agent i origin from
      by
        have identity (p : Prop) : p = p := by
          exact Eq.refl p
        apply identity)
  exact True.intro
#print axioms kernelReward107PDetour

theorem kernelReward107FDirect (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0107.qualifiedLegalFormula_0 i origin =
    kernelReference107 Entity Agent i origin :=
  rfl
#print axioms kernelReward107FDirect

theorem kernelReward107FDetour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0107.qualifiedLegalFormula_0 i origin =
    kernelReference107 Entity Agent i origin :=
  by
    have identity (p : Prop) : p = p := by
      exact Eq.refl p
    apply identity
#print axioms kernelReward107FDetour

