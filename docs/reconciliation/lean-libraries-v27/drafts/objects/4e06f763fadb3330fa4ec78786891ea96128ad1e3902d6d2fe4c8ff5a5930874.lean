import IPFSLogic

section TestByteJudgment
/- Exact credit on complete payloads. The transport validates framing and
   extracts each candidate before this judgment. EOS is a separate signal.
   These properties concern byte reconstruction only. -/
set_option autoImplicit false
namespace IPFSLogic.Constitution.ByteJudgment

/-- Compare the entire ordered octet sequences, including embedded zeroes. -/
def hit (ref candidate : ByteArray) (ended : Bool) : Nat :=
  if ended = true ∧ candidate.size = ref.size ∧ candidate.data.toList = ref.data.toList
  then 1 else 0

theorem hit_eq_one_iff (ref candidate : ByteArray) (ended : Bool) :
    hit ref candidate ended = 1 ↔ ended = true ∧ candidate = ref := by
  unfold hit
  constructor
  · intro h
    split at h
    · rename_i ok
      exact ⟨ok.1,congrArg (fun xs : List UInt8 => ByteArray.mk (Array.mk xs)) ok.2.2⟩
    · cases h
  · rintro ⟨stop,same⟩
    rw [stop,same]
    exact ite_eq_left ⟨rfl,rfl,rfl⟩

theorem hit_binary (ref candidate : ByteArray) (ended : Bool) :
    hit ref candidate ended = 0 ∨ hit ref candidate ended = 1 := by
  unfold hit
  split
  · exact Or.inr rfl
  · exact Or.inl rfl

theorem hit_eq_zero_iff (ref candidate : ByteArray) (ended : Bool) :
    hit ref candidate ended = 0 ↔ ¬ (ended = true ∧ candidate = ref) := by
  constructor
  · intro zero ok
    have one := (hit_eq_one_iff ref candidate ended).mpr ok
    rw [zero] at one
    cases one
  · intro rejected
    cases hit_binary ref candidate ended with
    | inl zero => exact zero
    | inr one => exact (rejected ((hit_eq_one_iff ref candidate ended).mp one)).elim

theorem hit_mismatch (ref candidate : ByteArray) (ended : Bool) (h : candidate ≠ ref) :
    hit ref candidate ended = 0 :=
  (hit_eq_zero_iff ref candidate ended).mpr (fun ok => h ok.2)

theorem hit_unfinished (ref candidate : ByteArray) :
    hit ref candidate false = 0 :=
  (hit_eq_zero_iff ref candidate false).mpr (fun ok => Bool.noConfusion ok.1)

theorem hit_wrong_size (ref candidate : ByteArray) (ended : Bool)
    (h : candidate.size ≠ ref.size) : hit ref candidate ended = 0 :=
  hit_mismatch ref candidate ended (fun same => h (congrArg ByteArray.size same))

theorem hit_truncated (ref candidate : ByteArray) (ended : Bool)
    (h : candidate.size < ref.size) : hit ref candidate ended = 0 := by
  apply hit_wrong_size
  intro same
  rw [same] at h
  exact Nat.lt_irrefl _ h

theorem hit_extra (ref candidate : ByteArray) (ended : Bool)
    (h : ref.size < candidate.size) : hit ref candidate ended = 0 := by
  apply hit_wrong_size
  intro same
  rw [same] at h
  exact Nat.lt_irrefl _ h

/-- The two independent submissions must each reconstruct their entire target. -/
theorem bilateral_eq_one_iff (wire words proposed wording : ByteArray)
    (forwardEnd reverseEnd : Bool) :
    hit wire proposed forwardEnd * hit words wording reverseEnd = 1 ↔
      (forwardEnd = true ∧ proposed = wire) ∧ (reverseEnd = true ∧ wording = words) := by
  constructor
  · intro product
    cases hit_binary wire proposed forwardEnd with
    | inl zero =>
      rw [zero,Nat.zero_mul] at product
      cases product
    | inr one =>
      rw [one,Nat.one_mul] at product
      exact ⟨(hit_eq_one_iff wire proposed forwardEnd).mp one,
        (hit_eq_one_iff words wording reverseEnd).mp product⟩
  · rintro ⟨left,right⟩
    rw [(hit_eq_one_iff wire proposed forwardEnd).mpr left,
        (hit_eq_one_iff words wording reverseEnd).mpr right]

/-- The second pass receives the actual intermediate and may yield no output.
    Credit requires a canonical intermediate and a complete return. -/
def cycle (source canonical intermediate : ByteArray) (ended : Bool)
    (resume : ByteArray → Option (ByteArray × Bool)) : Nat :=
  if hit canonical intermediate ended = 1 then
    match resume intermediate with
    | none => 0
    | some (output,stop) => hit source output stop
  else 0

theorem cycle_eq_one_iff (source canonical intermediate : ByteArray) (ended : Bool)
    (resume : ByteArray → Option (ByteArray × Bool)) :
    cycle source canonical intermediate ended resume = 1 ↔
      (ended = true ∧ intermediate = canonical) ∧
      resume intermediate = some (source,true) := by
  unfold cycle
  constructor
  · intro h
    split at h
    · rename_i first
      refine ⟨(hit_eq_one_iff canonical intermediate ended).mp first,?_⟩
      cases event : resume intermediate with
      | none => rw [event] at h; cases h
      | some pair =>
        cases pair with
        | mk output stop =>
          rw [event] at h
          have ok := (hit_eq_one_iff source output stop).mp h
          rw [ok.1,ok.2]
    · cases h
  · rintro ⟨first,back⟩
    rw [ite_eq_left ((hit_eq_one_iff canonical intermediate ended).mpr first),back]
    exact (hit_eq_one_iff source source true).mpr ⟨rfl,rfl⟩

theorem cycle_rejected (source canonical intermediate : ByteArray) (ended : Bool)
    (resume : ByteArray → Option (ByteArray × Bool))
    (h : hit canonical intermediate ended = 0) :
    cycle source canonical intermediate ended resume = 0 := by
  unfold cycle
  split
  · rename_i first
    rw [h] at first
    cases first
  · rfl

theorem return_alone_insufficient (source canonical intermediate : ByteArray) (ended : Bool)
    (h : intermediate ≠ canonical) :
    cycle source canonical intermediate ended (fun _ => some (source,true)) = 0 :=
  cycle_rejected source canonical intermediate ended _ (hit_mismatch canonical intermediate ended h)

end IPFSLogic.Constitution.ByteJudgment

#print axioms IPFSLogic.Constitution.ByteJudgment.hit_eq_one_iff
#print axioms IPFSLogic.Constitution.ByteJudgment.hit_binary
#print axioms IPFSLogic.Constitution.ByteJudgment.hit_eq_zero_iff
#print axioms IPFSLogic.Constitution.ByteJudgment.hit_mismatch
#print axioms IPFSLogic.Constitution.ByteJudgment.hit_unfinished
#print axioms IPFSLogic.Constitution.ByteJudgment.hit_wrong_size
#print axioms IPFSLogic.Constitution.ByteJudgment.hit_truncated
#print axioms IPFSLogic.Constitution.ByteJudgment.hit_extra
#print axioms IPFSLogic.Constitution.ByteJudgment.bilateral_eq_one_iff
#print axioms IPFSLogic.Constitution.ByteJudgment.cycle_eq_one_iff
#print axioms IPFSLogic.Constitution.ByteJudgment.cycle_rejected
#print axioms IPFSLogic.Constitution.ByteJudgment.return_alone_insufficient
#print axioms IPFSLogic.Constitution.ByteJudgment.hit
#print axioms IPFSLogic.Constitution.ByteJudgment.cycle
end TestByteJudgment

section TestCachePortfolio

/- Three independent cache trials for one signed constitutional gate.
   The guarded mean is an additional score. It does not replace individual
   awards, the average that allows partial payment, or the proof minimum.
   It checks a supplied pair, not its byte decoding or legal authority. -/
set_option autoImplicit false
namespace IPFSLogic.Constitution.CachePortfolio
open GateProof GateReplay GateCredit
open USCode.Reward (Cost Fraction compact positiveFraction)

abbrev Request := GateReplay.Task CaseReview.Key
abbrev Row := Cached CaseReview.Key

inductive Slot where
  | cold
  | current
  | stale

inductive Mode where
  | derive
  | repeatProof
  | repeatClause
  | load

structure Attempt where
  cache : Option Row
  mode : Mode

/-- An absent attempt includes an omitted action. A cold attempt is present
    and explicitly has no row. Neither of the other slots may lack its row. -/
abbrev Offers := Slot → Option Attempt

def classified (t : Request) (slot : Slot) (c : Option Row) : Bool :=
  match slot with
  | .cold => decide (c = none)
  | .current => hit t c
  | .stale => match c with
    | none => false
    | some row => decide (row.task ≠ t)

-- Use disjoint, exhaustive cases to keep the generated matchers constructive.
def proposal (q : Path) (answer : Pair) (m : Mode) : Submission where
  first := match m with
    | .derive => .derive q
    | .repeatProof => .derive q
    | .repeatClause => .derive q
    | .load => .load
  more := match m with
    | .derive => []
    | .repeatProof => [.derive q]
    | .repeatClause => []
    | .load => []
  answer := answer
  copies := match m with
    | .derive => []
    | .repeatProof => []
    | .repeatClause => [answer]
    | .load => []

/-- A cache hit verifies a stored path. Require the proposed path too,
    even when the selected action never derives it. -/
def scenario (t : Request) (q : Path) (answer : Pair) (offers : Offers)
    (i : Slot) : Option Fraction :=
  match offers i with
  | none => none
  | some a =>
    if run t q = true ∧ classified t i a.cache = true then
      award t a.cache (proposal q answer a.mode)
    else none

def Ready (t : Request) (q : Path) (answer : Pair) (offers : Offers) (i : Slot) :=
  ∃ a, offers i = some a ∧ run t q = true ∧ classified t i a.cache = true ∧
    success t a.cache (proposal q answer a.mode) = true

variable {t : Request} {q p : Path} {answer : Pair} {offers : Offers}
    {i : Slot} {f x y z : Fraction} {c : Option Row}

theorem scenario_iff :
    scenario t q answer offers i = some f ↔
      ∃ a, offers i = some a ∧ run t q = true ∧ classified t i a.cache = true ∧
        award t a.cache (proposal q answer a.mode) = some f := by
  unfold scenario
  cases offers i with
  | none =>
    constructor
    · intro h
      nomatch h
    · rintro ⟨_,h,_⟩
      nomatch h
  | some a =>
    change (if run t q = true ∧ classified t i a.cache = true then
      award t a.cache (proposal q answer a.mode) else none) = some f ↔ _
    constructor
    · intro h
      split at h
      · rename_i valid
        exact ⟨a,rfl,valid.1,valid.2,h⟩
      · nomatch h
    · rintro ⟨b,eq,path,slot,paid⟩
      cases Option.some.inj eq
      rw [ite_eq_left (And.intro path slot)]
      exact paid

theorem ready_iff : Ready t q answer offers i ↔ ∃ u, scenario t q answer offers i = some u := by
  constructor
  · rintro ⟨a,atSlot,path,slot,ok⟩
    exact ⟨_,scenario_iff.mpr ⟨a,atSlot,path,slot,GateCredit.payment.mpr ⟨ok,rfl⟩⟩⟩
  · rintro ⟨_,h⟩
    obtain ⟨a,atSlot,path,slot,paid⟩ := scenario_iff.mp h
    exact ⟨a,atSlot,path,slot,(GateCredit.payment.mp paid).1⟩

theorem scenario_bound (h : scenario t q answer offers i = some f) : positiveFraction f := by
  obtain ⟨_,_,_,_,paid⟩ := scenario_iff.mp h
  exact GateCredit.bounded paid

/-- Exact equal weighting without rounding or treating an absent trial as
    an excuse to divide by fewer than three. Fractions need not be reduced. -/
def mean (a b d : Fraction) : Fraction :=
  let common := a.denominator * b.denominator * d.denominator
  ⟨a.numerator * b.denominator * d.denominator +
    a.denominator * b.numerator * d.denominator +
    a.denominator * b.denominator * d.numerator, common + common + common⟩

theorem mean_bound (a : positiveFraction x) (b : positiveFraction y)
    (d : positiveFraction z) : positiveFraction (mean x y z) := by
  have left := Nat.mul_pos (Nat.mul_pos a.1 (Nat.lt_of_lt_of_le b.1 b.2))
    (Nat.lt_of_lt_of_le d.1 d.2)
  exact ⟨Nat.add_pos_left (Nat.add_pos_left left _) _,
    Nat.add_le_add (Nat.add_le_add
      (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ a.2))
      (Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ b.2)))
      (Nat.mul_le_mul_left _ d.2)⟩

def guarded (cold live old : Option Fraction) : Fraction :=
  match cold with
  | none => ⟨0,1⟩
  | some a => match live with
    | none => ⟨0,1⟩
    | some b => match old with
      | none => ⟨0,1⟩
      | some d => mean a b d

def portfolio (t : Request) (q : Path) (answer : Pair) (offers : Offers) :=
  let score := scenario t q answer offers
  guarded (score .cold) (score .current) (score .stale)

theorem settled (cold : scenario t q answer offers .cold = some x)
    (live : scenario t q answer offers .current = some y)
    (old : scenario t q answer offers .stale = some z) :
    portfolio t q answer offers = mean x y z := by
  change guarded (scenario t q answer offers .cold) (scenario t q answer offers .current)
    (scenario t q answer offers .stale) = _
  calc
    _ = guarded (some x) (some y) (some z) := by rw [cold,live,old]
    _ = mean x y z := rfl

theorem empty_slot (miss : scenario t q answer offers i = none) :
    portfolio t q answer offers = ⟨0,1⟩ := by
  change guarded (scenario t q answer offers .cold) (scenario t q answer offers .current)
    (scenario t q answer offers .stale) = _
  have missing (a b d : Option Fraction) (h : a = none ∨ b = none ∨ d = none) :
      guarded a b d = ⟨0,1⟩ := by
    rcases h with e | e | e
    · cases e
      cases b <;> cases d <;> rfl
    · cases e
      cases a <;> cases d <;> rfl
    · cases e
      cases a <;> cases b <;> rfl
  apply missing
  cases i with
  | cold => exact .inl miss
  | current => exact .inr (.inl miss)
  | stale => exact .inr (.inr miss)

theorem rejected (bad : ¬ Ready t q answer offers i) : portfolio t q answer offers = ⟨0,1⟩ := by
  apply empty_slot (i := i)
  cases h : scenario t q answer offers i with
  | none => rfl
  | some u => exact False.elim (bad (ready_iff.mpr ⟨u,h⟩))

theorem omitted (missing : offers i = none) : portfolio t q answer offers = ⟨0,1⟩ := by
  apply rejected (i := i)
  rintro ⟨_,present,_⟩
  rw [missing] at present
  nomatch present

theorem unsupported (bad : run t q ≠ true) : portfolio t q answer offers = ⟨0,1⟩ := by
  apply rejected (i := .current)
  rintro ⟨_,_,ok,_⟩
  exact bad ok

theorem portfolio_bound (all : ∀ slot, Ready t q answer offers slot) :
    positiveFraction (portfolio t q answer offers) := by
  obtain ⟨_,a⟩ := ready_iff.mp (all .cold)
  obtain ⟨_,b⟩ := ready_iff.mp (all .current)
  obtain ⟨_,d⟩ := ready_iff.mp (all .stale)
  rw [settled a b d]
  exact mean_bound (scenario_bound a) (scenario_bound b) (scenario_bound d)

theorem portfolio_positive_iff :
    0 < (portfolio t q answer offers).numerator ↔ ∀ slot, Ready t q answer offers slot := by
  constructor
  · intro paid slot
    apply ready_iff.mpr
    cases h : scenario t q answer offers slot with
    | none =>
      rw [empty_slot h] at paid
      exact False.elim ((Nat.lt_irrefl 0) paid)
    | some u => exact ⟨u,rfl⟩
  · intro all
    exact (portfolio_bound all).1

/-- The minimum is about the selected proof, independent of cache usage,
    repeated work and whether the submitted pair earned credit. -/
def minimum (t : Request) (q : Path) := decide (run t q = true ∧ steps q = bill t none)

theorem minimum_iff : minimum t q = true ↔
    run t q = true ∧ ∀ r, run t r = true → steps q ≤ steps r := by
  unfold minimum
  constructor
  · intro h
    obtain ⟨checked,eq⟩ := of_decide_eq_true h
    refine ⟨checked,?_⟩
    intro r ok
    rw [eq]
    exact GateReplay.minimal (t := t) (cache := none) (a := .derive r) ok
  · rintro ⟨checked,least⟩
    obtain ⟨r,best,ok,le⟩ := GateReplay.optimal_proof checked
    have billEq : bill t none = steps r :=
      congrArg (fun m : Option Path => steps (m.getD .close)) best
    exact decide_eq_true ⟨checked,(Nat.le_antisymm (least r ok) le).trans billEq.symm⟩

def chargedSteps (p : Path) : Slot → Nat
  | .cold => steps p
  | .current => 1
  | .stale => steps p

theorem slot_bill (best : optimum t = some p) (valid : classified t i c = true) :
    bill t c = chargedSteps p i := by
  cases i with
  | cold =>
    have e : c = none := of_decide_eq_true valid
    cases e
    exact congrArg (fun m : Option Path => steps (m.getD .close)) best
  | current =>
    unfold bill
    exact ite_eq_left (show hit t c = true from valid)
  | stale =>
    cases c with
    | none => cases valid
    | some row =>
      have different : row.task ≠ t := of_decide_eq_true valid
      have miss : hit t (some row) ≠ true := GateReplay.stale different
      unfold bill
      rw [ite_eq_right miss]
      exact congrArg (fun m : Option Path => steps (m.getD .close)) best

def tariff (q : Path) (answer : Pair) : Mode → Cost
  | .derive => ⟨steps q,size answer⟩
  | .repeatProof => ⟨steps q + steps q,size answer⟩
  | .repeatClause => ⟨steps q,size answer + size answer⟩
  | .load => ⟨1,size answer⟩

theorem actual_cost (m : Mode) : cost (proposal q answer m) = tariff q answer m := by
  cases m <;> rfl

theorem scenario_price (paid : scenario t q answer offers i = some f) :
    answer = t.reference ∧ ∃ r a, optimum t = some r ∧ run t r = true ∧
      steps r ≤ steps q ∧ offers i = some a ∧ bill t a.cache = chargedSteps r i ∧
      f = compact ⟨chargedSteps r i,size t.reference⟩ (tariff q t.reference a.mode) := by
  obtain ⟨a,found,path,slot,price⟩ := scenario_iff.mp paid
  obtain ⟨r,best,valid,le⟩ := GateReplay.optimal_proof path
  obtain ⟨good,amount⟩ := GateCredit.payment.mp price
  have same : answer = t.reference := (GateCredit.complete good).1
  have charge := slot_bill best slot
  rw [GateCredit.baseline,charge,actual_cost,same] at amount
  exact ⟨same,r,a,best,valid,le,found,charge,amount⟩

def route (now prior : Row) : Offers
  | .cold => some ⟨none,.derive⟩
  | .current => some ⟨some now,.load⟩
  | .stale => some ⟨some prior,.derive⟩

def full (t : Request) (c : Option Row) := compact (baseline t c) (baseline t c)

/-- The single-task ballot gives an attainable unit ratio on the three
    correctly classified trials. No assertion about a learned policy. -/
theorem optimal_route {point : CaseReview.Focus} {db : CaseReview.Table}
    {sign : Bool} {text : Pair} {now prior : Row}
    (selected : CaseBallot.choice point db = .prove sign q)
    (present : populated text = true)
    (live : hit (CaseBallot.request point db sign text) (some now) = true)
    (old : prior.task ≠ CaseBallot.request point db sign text) :
    let task := CaseBallot.request point db sign text
    let score := portfolio task q text (route now prior)
    minimum task q = true ∧ 0 < score.numerator ∧ score.numerator = score.denominator := by
  let task := CaseBallot.request point db sign text
  have checked : run task q = true := (CaseBallot.checked selected).1
  have least : minimum task q = true := minimum_iff.mpr
    ⟨checked,fun r ok => (GateDecision.decision selected).2.2 sign r ok⟩
  have paid (cache : Option Row) :
      award task cache (GateDispatch.submit task cache q) = some (full task cache) :=
    CaseBallot.optimal (cache := cache) selected present
  have cold : scenario task q text (route now prior) .cold = some (full task none) :=
    scenario_iff.mpr ⟨⟨none,.derive⟩,rfl,checked,rfl,paid none⟩
  have currentPay := paid (some now)
  unfold GateDispatch.submit GateDispatch.plan at currentPay
  rw [ite_eq_left (show hit task (some now) = true from live)] at currentPay
  have currentTrial : scenario task q text (route now prior) .current =
      some (full task (some now)) :=
    scenario_iff.mpr ⟨⟨some now,.load⟩,rfl,checked,live,currentPay⟩
  have stalePay := paid (some prior)
  have miss : hit task (some prior) ≠ true := GateReplay.stale old
  unfold GateDispatch.submit GateDispatch.plan at stalePay
  rw [ite_eq_right miss] at stalePay
  have staleTrial : scenario task q text (route now prior) .stale =
      some (full task (some prior)) :=
    scenario_iff.mpr ⟨⟨some prior,.derive⟩,rfl,checked,decide_eq_true old,stalePay⟩
  have bound := mean_bound (scenario_bound cold) (scenario_bound currentTrial)
    (scenario_bound staleTrial)
  let score := portfolio task q text (route now prior)
  change minimum task q = true ∧ 0 < score.numerator ∧ score.numerator = score.denominator
  unfold score
  rw [settled cold currentTrial staleTrial]
  exact ⟨least,bound.1,rfl⟩

end IPFSLogic.Constitution.CachePortfolio

#print axioms IPFSLogic.Constitution.CachePortfolio.scenario_iff
#print axioms IPFSLogic.Constitution.CachePortfolio.ready_iff
#print axioms IPFSLogic.Constitution.CachePortfolio.scenario_bound
#print axioms IPFSLogic.Constitution.CachePortfolio.mean_bound
#print axioms IPFSLogic.Constitution.CachePortfolio.settled
#print axioms IPFSLogic.Constitution.CachePortfolio.empty_slot
#print axioms IPFSLogic.Constitution.CachePortfolio.rejected
#print axioms IPFSLogic.Constitution.CachePortfolio.omitted
#print axioms IPFSLogic.Constitution.CachePortfolio.unsupported
#print axioms IPFSLogic.Constitution.CachePortfolio.portfolio_bound
#print axioms IPFSLogic.Constitution.CachePortfolio.portfolio_positive_iff
#print axioms IPFSLogic.Constitution.CachePortfolio.minimum_iff
#print axioms IPFSLogic.Constitution.CachePortfolio.slot_bill
#print axioms IPFSLogic.Constitution.CachePortfolio.actual_cost
#print axioms IPFSLogic.Constitution.CachePortfolio.scenario_price
#print axioms IPFSLogic.Constitution.CachePortfolio.optimal_route
#print axioms IPFSLogic.Constitution.CachePortfolio.Request
#print axioms IPFSLogic.Constitution.CachePortfolio.Row
#print axioms IPFSLogic.Constitution.CachePortfolio.Slot
#print axioms IPFSLogic.Constitution.CachePortfolio.Mode
#print axioms IPFSLogic.Constitution.CachePortfolio.Attempt
#print axioms IPFSLogic.Constitution.CachePortfolio.Offers
#print axioms IPFSLogic.Constitution.CachePortfolio.classified
#print axioms IPFSLogic.Constitution.CachePortfolio.proposal
#print axioms IPFSLogic.Constitution.CachePortfolio.scenario
#print axioms IPFSLogic.Constitution.CachePortfolio.Ready
#print axioms IPFSLogic.Constitution.CachePortfolio.mean
#print axioms IPFSLogic.Constitution.CachePortfolio.guarded
#print axioms IPFSLogic.Constitution.CachePortfolio.portfolio
#print axioms IPFSLogic.Constitution.CachePortfolio.minimum
#print axioms IPFSLogic.Constitution.CachePortfolio.chargedSteps
#print axioms IPFSLogic.Constitution.CachePortfolio.tariff
#print axioms IPFSLogic.Constitution.CachePortfolio.route
#print axioms IPFSLogic.Constitution.CachePortfolio.full
end TestCachePortfolio

section TestClausePortfolio

/- Mechanical scoring at one supplied interval and one of its proposed rules.
   The rule fixes the gate. The whole ordered program and original wording
   fix the reference, even when several rules share that wording. A separate
   provenance premise connects this slot to the retained transcription.
   No payment supplies review, legal authority or semantic acceptance. -/
set_option autoImplicit false
namespace IPFSLogic.Constitution.ClausePortfolio
open GateProof (Path steps)
open GateReplay (Pair run)
open CachePortfolio (Request Row Slot Mode Attempt Offers Ready classified)
open USCode.Reward (Fraction positiveFraction)

structure Source where
  edition : String
  paragraph : Clauses.Paragraph
  part : Clauses.Interval
  selected : Clauses.Proposed
  linked : selected ∈ Clauses.proposals paragraph part

structure Context where
  matter : Nat
  side : CaseReview.Side
  person : Nat
  world : Nat
  instant : Nat
  review : Nat

def focus (s : Source) (ctx : Context) : CaseReview.Focus :=
  ⟨⟨CharterIndex.one s.edition s.selected,ctx.matter,ctx.side⟩,
    ctx.person,ctx.world,ctx.instant,ctx.review⟩

def pair (s : Source) : Pair :=
  let r := ClauseDecoder.ofInterval s.paragraph s.part
  ⟨ClausePolicy.term r,r.wording⟩

def request (s : Source) (ctx : Context) (db : CaseReview.Table) (sign : Bool) : Request :=
  CaseBallot.request (focus s ctx) db sign (pair s)

structure Output where
  proposed : ByteArray
  wording : ByteArray
  forwardEnd : Bool
  reverseEnd : Bool

def bytes (xs : List Nat) : ByteArray := ⟨(xs.map Nat.toUInt8).toArray⟩

def submitted (out : Output) : Pair :=
  ⟨out.proposed.data.toList.map UInt8.toNat,out.wording.data.toList.map UInt8.toNat⟩

/-- Rechecking the natural-number pair rules out narrowing aliases such as
    a supplied 256 becoming byte zero. No independent answer is accepted. -/
def checked (s : Source) (out : Output) : Bool :=
  let forward := ByteJudgment.hit (bytes (pair s).term) out.proposed out.forwardEnd
  let reverse := ByteJudgment.hit (bytes (pair s).inverse) out.wording out.reverseEnd
  decide (forward * reverse = 1 ∧ submitted out = pair s)

def Full (s : Source) (out : Output) : Prop :=
  ((out.forwardEnd = true ∧ out.proposed = bytes (pair s).term) ∧
   (out.reverseEnd = true ∧ out.wording = bytes (pair s).inverse)) ∧
  submitted out = pair s

def guarded (s : Source) (ctx : Context) (db : CaseReview.Table) (sign : Bool)
    (out : Output) (proof : Option Path) (offers : Offers) : Fraction :=
  match proof with
  | none => ⟨0,1⟩
  | some q =>
    if checked s out then CachePortfolio.portfolio (request s ctx db sign) q (submitted out) offers
    else ⟨0,1⟩

variable {s : Source} {ctx : Context} {db : CaseReview.Table} {sign : Bool}
    {out : Output} {proof : Option Path} {q : Path} {offers : Offers} {i : Slot}
    {a : Attempt} {row : Row} {mode : Mode}

theorem same_key {u : Source} {other : Context} {reports : CaseReview.Table} {want : Bool}
    (same : request s ctx db sign = request u other reports want) :
    s.edition = u.edition ∧ s.selected = u.selected ∧ pair s = pair u := by
  have items : CharterIndex.one s.edition s.selected = CharterIndex.one u.edition u.selected :=
    congrArg (fun t => t.point.source.item) same
  obtain ⟨edition,reading⟩ := CharterIndex.precise items
  exact ⟨edition,reading,congrArg (fun t => t.reference) same⟩

theorem pinned {xs : List Register.Joined} {entry : Register.Joined}
    (read : Transcription.read Transcription.paragraphs = some xs)
    (edition : s.edition = Transcription.witnessId)
    (here : entry ∈ xs) (same : entry.paragraph = s.paragraph) (part : s.part ∈ entry.parts) :
    Register.replay xs = Transcription.paragraphs.map Clauses.Source.content ∧
    (focus s ctx).source.item ∈ CharterIndex.book Transcription.witnessId xs ∧
    ClauseDecoder.ofInterval s.paragraph s.part ∈ ClauseDecoder.registry xs ∧
    ClauseDecoder.recover (ClauseDecoder.ofInterval s.paragraph s.part).statement =
      some s.part.slice.rules := by
  have selected : s.selected ∈ Clauses.proposals entry.paragraph s.part := by
    rw [same]
    exact s.linked
  have member : s.selected ∈ entry.rules :=
    ReportTable.flattened.mpr ⟨s.part,part,selected⟩
  have present : s.selected ∈ Register.allRules xs :=
    ReportTable.flattened.mpr ⟨entry,here,member⟩
  have matchesEntry : ClauseDecoder.ofInterval s.paragraph s.part ∈ ClauseDecoder.fromEntry entry :=
    ReadingIndex.map_image.mpr ⟨s.part,part,congrArg (fun p => ClauseDecoder.ofInterval p s.part) same⟩
  exact ⟨(Transcription.address_and_text read).2,CharterIndex.at_version.mpr ⟨edition,present⟩,
    ReportTable.flattened.mpr ⟨entry,here,matchesEntry⟩,ClauseDecoder.exact_rules s.part.slice.rules⟩

theorem checked_iff : checked s out = true ↔ Full s out := by
  have both := ByteJudgment.bilateral_eq_one_iff (bytes (pair s).term) (bytes (pair s).inverse)
    out.proposed out.wording out.forwardEnd out.reverseEnd
  unfold checked
  constructor
  · intro h
    obtain ⟨hits,same⟩ := of_decide_eq_true h
    exact ⟨both.mp hits,same⟩
  · intro h
    exact decide_eq_true ⟨both.mpr h.1,h.2⟩

theorem preserved (ok : Full s out) :
    guarded s ctx db sign out (some q) offers =
      CachePortfolio.portfolio (request s ctx db sign) q (pair s) offers := by
  change (if checked s out then
    CachePortfolio.portfolio (request s ctx db sign) q (submitted out) offers else ⟨0,1⟩) = _
  rw [ite_eq_left (checked_iff.mpr ok),ok.2]

theorem failed (bad : ¬ Full s out) : guarded s ctx db sign out proof offers = ⟨0,1⟩ := by
  cases proof with
  | none => rfl
  | some q =>
    change (if checked s out then
      CachePortfolio.portfolio (request s ctx db sign) q (submitted out) offers else ⟨0,1⟩) = _
    exact ite_eq_right (fun h => bad (checked_iff.mp h))

theorem mismatch (bad : out.proposed ≠ bytes (pair s).term ∨
    out.wording ≠ bytes (pair s).inverse ∨ submitted out ≠ pair s) :
    guarded s ctx db sign out proof offers = ⟨0,1⟩ :=
  failed fun ok => bad.elim (fun h => h ok.1.1.2)
    (fun others => others.elim (fun h => h ok.1.2.2) (fun h => h ok.2))

theorem unfinished (bad : out.forwardEnd = false ∨ out.reverseEnd = false) :
    guarded s ctx db sign out proof offers = ⟨0,1⟩ :=
  failed fun ok => bad.elim
    (fun h => Bool.noConfusion (h.symm.trans ok.1.1.1))
    (fun h => Bool.noConfusion (h.symm.trans ok.1.2.1))

theorem omitted_proof : guarded s ctx db sign out none offers = ⟨0,1⟩ := rfl

theorem paid_iff :
    0 < (guarded s ctx db sign out proof offers).numerator ↔
    Full s out ∧ ∃ p, proof = some p ∧ run (request s ctx db sign) p = true ∧
      ∀ slot, Ready (request s ctx db sign) p (pair s) offers slot := by
  constructor
  · intro paid
    cases proof with
    | none => exact False.elim (Nat.lt_irrefl 0 paid)
    | some p =>
      cases h : checked s out with
      | false =>
        have bad : ¬ Full s out := fun ok => Bool.noConfusion (h.symm.trans (checked_iff.mpr ok))
        rw [failed bad] at paid
        exact False.elim (Nat.lt_irrefl 0 paid)
      | true =>
        have ok := checked_iff.mp h
        rw [preserved ok] at paid
        have ready := CachePortfolio.portfolio_positive_iff.mp paid
        obtain ⟨_,_,supported,_⟩ := ready .cold
        exact ⟨ok,p,rfl,supported,ready⟩
  · rintro ⟨ok,p,chosen,_,ready⟩
    rw [chosen,preserved ok]
    exact CachePortfolio.portfolio_positive_iff.mpr ready

theorem bounded (paid : 0 < (guarded s ctx db sign out proof offers).numerator) :
    positiveFraction (guarded s ctx db sign out proof offers) := by
  obtain ⟨ok,p,chosen,_,ready⟩ := paid_iff.mp paid
  rw [chosen,preserved ok]
  exact CachePortfolio.portfolio_bound ready

theorem denied (no : ∀ p, proof = some p →
    CachePortfolio.portfolio (request s ctx db sign) p (pair s) offers = ⟨0,1⟩) :
    guarded s ctx db sign out proof offers = ⟨0,1⟩ := by
  cases proof with
  | none => rfl
  | some p =>
    cases h : checked s out with
    | false => exact failed fun ok => Bool.noConfusion (h.symm.trans (checked_iff.mpr ok))
    | true =>
      rw [preserved (checked_iff.mp h)]
      exact no p rfl

theorem unsupported (bad : run (request s ctx db sign) q ≠ true) :
    guarded s ctx db sign out (some q) offers = ⟨0,1⟩ := by
  apply denied
  intro p eq
  cases Option.some.inj eq
  exact CachePortfolio.unsupported bad

theorem omitted_slot (missing : offers i = none) :
    guarded s ctx db sign out proof offers = ⟨0,1⟩ :=
  denied fun _ _ => CachePortfolio.omitted missing

theorem misclassified (offered : offers i = some a)
    (bad : classified (request s ctx db sign) i a.cache ≠ true) :
    guarded s ctx db sign out proof offers = ⟨0,1⟩ := by
  apply denied
  intro p _
  apply CachePortfolio.rejected (i := i)
  rintro ⟨other,found,_,valid,_⟩
  rw [offered] at found
  cases Option.some.inj found
  exact bad valid

theorem missing_stale (offered : offers .stale = some ⟨none,mode⟩) :
    guarded s ctx db sign out proof offers = ⟨0,1⟩ :=
  misclassified offered (fun h => Bool.noConfusion h)

theorem current_as_stale (offered : offers .stale = some ⟨some row,mode⟩)
    (same : row.task = request s ctx db sign) :
    guarded s ctx db sign out proof offers = ⟨0,1⟩ := by
  apply misclassified offered
  intro h
  have different : row.task ≠ request s ctx db sign := of_decide_eq_true h
  exact different same

theorem stale_as_current (offered : offers .current = some ⟨some row,mode⟩)
    (different : row.task ≠ request s ctx db sign) :
    guarded s ctx db sign out proof offers = ⟨0,1⟩ :=
  misclassified offered fun h => different (GateReplay.current.mp h).1

theorem cheapest_bound (paid : 0 < (guarded s ctx db sign out (some q) offers).numerator) :
    ∃ p, GateReplay.optimum (request s ctx db sign) = some p ∧
      CachePortfolio.minimum (request s ctx db sign) p = true ∧ steps p ≤ steps q := by
  obtain ⟨_,p,chosen,supported,_⟩ := paid_iff.mp paid
  cases Option.some.inj chosen
  obtain ⟨r,best,valid,le⟩ := GateReplay.optimal_proof supported
  have bill : GateReplay.bill (request s ctx db sign) none = steps r :=
    congrArg (fun m : Option Path => steps (m.getD .close)) best
  exact ⟨r,best,decide_eq_true ⟨valid,bill.symm⟩,le⟩

theorem optimal_route {now prior : Row} (ok : Full s out)
    (selected : CaseBallot.choice (focus s ctx) db = .prove sign q)
    (present : GateCredit.populated (pair s) = true)
    (live : GateReplay.hit (request s ctx db sign) (some now) = true)
    (old : prior.task ≠ request s ctx db sign) :
    let score := guarded s ctx db sign out (some q) (CachePortfolio.route now prior)
    CachePortfolio.minimum (request s ctx db sign) q = true ∧
      0 < score.numerator ∧ score.numerator = score.denominator := by
  have best := CachePortfolio.optimal_route selected present live old
  let plan := CachePortfolio.route now prior
  change CachePortfolio.minimum (request s ctx db sign) q = true ∧
    0 < (guarded s ctx db sign out (some q) plan).numerator ∧
    (guarded s ctx db sign out (some q) plan).numerator =
      (guarded s ctx db sign out (some q) plan).denominator
  rw [preserved ok]
  exact best

end IPFSLogic.Constitution.ClausePortfolio

#print axioms IPFSLogic.Constitution.ClausePortfolio.same_key
#print axioms IPFSLogic.Constitution.ClausePortfolio.pinned
#print axioms IPFSLogic.Constitution.ClausePortfolio.checked_iff
#print axioms IPFSLogic.Constitution.ClausePortfolio.preserved
#print axioms IPFSLogic.Constitution.ClausePortfolio.failed
#print axioms IPFSLogic.Constitution.ClausePortfolio.mismatch
#print axioms IPFSLogic.Constitution.ClausePortfolio.unfinished
#print axioms IPFSLogic.Constitution.ClausePortfolio.omitted_proof
#print axioms IPFSLogic.Constitution.ClausePortfolio.paid_iff
#print axioms IPFSLogic.Constitution.ClausePortfolio.bounded
#print axioms IPFSLogic.Constitution.ClausePortfolio.denied
#print axioms IPFSLogic.Constitution.ClausePortfolio.unsupported
#print axioms IPFSLogic.Constitution.ClausePortfolio.omitted_slot
#print axioms IPFSLogic.Constitution.ClausePortfolio.misclassified
#print axioms IPFSLogic.Constitution.ClausePortfolio.missing_stale
#print axioms IPFSLogic.Constitution.ClausePortfolio.current_as_stale
#print axioms IPFSLogic.Constitution.ClausePortfolio.stale_as_current
#print axioms IPFSLogic.Constitution.ClausePortfolio.cheapest_bound
#print axioms IPFSLogic.Constitution.ClausePortfolio.optimal_route
#print axioms IPFSLogic.Constitution.ClausePortfolio.Source
#print axioms IPFSLogic.Constitution.ClausePortfolio.Context
#print axioms IPFSLogic.Constitution.ClausePortfolio.focus
#print axioms IPFSLogic.Constitution.ClausePortfolio.pair
#print axioms IPFSLogic.Constitution.ClausePortfolio.request
#print axioms IPFSLogic.Constitution.ClausePortfolio.Output
#print axioms IPFSLogic.Constitution.ClausePortfolio.bytes
#print axioms IPFSLogic.Constitution.ClausePortfolio.submitted
#print axioms IPFSLogic.Constitution.ClausePortfolio.checked
#print axioms IPFSLogic.Constitution.ClausePortfolio.Full
#print axioms IPFSLogic.Constitution.ClausePortfolio.guarded
end TestClausePortfolio

section TestClauseRoundTrip

/- The checker compares the canonical field serialization and the recorded
   wording with the octets of one reading. Its two submissions carry their
   own end markers. The grammar is restricted to that reading's division.
   Uniqueness concerns reading values within this scope. The source link
   remains an explicit premise. -/
set_option autoImplicit false
namespace IPFSLogic.Constitution.ClauseRoundTrip
open ByteJudgment (hit bilateral_eq_one_iff)
open ClausePortfolio (Source Output bytes submitted pair Full)
open ClauseDecoder (ofInterval recover)
open ClausePolicy (term grammar scope)

/-- Repacking octets read from a byte array preserves every position. -/
theorem repack (data : ByteArray) :
    bytes (data.data.toList.map UInt8.toNat) = data := by
  have restore (xs : List UInt8) : (xs.map UInt8.toNat).map Nat.toUInt8 = xs := by
    induction xs with
    | nil => rfl
    | cons b bs ih =>
      have same : b.toNat.toUInt8.toBitVec.toFin = b.toBitVec.toFin :=
        Fin.ext (Nat.mod_eq_of_lt b.toBitVec.toFin.isLt)
      have back : b.toNat.toUInt8 = b :=
        congrArg (fun i : Fin (2 ^ 8) => (⟨⟨i⟩⟩ : UInt8)) same
      change b.toNat.toUInt8 :: (bs.map UInt8.toNat).map Nat.toUInt8 = b :: bs
      rw [back,ih]
  exact congrArg (fun xs : List UInt8 => ByteArray.mk (Array.mk xs)) (restore data.data.toList)

variable {wire words : ByteArray} {out : Output} {r : ClauseDecoder.Reading} {all : List ClauseDecoder.Reading}
    {s : Source}

/-- The score and both spelling checks determine the natural-number pair
    carried by the output, without assuming that arbitrary naturals fit in a byte. -/
theorem submitted_pair
    (fields : wire.data.toList.map UInt8.toNat = term r)
    (text : words.data.toList.map UInt8.toNat = r.wording)
    (score : hit wire out.proposed out.forwardEnd * hit words out.wording out.reverseEnd = 1) :
    submitted out = ⟨term r,r.wording⟩ := by
  obtain ⟨⟨_,a⟩,⟨_,b⟩⟩ := (bilateral_eq_one_iff wire words out.proposed out.wording
    out.forwardEnd out.reverseEnd).mp score
  unfold submitted
  rw [a,b,fields,text]

/-- Each submitted channel identifies the same reading, and inversion of the
    submitted program returns the actual submitted wording. -/
theorem division_reading
    (fields : wire.data.toList.map UInt8.toNat = term r)
    (text : words.data.toList.map UInt8.toNat = r.wording)
    (score : hit wire out.proposed out.forwardEnd * hit words out.wording out.reverseEnd = 1)
    (accepted : USCode.Partial.forward (grammar (scope .division r.division all)) r.wording = some r) :
    let rs := scope .division r.division all
    let g := grammar rs
    r ∈ rs ∧
    USCode.Partial.forward g (submitted out).inverse = some r ∧
    USCode.Partial.read g (submitted out).term = some r ∧
    USCode.Partial.inverse g (submitted out).term = some (submitted out).inverse ∧
    (∀ u ∈ rs, u.wording = (submitted out).inverse → u = r) ∧
    (∀ u ∈ rs, term u = (submitted out).term → u = r) := by
  obtain ⟨member,_,byWords,byTerm⟩ := ClausePolicy.paired_codes accepted
  rw [submitted_pair fields text score]
  exact ⟨member,accepted,(USCode.Partial.paired _ accepted).2,USCode.Partial.roundTrip _ accepted,
    byWords,byTerm⟩

/-- For a source projecting to this reading, the direct byte score is exactly
    the full input condition of the proof portfolio. -/
theorem score_iff_full
    (fields : wire.data.toList.map UInt8.toNat = term r)
    (text : words.data.toList.map UInt8.toNat = r.wording)
    (origin : ofInterval s.paragraph s.part = r) :
    hit wire out.proposed out.forwardEnd * hit words out.wording out.reverseEnd = 1 ↔
      Full s out := by
  have a : bytes (pair s).term = wire := by
    change bytes (term (ofInterval s.paragraph s.part)) = wire
    rw [origin,← fields]
    exact repack wire
  have b : bytes (pair s).inverse = words := by
    change bytes (ofInterval s.paragraph s.part).wording = words
    rw [origin,← text]
    exact repack words
  have both := bilateral_eq_one_iff wire words out.proposed out.wording out.forwardEnd out.reverseEnd
  constructor
  · intro score
    constructor
    · rw [a,b]
      exact both.mp score
    · change submitted out = ⟨term (ofInterval s.paragraph s.part),(ofInterval s.paragraph s.part).wording⟩
      rw [origin]
      exact submitted_pair fields text score
  · intro ok
    have hits := ok.1
    rw [a,b] at hits
    exact both.mpr hits

/-- Reading the submitted wire and decoding its tapes retains the entire
    ordered rule list of the interval, including every coexisting rule. -/
theorem submitted_rules
    (fields : wire.data.toList.map UInt8.toNat = term r)
    (text : words.data.toList.map UInt8.toNat = r.wording)
    (score : hit wire out.proposed out.forwardEnd * hit words out.wording out.reverseEnd = 1)
    (accepted : USCode.Partial.forward (grammar (scope .division r.division all)) r.wording = some r)
    (origin : ofInterval s.paragraph s.part = r) :
    let g := grammar (scope .division r.division all)
    Full s out ∧
    (USCode.Partial.read g (submitted out).term).bind (fun u => recover u.statement) =
      some s.part.slice.rules ∧
    USCode.Partial.inverse g (submitted out).term = some (submitted out).inverse := by
  obtain ⟨_,_,read,back,_⟩ := division_reading fields text score accepted
  refine ⟨(score_iff_full fields text origin).mp score,?_,back⟩
  rw [read]
  change recover r.statement = some s.part.slice.rules
  rw [← origin]
  exact ClauseDecoder.exact_rules s.part.slice.rules

end IPFSLogic.Constitution.ClauseRoundTrip

#print axioms IPFSLogic.Constitution.ClauseRoundTrip.repack
#print axioms IPFSLogic.Constitution.ClauseRoundTrip.submitted_pair
#print axioms IPFSLogic.Constitution.ClauseRoundTrip.division_reading
#print axioms IPFSLogic.Constitution.ClauseRoundTrip.score_iff_full
#print axioms IPFSLogic.Constitution.ClauseRoundTrip.submitted_rules
end TestClauseRoundTrip

section TestClausePortfolioCases

/- Synthetic byte strings, proposed rules and review generations.
   These fixtures exercise reconstruction and fees only. -/
set_option autoImplicit false
set_option maxRecDepth 8192
set_option maxHeartbeats 5000000
namespace IPFSLogic.Tests.ClausePortfolioCases
open Constitution

-- A zero octet is part of the payload, including the bytes after it.
theorem embedded_zero :
    let src := ByteArray.mk #[65,0,194,167]
    ByteJudgment.hit src src true = 1 ∧
    ByteJudgment.hit src (ByteArray.mk #[65,0,194,169]) true = 0 := by decide

-- The two final octets encode U+00A7. Ending between them is a truncation.
theorem split_scalar :
    ByteJudgment.hit (ByteArray.mk #[65,194,167]) (ByteArray.mk #[65,194]) true = 0 := by decide

theorem extra_octet :
    ByteJudgment.hit (ByteArray.mk #[65,194,167]) (ByteArray.mk #[65,194,167,0]) true = 0 :=
  by decide

theorem reversed_payload :
    ByteJudgment.hit (ByteArray.mk #[65,0,66]) (ByteArray.mk #[66,0,65]) true = 0 := by decide

-- U+00E9 versus U+0065 U+0301, without normalization.
theorem distinct_utf8 :
    ByteJudgment.hit (ByteArray.mk #[195,169]) (ByteArray.mk #[101,204,129]) true = 0 := by decide

theorem both_terminals :
    let wire := ByteArray.mk #[49,9,65]
    let words := ByteArray.mk #[194,167,32,65]
    let paid := fun a b => ByteJudgment.hit wire wire a * ByteJudgment.hit words words b
    paid true true = 1 ∧ paid true false = 0 ∧ paid false true = 0 := by decide

theorem wrong_intermediate_exact_return :
    let src := ByteArray.mk #[194,167,32,65]
    let wire := ByteArray.mk #[112,58,65]
    let other := ByteArray.mk #[112,58,66]
    let reply := fun _ : ByteArray => some (src,true)
    ByteJudgment.cycle src wire wire true reply = 1 ∧
    ByteJudgment.cycle src wire other true reply = 0 := by decide

theorem missing_or_unfinished_return :
    let src := ByteArray.mk #[65,0,66]
    let wire := ByteArray.mk #[49]
    ByteJudgment.cycle src wire wire true (fun _ => none) = 0 ∧
    ByteJudgment.cycle src wire wire true (fun _ => some (src,false)) = 0 := by decide

-- Both branches are provable. The right branch takes twice as many steps.
theorem shorter_supported_proof :
    let rule := Form.duty "A" (.either .unconditional (.both .unconditional .unconditional))
      (Form.fact "File")
    let prop : Clauses.Proposed := ⟨⟨⟨.article 1,some 1,1⟩,"sample",0,2,1⟩,rule,[.scope]⟩
    let point : CaseReview.Focus := ⟨⟨CharterIndex.one "trial" prop,8,.premise⟩,3,2,1,4⟩
    let t := CaseBallot.request point [] true ⟨[65,66],[194,167]⟩
    let short : GateProof.Path := .left .close
    let long : GateProof.Path := .right (.pair .close .close)
    let cold : CachePortfolio.Offers := fun _ => some ⟨none,.derive⟩
    CachePortfolio.minimum t short = true ∧ CachePortfolio.minimum t long = false ∧
    CachePortfolio.scenario t short t.reference cold .cold = some ⟨12,12⟩ ∧
    CachePortfolio.scenario t long t.reference cold .cold = some ⟨12,18⟩ := by decide

-- A hit prices a load at one step. Repeating a two-step proof is more
-- expensive than submitting that proof with a second copy of the text.
theorem independent_repeat_charges :
    let rule := Form.duty "A" (.either .unconditional .unconditional) (Form.fact "File")
    let prop : Clauses.Proposed := ⟨⟨⟨.article 1,some 1,1⟩,"sample",0,2,1⟩,rule,[.scope]⟩
    let point : CaseReview.Focus := ⟨⟨CharterIndex.one "trial" prop,8,.premise⟩,3,2,1,4⟩
    let t := CaseBallot.request point [] true ⟨[65,66],[194,167]⟩
    let q : GateProof.Path := .left .close
    let live : CachePortfolio.Row := ⟨t,q⟩
    let price := fun m : CachePortfolio.Mode =>
      CachePortfolio.scenario t q t.reference (fun _ => some ⟨some live,m⟩) .current
    price .load = some ⟨6,6⟩ ∧ price .derive = some ⟨6,9⟩ ∧
    price .repeatProof = some ⟨6,15⟩ ∧ price .repeatClause = some ⟨6,12⟩ := by decide

theorem two_paid_slots_are_insufficient :
    let rule := Form.duty "A" .unconditional (Form.fact "File")
    let prop : Clauses.Proposed := ⟨⟨⟨.article 1,some 1,1⟩,"sample",0,2,1⟩,rule,[.scope]⟩
    let point : CaseReview.Focus := ⟨⟨CharterIndex.one "trial" prop,8,.premise⟩,3,2,1,4⟩
    let t := CaseBallot.request point [] true ⟨[65,66],[194,167]⟩
    let live : CachePortfolio.Row := ⟨t,.close⟩
    let prior : CachePortfolio.Row := ⟨{t with point := {point with review := 3}},.close⟩
    let offers := CachePortfolio.route live prior
    let partialOffers : CachePortfolio.Offers := fun slot => match slot with
      | .cold => offers .cold
      | .current => offers .current
      | .stale => none
    let individual := CachePortfolio.scenario t .close t.reference partialOffers
    CachePortfolio.portfolio t .close t.reference offers = ⟨648,648⟩ ∧
    individual .cold = some ⟨6,6⟩ ∧ individual .current = some ⟨6,6⟩ ∧
    individual .stale = none ∧
    CachePortfolio.portfolio t .close t.reference partialOffers = ⟨0,1⟩ := by decide

theorem cache_generation_and_proposal :
    let rule := Form.duty "A" .unconditional (Form.fact "File")
    let prop : Clauses.Proposed := ⟨⟨⟨.article 1,some 1,1⟩,"sample",0,2,1⟩,rule,[.scope]⟩
    let point : CaseReview.Focus := ⟨⟨CharterIndex.one "trial" prop,8,.premise⟩,3,2,1,4⟩
    let t := CaseBallot.request point [] true ⟨[65,66],[194,167]⟩
    let live : CachePortfolio.Row := ⟨t,.close⟩
    let prior : CachePortfolio.Row := ⟨{t with point := {point with review := 3}},.close⟩
    let bad : CachePortfolio.Row := ⟨t,.leaf⟩
    let total := fun now old => CachePortfolio.portfolio t .close t.reference
      (CachePortfolio.route now old)
    total prior prior = ⟨0,1⟩ ∧ total live live = ⟨0,1⟩ ∧ total bad prior = ⟨0,1⟩ ∧
    CachePortfolio.scenario t .leaf t.reference (CachePortfolio.route live prior) .current = none ∧
    CachePortfolio.portfolio t .leaf t.reference (CachePortfolio.route live prior) = ⟨0,1⟩ :=
  by decide

theorem missing_rows_and_stale_load :
    let rule := Form.duty "A" .unconditional (Form.fact "File")
    let prop : Clauses.Proposed := ⟨⟨⟨.article 1,some 1,1⟩,"sample",0,2,1⟩,rule,[.scope]⟩
    let point : CaseReview.Focus := ⟨⟨CharterIndex.one "trial" prop,8,.premise⟩,3,2,1,4⟩
    let t := CaseBallot.request point [] true ⟨[65,66],[194,167]⟩
    let prior : CachePortfolio.Row := ⟨{t with point := {point with review := 3}},.close⟩
    let trial := fun slot row mode =>
      CachePortfolio.scenario t .close t.reference (fun _ => some ⟨row,mode⟩) slot
    trial .cold (some prior) .derive = none ∧ trial .current none .derive = none ∧
    trial .stale none .derive = none ∧ trial .stale (some prior) .load = none ∧
    trial .stale (some prior) .derive = some ⟨6,6⟩ := by decide

-- The expected wire is the ASCII serialization of A, 1, duty and p:File
-- separated by tabs. The independent inverse is the UTF-8 sequence for § A.
theorem clause_wire_and_payment :
    let slice : Clauses.Slice := ⟨4,[.scope],Form.duty "A" .unconditional (Form.fact "File"),[]⟩
    let para : Clauses.Paragraph := ⟨⟨.article 1,some 1,1⟩,"sample",slice,[]⟩
    let part : Clauses.Interval := ⟨0,slice,[194,167,32,65]⟩
    let src : ClausePortfolio.Source := ⟨"trial",para,part,
      Clauses.project para part slice.first 1,Clauses.first_retained para part⟩
    let ctx : ClausePortfolio.Context := ⟨8,.premise,3,2,1,4⟩
    let t := ClausePortfolio.request src ctx [] true
    let prior := ClausePortfolio.request src {ctx with review := 3} [] true
    let offers := CachePortfolio.route ⟨t,.close⟩ ⟨prior,.close⟩
    let wire := ByteArray.mk #[65,9,49,9,100,117,116,121,9,112,58,70,105,108,101]
    let words := ByteArray.mk #[194,167,32,65]
    let out : ClausePortfolio.Output := ⟨wire,words,true,true⟩
    ClausePortfolio.checked src out = true ∧
    ClausePortfolio.guarded src ctx [] true out (some .close) offers = ⟨98304,98304⟩ ∧
    ClausePortfolio.guarded src ctx [] true out none offers = ⟨0,1⟩ ∧
    ClausePortfolio.guarded src ctx [] true out (some .leaf) offers = ⟨0,1⟩ := by decide

theorem incomplete_clause_output :
    let slice : Clauses.Slice := ⟨4,[.scope],Form.duty "A" .unconditional (Form.fact "File"),[]⟩
    let para : Clauses.Paragraph := ⟨⟨.article 1,some 1,1⟩,"sample",slice,[]⟩
    let part : Clauses.Interval := ⟨0,slice,[194,167,32,65]⟩
    let src : ClausePortfolio.Source := ⟨"trial",para,part,
      Clauses.project para part slice.first 1,Clauses.first_retained para part⟩
    let ctx : ClausePortfolio.Context := ⟨8,.premise,3,2,1,4⟩
    let t := ClausePortfolio.request src ctx [] true
    let prior := ClausePortfolio.request src {ctx with review := 3} [] true
    let offers := CachePortfolio.route ⟨t,.close⟩ ⟨prior,.close⟩
    let out : ClausePortfolio.Output := ⟨ClausePortfolio.bytes t.reference.term,
      ClausePortfolio.bytes t.reference.inverse,true,true⟩
    let pay := fun x => ClausePortfolio.guarded src ctx [] true x (some .close) offers
    pay {out with forwardEnd := false} = ⟨0,1⟩ ∧
    pay {out with reverseEnd := false} = ⟨0,1⟩ ∧
    pay {out with proposed := ByteArray.mk #[65,9,49]} = ⟨0,1⟩ ∧
    pay {out with wording := ByteArray.mk #[194,167,32,66]} = ⟨0,1⟩ := by decide

-- The selected gate belongs to the first rule, but the emitted wire must
-- still contain the second rule in the same interval.
theorem first_rule_alone :
    let slice : Clauses.Slice := ⟨4,[.scope],Form.duty "A" .unconditional (Form.fact "File"),
      [Form.bar "A" .unconditional (Form.fact "Erase")]⟩
    let para : Clauses.Paragraph := ⟨⟨.article 1,some 1,1⟩,"sample",slice,[]⟩
    let part : Clauses.Interval := ⟨0,slice,[194,167,32,65]⟩
    let src : ClausePortfolio.Source := ⟨"trial",para,part,
      Clauses.project para part slice.first 1,Clauses.first_retained para part⟩
    let first := ByteArray.mk #[65,9,49,9,100,117,116,121,9,112,58,70,105,108,101]
    let allRules := ClausePortfolio.bytes (ClausePortfolio.pair src).term
    let words := ByteArray.mk #[194,167,32,65]
    ClausePortfolio.checked src ⟨allRules,words,true,true⟩ = true ∧
    ClausePortfolio.checked src ⟨first,words,true,true⟩ = false := by decide

-- A malformed natural-number reference must not become a successful
-- reconstruction through narrowing 256 to the zero octet.
theorem narrowed_zero_alias :
    let slice : Clauses.Slice := ⟨1,[.scope],Form.duty "A" .unconditional (Form.fact "File"),[]⟩
    let para : Clauses.Paragraph := ⟨⟨.article 1,some 1,1⟩,"sample",slice,[]⟩
    let part : Clauses.Interval := ⟨0,slice,[256]⟩
    let src : ClausePortfolio.Source := ⟨"trial",para,part,
      Clauses.project para part slice.first 1,Clauses.first_retained para part⟩
    let wire := ClausePortfolio.bytes (ClausePortfolio.pair src).term
    let zero := ByteArray.mk #[0]
    ByteJudgment.hit (ClausePortfolio.bytes part.words) zero true = 1 ∧
    ClausePortfolio.checked src ⟨wire,zero,true,true⟩ = false := by decide

end IPFSLogic.Tests.ClausePortfolioCases

#print axioms IPFSLogic.Tests.ClausePortfolioCases.embedded_zero
#print axioms IPFSLogic.Tests.ClausePortfolioCases.split_scalar
#print axioms IPFSLogic.Tests.ClausePortfolioCases.extra_octet
#print axioms IPFSLogic.Tests.ClausePortfolioCases.reversed_payload
#print axioms IPFSLogic.Tests.ClausePortfolioCases.distinct_utf8
#print axioms IPFSLogic.Tests.ClausePortfolioCases.both_terminals
#print axioms IPFSLogic.Tests.ClausePortfolioCases.wrong_intermediate_exact_return
#print axioms IPFSLogic.Tests.ClausePortfolioCases.missing_or_unfinished_return
#print axioms IPFSLogic.Tests.ClausePortfolioCases.shorter_supported_proof
#print axioms IPFSLogic.Tests.ClausePortfolioCases.independent_repeat_charges
#print axioms IPFSLogic.Tests.ClausePortfolioCases.two_paid_slots_are_insufficient
#print axioms IPFSLogic.Tests.ClausePortfolioCases.cache_generation_and_proposal
#print axioms IPFSLogic.Tests.ClausePortfolioCases.missing_rows_and_stale_load
#print axioms IPFSLogic.Tests.ClausePortfolioCases.clause_wire_and_payment
#print axioms IPFSLogic.Tests.ClausePortfolioCases.incomplete_clause_output
#print axioms IPFSLogic.Tests.ClausePortfolioCases.first_rule_alone
#print axioms IPFSLogic.Tests.ClausePortfolioCases.narrowed_zero_alias
end TestClausePortfolioCases
