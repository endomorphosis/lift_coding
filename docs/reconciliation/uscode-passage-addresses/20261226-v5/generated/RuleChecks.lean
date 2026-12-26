import IPFSLogic.USCode.DefinitionCycle
import IPFSLogic.USCode.DefinitionMemory
import IPFSLogic.USCode.DefinitionBook
import IPFSLogic.USCode.DefinitionAssurance
import IPFSLogic.GateAdaptive
import IPFSLogic.GateMenu
import IPFSLogic.Constitution.CaseBallot
import IPFSLogic.GateRepair
import IPFSLogic.USCode.ClauseTotal
import IPFSLogic.GateCredit
import IPFSLogic.USCode.ClauseEvidence
import IPFSLogic.USCode.LegislativeAttachment
import IPFSLogic.USCode.LegislativeGuard
import IPFSLogic.USCode.LegislativeChoices
import IPFSLogic.USCode.WordActionDecision
import IPFSLogic.USCode.TimedWeave
import IPFSLogic.USCode.ComparisonWeights
import IPFSLogic.USCode.AllocationDeck
import IPFSLogic.USCode.AllocationCredit
import IPFSLogic.USCode.AllocationWeights
import IPFSLogic.USCode.AllocationAlphabet
import IPFSLogic.AssignmentAudit
import IPFSLogic.USCode.TimedTape
import IPFSLogic.USCode.WindowReading
import IPFSLogic.USCode.BandOrder
import IPFSLogic.USCode.WordDurations
import IPFSLogic.Constitution.DurationTable
import IPFSLogic.USCode.SenateCredentials
import IPFSLogic.USCode.ReferenceWeave
import IPFSLogic.USCode.Disapproval
import IPFSLogic.USCode.ClauseTape
import IPFSLogic.USCode.ClauseEvents
import IPFSLogic.USCode.ClauseDeck
import IPFSLogic.USCode.ClauseCredit
import IPFSLogic.Constitution.FragmentBook
import IPFSLogic.USCode.ChainFragments
import IPFSLogic.ProvisionFragments
import IPFSLogic.USCode.OperatorChain
import IPFSLogic.CEC
import IPFSLogic.FirstOrder
import IPFSLogic.USCode.ItemCompiler
import IPFSLogic.USCode.ChainAgenda
import IPFSLogic.USCode.ChainEdits
import IPFSLogic.SourcePartition
import IPFSLogic.ReviewTrace
import IPFSLogic.USCode.SupportGate
import IPFSLogic.USCode.PassageBank
import IPFSLogic.USCode.PassageWindow
import IPFSLogic.USCode.StatuteIndex
import IPFSLogic.USCode.ProofRouter
import IPFSLogic.USCode.RouteFeatures
import IPFSLogic.USCode.SectionLabel
import IPFSLogic.USCode.ItemList
import IPFSLogic.USCode.ItemScope
import IPFSLogic.USCode.Wording
import IPFSLogic.USCode.WordingPolicy
import IPFSLogic.USCode.LexicalWeights
import IPFSLogic.Constitution.ClauseDecoder
import IPFSLogic.Constitution.ClausePolicy
import IPFSLogic.Constitution.Presentment
import IPFSLogic.Constitution.Inability
import IPFSLogic.USCode.SeparatorWeights
import IPFSLogic.USCode.Coordination
import IPFSLogic.USCode.CoordinationMeaning
import IPFSLogic.USCode.RuleWitness
import IPFSLogic.USCode.Reference
import IPFSLogic.USCode.ReferenceLabel
import IPFSLogic.USCode.ReferencePaths
import IPFSLogic.Provision
import IPFSLogic.RuleInverse
import IPFSLogic.Conditions
import IPFSLogic.Constitution.Clauses
import IPFSLogic.Constitution.Matched
import IPFSLogic.ProvisionTape
import IPFSLogic.USCode.Separator
import IPFSLogic.USCode.ModalChain
import IPFSLogic.Constitution.Outline
import IPFSLogic.Constitution.Concordance
import IPFSLogic.Constitution.Ratification
import IPFSLogic.Constitution.Repeal
import IPFSLogic.USCode.Bilateral
import IPFSLogic.Collective
import IPFSLogic.USCode.Credit
import IPFSLogic.USCode.Intervention
import IPFSLogic.USCode.ConditionAncestry
import IPFSLogic.USCode.ConditionReferences
import IPFSLogic.USCode.ConditionComparison
import IPFSLogic.USCode.ConditionNames
import IPFSLogic.USCode.ConditionIndex
import IPFSLogic.USCode.ConditionInverse
import IPFSLogic.USCode.Pointer
import IPFSLogic.TemporalNorm
import IPFSLogic.Motivation
import IPFSLogic.TemporalRules
import IPFSLogic.ModalRules
import IPFSLogic.Fairness
import IPFSLogic.USCode.FairWorkflow
import IPFSLogic.FrameProgram
import IPFSLogic.Strata
import IPFSLogic.DefaultQuery
import IPFSLogic
import IPFSLogic.USCode.Workflow
import IPFSLogic.Constitution.CheckedFeedback
import IPFSLogic.USCode.DefinitionCoverage
import IPFSLogic.USCode.DefinitionReview
import IPFSLogic.USCode.DefinitionReward
import IPFSLogic.Constitution.ByteJudgment
import IPFSLogic.Constitution.CachePortfolio
import IPFSLogic.Constitution.ClausePortfolio
import IPFSLogic.USCode.DefinitionScopeReward
import IPFSLogic.USCode.DefinitionScopeMeaning
import IPFSLogic.USCode.DefinitionScopeMargin
import IPFSLogic.Constitution.AssemblyTransition
import IPFSLogic.Constitution.CollisionBound
import IPFSLogic.Constitution.CopyCost
import IPFSLogic.Constitution.CopyPortfolio
import IPFSLogic.Constitution.CopyWire
import IPFSLogic.Constitution.SourceCopy
import IPFSLogic.USCode.PassageCoverage
import IPFSLogic.ProvisionProse
import IPFSLogic.USCode.DefinitionComparison
import IPFSLogic.USCode.DefinitionAlternatives
import IPFSLogic.USCode.DefinitionWitness
import IPFSLogic.USCode.DefinitionReplay
import IPFSLogic.USCode.DefinitionPeer
import IPFSLogic.USCode.DefinitionEviction
import IPFSLogic.Constitution.JointCredit
import IPFSLogic.Constitution.EvidenceCredit
import IPFSLogic.Constitution.ElectionLimit
import IPFSLogic.Constitution.IntervalCredit
import IPFSLogic.Constitution.Compensation
import IPFSLogic.Constitution.CompleteCredit
import IPFSLogic.USCode.PassageOccurrencePartition

section VerifyDefinitionSites

/- Synthetic, including non-ASCII offsets. None of the assigned values
   is a finding about an individual or an actual source. -/
set_option autoImplicit false
set_option maxRecDepth 12000
set_option maxHeartbeats 3000000
namespace IPFSLogic.Tests.DefinitionSites
open USCode USCode.Surface USCode.DefinitionSite

def two := w "§ “soil” includes sand or clay; more."
def d : StatuteIndex.Source := ⟨"v1","doc",two⟩
def pos : Passage.Place := ⟨"v1","doc",0,two.length⟩
def atoms : Candidate :=
  ⟨3,.semicolon,false,.includesClass (w "soil") (.literal (w "sand or clay"))⟩
def unionCase : Candidate :=
  ⟨3,.semicolon,false,.includesClass (w "soil") (.eitherOf (w "sand") (w "clay"))⟩
def allRows := DefinitionAnchor.ledger pos two

theorem alternative_order : collect two = [atoms,unionCase] := by decide

theorem mark_preserved : DefinitionAnchor.recoverLocal (DefinitionAnchor.identify pos unionCase) =
    some (w "“soil” includes sand or clay;") := by decide

theorem false_offset : DefinitionAnchor.permits d pos two
    [DefinitionAnchor.identify pos {atoms with start := 2},
     DefinitionAnchor.identify pos unionCase] = false := by decide

theorem no_collapse : DefinitionAnchor.permits d pos two
    [DefinitionAnchor.identify pos unionCase] = false := by decide

theorem no_reordering : DefinitionAnchor.permits d pos two allRows.reverse = false := by decide

theorem spelling : collect (w "“a” shall not include b.") =
    [⟨0,.period,true,.excludesClass (w "a") (.literal (w "b"))⟩] := by decide

theorem open_cue : collect (w "“a” means—\n(A) b; and\n(B) c.") = [] := by decide

theorem no_exclusion_split :
    collect (w "“a” means b or c except d.") =
      [⟨0,.period,false,.equivalent (w "a") (.literal (w "b or c except d"))⟩] := by decide

theorem no_extra_spaces : collect (w "“a” means  b.") = [] := by decide

theorem bad_prefix : collect (255 :: w "“a” means b.") = [] := by decide

def direct := DefinitionCycle.exactRow atoms
def other := DefinitionCycle.exactRow unionCase

theorem cycle : DefinitionCycle.preserve d pos two allRows [direct,other] = true := by decide

theorem missing : DefinitionCycle.total (collect two) [direct] = 5 := by decide

theorem spoof : DefinitionCycle.total (collect two)
    [{direct with result := {direct.result with term := other.result.term}},other] = 1 := by decide

theorem wrong_cycle : DefinitionCycle.total (collect two)
    [direct,{other with result := {other.result with viaTerm := some []}}] = 1 := by decide

theorem no_empty_gain :
    DefinitionCycle.preserve ⟨"v","p",w "A."⟩ ⟨"v","p",0,2⟩ (w "A.") [] [] = false := by decide

def query (u : Candidate) : DefinitionMemory.Context :=
  ⟨pos,two,[⟨u,0,0,0,some true⟩],0⟩
def live := DefinitionRevision.start [some true]
def run (b : DefinitionMemory.Context) (a : DefinitionRevision.State) :=
  (DefinitionMemory.issue d (query atoms) live 4).bind (DefinitionMemory.lookup d b a)

theorem required_result : run (query atoms) live = some .required := by decide

theorem another_hypothesis : run (query unionCase) live = none := by decide

theorem edition_changed :
    run {query atoms with place := {pos with edition := "v2"}} live = none := by decide

theorem active_changed : run (query atoms) (DefinitionRevision.start [none]) = none := by decide

theorem stale_number : run (query atoms) {live with revision := 1} = none := by decide

theorem wrong_reading :
    (DefinitionMemory.issue d (query {atoms with start := 2}) live 4).isSome = false := by decide

end IPFSLogic.Tests.DefinitionSites

#print axioms IPFSLogic.Tests.DefinitionSites.alternative_order
#print axioms IPFSLogic.Tests.DefinitionSites.mark_preserved
#print axioms IPFSLogic.Tests.DefinitionSites.false_offset
#print axioms IPFSLogic.Tests.DefinitionSites.no_collapse
#print axioms IPFSLogic.Tests.DefinitionSites.no_reordering
#print axioms IPFSLogic.Tests.DefinitionSites.spelling
#print axioms IPFSLogic.Tests.DefinitionSites.open_cue
#print axioms IPFSLogic.Tests.DefinitionSites.no_exclusion_split
#print axioms IPFSLogic.Tests.DefinitionSites.no_extra_spaces
#print axioms IPFSLogic.Tests.DefinitionSites.bad_prefix
#print axioms IPFSLogic.Tests.DefinitionSites.cycle
#print axioms IPFSLogic.Tests.DefinitionSites.missing
#print axioms IPFSLogic.Tests.DefinitionSites.spoof
#print axioms IPFSLogic.Tests.DefinitionSites.wrong_cycle
#print axioms IPFSLogic.Tests.DefinitionSites.no_empty_gain
#print axioms IPFSLogic.Tests.DefinitionSites.required_result
#print axioms IPFSLogic.Tests.DefinitionSites.another_hypothesis
#print axioms IPFSLogic.Tests.DefinitionSites.edition_changed
#print axioms IPFSLogic.Tests.DefinitionSites.active_changed
#print axioms IPFSLogic.Tests.DefinitionSites.stale_number
#print axioms IPFSLogic.Tests.DefinitionSites.wrong_reading

set_option autoImplicit false
set_option maxRecDepth 12000
set_option maxHeartbeats 3000000
namespace IPFSLogic.Tests.DefinitionLists
open USCode USCode.Surface USCode.DefinitionList

def pair : Row := ⟨⟨.equivalent,false,w "stone",[],.dash⟩,
  [⟨w "A",w "basalt",.joint⟩,⟨w "B",w "pumice",.stop⟩]⟩
def sample := w "“stone” means—\n(A) basalt; and\n(B) pumice."

theorem simple : forward sample = some pair := by decide

theorem wire : encode pair = w "E0D\tstone\t\tA\ta\tbasalt\tB\ts\tpumice" := by decide

theorem full_ledger : find (w "† " ++ sample) = [⟨4,pair⟩] := by decide

theorem source_free : inverse (encode pair) = some sample := by decide

theorem literal : DefinitionUnfold.speak (DefinitionAssembly.lower .undivided pair) =
    some sample := by decide

theorem conjunction : DefinitionUnfold.speak (DefinitionAssembly.lower .conjunctive pair) =
    some sample := by decide

theorem alternative : DefinitionUnfold.speak (DefinitionAssembly.lower .disjunctive pair) =
    some sample := by decide

theorem distinct : DefinitionAssembly.lower .conjunctive pair ≠
    DefinitionAssembly.lower .disjunctive pair := by
  intro h
  cases (DefinitionUnfold.identifies h).1

theorem colon : forward (w "“a” shall include any of the following:\n(1) b; or\n(2) c.") =
    some ⟨⟨.inclusion,true,w "a",w " any of the following",.colon⟩,
      [⟨w "1",w "b",.choice⟩,⟨w "2",w "c",.stop⟩]⟩ := by decide

theorem negative :
    ((forward (w "“x” does not include—\n(a) X;\n(b) Y; or\n(c) Z.")).map
      (fun z => z.stem.kind)) = some .exclusion := by decide

theorem duplicate_marker : forward (w "“a” means—\n(A) b;\n(A) c.") = none := by decide

theorem no_stop : forward (w "“a” includes—\n(a) b;\n(b) c;") = none := by decide

theorem partial_list : forward (w "“a” means—\n(a) b.") = none := by decide

theorem inner_modal : forward (w "“x” means—\n(A) b;\n(B) c must pay.") = none := by decide

theorem unsplit : forward (w "“a” means—\n(A) b; and\n(B) c;\n(C) d.") = none := by decide

theorem no_skipping : forward (w "“a” means—\n(A) b;\nnotes\n(B) c.") = none := by decide

theorem after_stop : forward (sample ++ w "\nMore.") = none := by decide

theorem no_bad_tag : read (w "E0Z\tstone\t\tA\ta\tbasalt\tB\ts\tpumice") = none := by decide

def nested := w "“k” means port; any of the following—\n(1) red; or\n(2) gray."

theorem both_scales : (DefinitionBook.plans nested).length = 4 := by decide

theorem same_start : (DefinitionBook.plans nested).map DefinitionBook.start =
    [0,0,0,0] := by decide

theorem all_words :
    ((DefinitionBook.plans nested).map DefinitionBook.translate).map DefinitionBook.restore =
      [some (w "“k” means port;"),some nested,some nested,some nested] := by decide

theorem all_views : ((DefinitionBook.plans sample).map DefinitionBook.translate).map
    DefinitionBook.read = (DefinitionBook.plans sample).map some := by decide

theorem ambiguity : (DefinitionBook.plans (w "“a” means b and c.")).length = 2 := by decide

end IPFSLogic.Tests.DefinitionLists

#print axioms IPFSLogic.Tests.DefinitionLists.simple
#print axioms IPFSLogic.Tests.DefinitionLists.wire
#print axioms IPFSLogic.Tests.DefinitionLists.full_ledger
#print axioms IPFSLogic.Tests.DefinitionLists.source_free
#print axioms IPFSLogic.Tests.DefinitionLists.literal
#print axioms IPFSLogic.Tests.DefinitionLists.conjunction
#print axioms IPFSLogic.Tests.DefinitionLists.alternative
#print axioms IPFSLogic.Tests.DefinitionLists.distinct
#print axioms IPFSLogic.Tests.DefinitionLists.colon
#print axioms IPFSLogic.Tests.DefinitionLists.negative
#print axioms IPFSLogic.Tests.DefinitionLists.duplicate_marker
#print axioms IPFSLogic.Tests.DefinitionLists.no_stop
#print axioms IPFSLogic.Tests.DefinitionLists.partial_list
#print axioms IPFSLogic.Tests.DefinitionLists.inner_modal
#print axioms IPFSLogic.Tests.DefinitionLists.unsplit
#print axioms IPFSLogic.Tests.DefinitionLists.no_skipping
#print axioms IPFSLogic.Tests.DefinitionLists.after_stop
#print axioms IPFSLogic.Tests.DefinitionLists.no_bad_tag
#print axioms IPFSLogic.Tests.DefinitionLists.both_scales
#print axioms IPFSLogic.Tests.DefinitionLists.same_start
#print axioms IPFSLogic.Tests.DefinitionLists.all_words
#print axioms IPFSLogic.Tests.DefinitionLists.all_views
#print axioms IPFSLogic.Tests.DefinitionLists.ambiguity
end VerifyDefinitionSites

section VerifyDefinitionPolicy

/- Small synthetic reports. Equality of reconstructed text doesn't make
   different readings interchangeable, even at the same position. -/
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 16000
namespace IPFSLogic.Tests.DefinitionPolicy
open USCode USCode.Surface USCode.DefinitionBook USCode.DefinitionTicket
open USCode.DefinitionBody USCode.DefinitionCase
open PremiseReport GateReplay

def src := w "“a” means b or c."
def record : StatuteIndex.Source := ⟨"v1","d",src⟩
def place : Passage.Place := ⟨"v1","d",0,src.length⟩
def atom : Goal := .simple ⟨0,.period,false,.equivalent (w "a") (.literal (w "b or c"))⟩
def choice : Goal := .simple ⟨0,.period,false,.equivalent (w "a") (.eitherOf (w "b") (w "c"))⟩
def lines := [reference atom,reference choice]
def context : At := ⟨⟨place,src,choice⟩,1,2,3,4⟩
def positive : Answer := ask context (ReportTable.index 0) true
def negative : Answer := ask context (ReportTable.index 0) false
def other : Answer := ask context (ReportTable.index 1) false
def branch := GateProof.Path.left .leaf
def task := ticket context [positive] true
def store : Cached UnitAt := ⟨task,branch⟩
def cold : Reply := ⟨lines,GateDispatch.submit task none branch⟩
def hot : Reply := ⟨lines,GateDispatch.submit task (some store) branch⟩
def pay (key : Option (Cached UnitAt)) (r : Reply) := score record context [positive] true key r
def ratio (r : Reply) := (pay none r).map fun z => (z.numerator,z.denominator)

theorem both_rows : plans src = [atom,choice] := by decide

theorem ordered_arms : (shape choice).labels = [.localTerm (w "b"),.localTerm (w "c")] := by decide

theorem transparent : DefinitionWire.encode choice = w "S.0equivalent \"a\" (eitherOf \"b\" \"c\")" := by decide

theorem inverse : DefinitionWire.inverse (DefinitionWire.encode choice) = some src := by decide

theorem wrong_terminal : DefinitionWire.inverse (w "S:0equivalent \"a\" (eitherOf \"b\" \"c\")") =
    none := by decide

theorem reject_shortened : loss (plans src) [reference choice] ≠ 0 := by decide

theorem expanded : loss (plans src) (lines ++ [reference atom]) = 5 := by decide

theorem switched : loss (plans src) lines.reverse ≠ 0 := by decide

theorem address : distance atom {reference atom with atByte := 1} = 1 := by decide

theorem bridge_only : distance atom {reference atom with viaProse := []} = 1 := by decide

theorem yes : GateAdaptive.select context [positive] (gate (shape choice)) =
    .prove true branch := by decide

theorem unresolved : GateAdaptive.select context [negative] (gate (shape choice)) = .wait := by decide

theorem either_negative : GateAdaptive.select context [negative,other] (gate (shape choice)) =
    .prove false (.pair .leaf .leaf) := by decide

theorem contradiction : GateAdaptive.select context [positive,negative] (gate (shape choice)) =
    .warn := by decide

theorem positive_inclusion : conclusion .inclusion true = some true := by decide

theorem exclusion : conclusion .exclusion true = some false := by decide

theorem no_converse : conclusion .inclusion false = none ∧ conclusion .exclusion false = none := by decide

theorem negative_equivalence : conclusion .equivalent false = some false := by decide

theorem valid_cold : (pay none cold).isSome = true := by decide

theorem valid_hit : (pay (some store) hot).isSome = true := by decide

theorem conflict : (score record context [positive,negative] true none cold).isNone = true := by decide

theorem no_second_reading : (pay none {cold with lines := [reference atom]}).isNone = true := by decide

theorem stale : (pay (some {store with task := {task with point := {context with review := 5}}})
    hot).isNone = true := by decide

theorem different_reading : (pay (some {store with task := {task with point :=
    {context with source := {context.source with goal := atom}}}}) hot).isNone = true := by decide

theorem old_edition : (score ⟨"v2","d",src⟩ context [positive] true none cold).isNone = true := by decide

theorem missing_cache : (pay none hot).isNone = true := by decide

theorem wrong_path : (pay (some {store with path := .right .leaf}) hot).isNone = true := by decide

def bill := GateCredit.size task.reference

theorem shortest : ratio cold = some (4*bill,4*bill) := by decide

theorem proof_fee : ratio {cold with proof := {cold.proof with more := [cold.proof.first]}} =
    some (4*bill,6*bill) := by decide

theorem clause_fee : ratio {cold with proof := {cold.proof with copies := [task.reference]}} =
    some (4*bill,6*bill) := by decide

def listCode := w "DI1D\tx\t\t1\to\ty\t2\ts\tz"
theorem list_inverse : DefinitionWire.inverse listCode =
    some (w "“x” shall include—\n(1) y; or\n(2) z.") := by decide

theorem broken_list : DefinitionWire.inverse (w "DI1D\tx\t\t1\to\ty\t2") = none := by decide

end IPFSLogic.Tests.DefinitionPolicy

#print axioms IPFSLogic.Tests.DefinitionPolicy.both_rows
#print axioms IPFSLogic.Tests.DefinitionPolicy.ordered_arms
#print axioms IPFSLogic.Tests.DefinitionPolicy.transparent
#print axioms IPFSLogic.Tests.DefinitionPolicy.inverse
#print axioms IPFSLogic.Tests.DefinitionPolicy.wrong_terminal
#print axioms IPFSLogic.Tests.DefinitionPolicy.reject_shortened
#print axioms IPFSLogic.Tests.DefinitionPolicy.expanded
#print axioms IPFSLogic.Tests.DefinitionPolicy.switched
#print axioms IPFSLogic.Tests.DefinitionPolicy.address
#print axioms IPFSLogic.Tests.DefinitionPolicy.bridge_only
#print axioms IPFSLogic.Tests.DefinitionPolicy.yes
#print axioms IPFSLogic.Tests.DefinitionPolicy.unresolved
#print axioms IPFSLogic.Tests.DefinitionPolicy.either_negative
#print axioms IPFSLogic.Tests.DefinitionPolicy.contradiction
#print axioms IPFSLogic.Tests.DefinitionPolicy.positive_inclusion
#print axioms IPFSLogic.Tests.DefinitionPolicy.exclusion
#print axioms IPFSLogic.Tests.DefinitionPolicy.no_converse
#print axioms IPFSLogic.Tests.DefinitionPolicy.negative_equivalence
#print axioms IPFSLogic.Tests.DefinitionPolicy.valid_cold
#print axioms IPFSLogic.Tests.DefinitionPolicy.valid_hit
#print axioms IPFSLogic.Tests.DefinitionPolicy.conflict
#print axioms IPFSLogic.Tests.DefinitionPolicy.no_second_reading
#print axioms IPFSLogic.Tests.DefinitionPolicy.stale
#print axioms IPFSLogic.Tests.DefinitionPolicy.different_reading
#print axioms IPFSLogic.Tests.DefinitionPolicy.old_edition
#print axioms IPFSLogic.Tests.DefinitionPolicy.missing_cache
#print axioms IPFSLogic.Tests.DefinitionPolicy.wrong_path
#print axioms IPFSLogic.Tests.DefinitionPolicy.shortest
#print axioms IPFSLogic.Tests.DefinitionPolicy.proof_fee
#print axioms IPFSLogic.Tests.DefinitionPolicy.clause_fee
#print axioms IPFSLogic.Tests.DefinitionPolicy.list_inverse
#print axioms IPFSLogic.Tests.DefinitionPolicy.broken_list
end VerifyDefinitionPolicy

section VerifyProofPolicy

/- Schematic signed observations. The cutoff is a property of this
   particular program, not a proposed limit on statutory reasoning. -/
set_option autoImplicit false
set_option maxRecDepth 15000
set_option maxHeartbeats 15000000
namespace IPFSLogic.Tests.ProofPolicy
open Conditions GateProof GateDecision PremiseReport GateDispatch GateReplay GateCredit

def key : Point Nat := ⟨10,20,30,40,50⟩
def a := ask key (Probe.fact "Assigned") true
def b := ask key (Probe.fact "Revoked") false
def assignment := positive "Assigned"
def revocation := positive "Revoked"
def trigger := assignment.except revocation
def both : Path := .pair .leaf (.flip .leaf)
def agreement := [a,b]
def stale := ask {key with review := 49} (Probe.fact "Revoked") false
def refusal := ask key (Probe.fact "Revoked") true
def pivot : Gate := .either trigger assignment
def tied : Gate := .either assignment (positive "Backup")
def equal := ask key (Probe.fact "Backup") true
def shadow := assignment.except assignment

theorem unknown : elect key [a] trigger = .wait := by decide
theorem stale_miss : elect key [a,stale] trigger = .wait := by decide
theorem negative : elect key [refusal] trigger = .prove false (.right (.flip .leaf)) := by decide
theorem supported_path : elect key agreement trigger = .prove true both := by decide
theorem blocked : elect key [a,b,refusal] pivot = .warn := by decide
theorem minimum : elect key agreement pivot = .prove true (.right .leaf) := by decide
theorem left_tie : elect key [a,equal] tied = .prove true (.left .leaf) := by decide
theorem already_false : elect key [a] shadow = .prove false (.right (.flip .leaf)) := by decide
theorem distinct_world :
    elect {key with world := 31} agreement trigger = .wait := by decide
theorem shifted_time :
    elect {key with instant := 41} agreement trigger = .wait := by decide
theorem opposing : GatePenalty.faults (GateReports.read key [refusal])
    trigger true both = 2 := by decide
theorem unvalued : GatePenalty.faults (GateReports.read key [a,b,refusal])
    trigger true both = 1 := by decide
theorem illegal_arm : GatePenalty.faults (GateReports.read key agreement)
    trigger true (.left .leaf) = 1 := by decide
theorem forbidden_skip :
    GateReports.accepts key agreement trigger true (.left .leaf) = false := by decide
theorem clean : GateBallot.bill (GateReports.read key agreement) trigger true both = 4 := by decide
theorem right_cost : GateBallot.bill (GateReports.read key agreement) pivot true (.right .leaf) = 2 := by decide
theorem votes : GateChampion.alerts key [a,b,refusal] pivot = 1 := by decide
theorem repeated_only : elect key [a,a,b] trigger = .prove true both := by decide
theorem candidates :
    GateMenu.paths pivot true = [.left both,.right .leaf] := by decide

def test := (⟨key,agreement,trigger,true,⟨[3,4],[1,2]⟩⟩ : GateReplay.Task Nat)
def prior : Cached Nat := ⟨{test with point := {key with review := 49}},both⟩
def wrong : Cached Nat := ⟨test,.leaf⟩
def valid : Cached Nat := ⟨test,both⟩
def partialPair := {test with reference := {test.reference with inverse := []}}

theorem replay_current : plan test (some valid) both = .load := by decide
theorem bad_proof : plan test (some wrong) both = .derive both := by decide
theorem stale_proof : plan test (some prior) both = .derive both := by decide
theorem empty_cache : plan test none both = .derive both := by decide
theorem wrong_source : plan {test with point := {key with source := 11}} (some valid) both =
    .derive both := by decide
theorem wrong_text : plan {test with reference := ⟨[3],[1,2]⟩} (some valid) both =
    .derive both := by decide
theorem flat :
    cost (submit test none both) = baseline test none :=
  priced (p := both) supported_path
theorem warm :
    cost (submit test (some valid) both) = baseline test (some valid) :=
  priced (p := both) supported_path
theorem omitted : award partialPair none (submit partialPair none both) = none := by decide
theorem not_determined : plan test (some valid) both = .load ∧
    success partialPair (some valid) (submit partialPair (some valid) both) = false := by decide

def negateN : Nat → Gate
  | 0 => assignment
  | n+1 => .opposite (negateN n)
def flipN : Nat → Path
  | 0 => .leaf
  | n+1 => .flip (flipN n)

theorem within : elect key [a] (negateN 14) = .prove true (flipN 14) := by decide
theorem boundary : elect key [a] (negateN 15) = .wait := by decide
theorem threshold_loss :
    GateReports.accepts key [a] (negateN 15) false (flipN 15) = true := by decide
theorem beyond : elect key [a] (negateN 16) = .wait := by decide
theorem across : elect key [a,SignedEvidence.opposite a] (negateN 16) = .warn := by decide

end IPFSLogic.Tests.ProofPolicy

#print axioms IPFSLogic.Tests.ProofPolicy.unknown
#print axioms IPFSLogic.Tests.ProofPolicy.stale_miss
#print axioms IPFSLogic.Tests.ProofPolicy.negative
#print axioms IPFSLogic.Tests.ProofPolicy.supported_path
#print axioms IPFSLogic.Tests.ProofPolicy.blocked
#print axioms IPFSLogic.Tests.ProofPolicy.minimum
#print axioms IPFSLogic.Tests.ProofPolicy.left_tie
#print axioms IPFSLogic.Tests.ProofPolicy.already_false
#print axioms IPFSLogic.Tests.ProofPolicy.distinct_world
#print axioms IPFSLogic.Tests.ProofPolicy.shifted_time
#print axioms IPFSLogic.Tests.ProofPolicy.opposing
#print axioms IPFSLogic.Tests.ProofPolicy.unvalued
#print axioms IPFSLogic.Tests.ProofPolicy.illegal_arm
#print axioms IPFSLogic.Tests.ProofPolicy.forbidden_skip
#print axioms IPFSLogic.Tests.ProofPolicy.clean
#print axioms IPFSLogic.Tests.ProofPolicy.right_cost
#print axioms IPFSLogic.Tests.ProofPolicy.votes
#print axioms IPFSLogic.Tests.ProofPolicy.repeated_only
#print axioms IPFSLogic.Tests.ProofPolicy.candidates
#print axioms IPFSLogic.Tests.ProofPolicy.replay_current
#print axioms IPFSLogic.Tests.ProofPolicy.bad_proof
#print axioms IPFSLogic.Tests.ProofPolicy.stale_proof
#print axioms IPFSLogic.Tests.ProofPolicy.empty_cache
#print axioms IPFSLogic.Tests.ProofPolicy.wrong_source
#print axioms IPFSLogic.Tests.ProofPolicy.wrong_text
#print axioms IPFSLogic.Tests.ProofPolicy.flat
#print axioms IPFSLogic.Tests.ProofPolicy.warm
#print axioms IPFSLogic.Tests.ProofPolicy.omitted
#print axioms IPFSLogic.Tests.ProofPolicy.not_determined
#print axioms IPFSLogic.Tests.ProofPolicy.within
#print axioms IPFSLogic.Tests.ProofPolicy.boundary
#print axioms IPFSLogic.Tests.ProofPolicy.threshold_loss
#print axioms IPFSLogic.Tests.ProofPolicy.beyond
#print axioms IPFSLogic.Tests.ProofPolicy.across
end VerifyProofPolicy

section VerifyEvidenceSelection

/- Long chains and joint requirements are deliberate counterexamples
   to a fixed wait margin. These facts are schematic test observations. -/
set_option autoImplicit false
set_option maxRecDepth 15000
set_option maxHeartbeats 15000000
namespace IPFSLogic.Tests.EvidenceSelection.FullDecision
open Conditions GateProof PremiseReport GateExtent GateDispatch GateReplay GateCredit

def key : Point Nat := ⟨10,20,30,40,50⟩
def a := ask key (Probe.fact "Assigned") true
def b := ask key (Probe.fact "Revoked") false
def refusal := ask key (Probe.fact "Revoked") true
def assignment := positive "Assigned"
def revoked := positive "Revoked"
def nest : Nat → Gate
  | 0 => assignment
  | n+1 => .opposite (nest n)
def flips : Nat → Path
  | 0 => .leaf
  | n+1 => .flip (flips n)
def localAnswer (n : Nat) := GateAdaptive.select key [a] (nest n)
def job := (⟨key,[a],nest 15,false,⟨[3],[1,2]⟩⟩ : GateReplay.Task Nat)
def stored : Cached Nat := ⟨job,flips 15⟩
def earlier : Cached Nat := ⟨{job with point := {key with review := 49}},flips 15⟩
def wrong : Cached Nat := ⟨job,flips 14⟩
def compound : Gate := .both (nest 10) (nest 8)
def route : Path := .pair (flips 10) (flips 8)
def branch : Gate := .either compound (.opposite revoked)

theorem short_test : excess (nest 14) = 0 := by decide
theorem equal_test : excess (nest 15) = 1 := by decide
theorem over_test : excess (nest 16) = 2 := by decide
theorem old_boundary : GateDecision.elect key [a] (nest 15) = .wait := by decide
theorem before : localAnswer 14 = .prove true (flips 14) := by decide
theorem at_margin : localAnswer 15 = .prove false (flips 15) := by decide
theorem over : localAnswer 16 = .prove true (flips 16) := by decide
theorem long : localAnswer 47 = .prove false (flips 47) := by decide
theorem full : GateAdaptive.select key [a] compound = .prove true route := by decide
theorem bodies : steps route = 21 ∧ nodes compound = 21 := by decide
theorem no_skipping : GateReports.accepts key [a] compound true (.left (flips 10)) = false := by decide
theorem unknown : GateAdaptive.select key [] (nest 15) = .wait := by decide
theorem shortcut : GateAdaptive.select key [a,b] branch =
    .prove true (.right (.flip .leaf)) := by decide
theorem fallback : GateAdaptive.select key [a] branch =
    .prove true (.left route) := by decide
theorem contrary : GateAdaptive.select key [a,b,refusal] branch = .warn := by decide
theorem tie : GateAdaptive.select key [a] (.either (nest 16) (nest 16)) =
    .prove true (.left (flips 16)) := by decide
theorem margin : GatePriority.propose (GateReports.read key [a]) (nest 15) false (flips 15) =
    ⟨33,16⟩ := by decide
theorem charge : GatePriority.propose (GateReports.read key []) (nest 15) false (flips 15) =
    ⟨33,65⟩ := by decide
theorem adjusted_flag : GatePriority.warning (nest 15) 1 = ⟨49,0⟩ := by decide
theorem load : plan job (some stored) (flips 15) = .load := by decide
theorem regenerate : plan job (some earlier) (flips 15) = .derive (flips 15) := by decide
theorem bad_cache : plan job (some wrong) (flips 15) = .derive (flips 15) := by decide
theorem omission : success job none {submit job none (flips 15) with answer := ⟨[3],[]⟩} =
    false := by decide
theorem paid_long : award job none (submit job none (flips 15)) =
    some (USCode.Reward.compact (baseline job none) (baseline job none)) :=
  (GateRepair.full_price (t := job) (p := flips 15) (c := none) at_margin).mpr (by decide)

end IPFSLogic.Tests.EvidenceSelection.FullDecision

/- An invented clause. Both observed facts and all identities here
   are artificial. The test does not create a reading of a real text. -/
set_option autoImplicit false
set_option maxRecDepth 24000
set_option maxHeartbeats 22500000
namespace IPFSLogic.Tests.EvidenceSelection.ClauseDecision
open USCode USCode.Surface USCode.ClauseTape USCode.ClauseSites USCode.ClauseScope
open USCode.ClauseEvidence USCode.ClausePaths USCode.ClausePay PremiseReport GateProof
open GateReplay GateDispatch GateCredit

def atIf : Site := ⟨0,0,.word ⟨.antecedent,0,true,w "If"⟩⟩
def atUnless : Site := ⟨2,17,.word ⟨.exception,1,false,w "unless"⟩⟩
def body : Plan :=
  ⟨[⟨[],atIf.sign⟩,⟨w " A, B ",.modal ⟨.may,false⟩⟩,⟨w " file ",atUnless.sign⟩],w " C."⟩
def here : Passage.Place := ⟨"example","two",0,26⟩
def text := w "If A, B may file unless C."
def doc : StatuteIndex.Source := ⟨"example","two",text⟩
def readAs : Candidate :=
  ⟨⟨here,body,⟨1,8,.modal ⟨.may,false⟩⟩⟩,⟨false,.permission⟩⟩
def p : Subject := ⟨readAs,7,8,23,1⟩
def base : List Answer :=
  [ask p Test.applicability true,ask p Test.bearer true,issue p true atIf]
def allFour := base ++ [issue p false atUnless]
def stopped := base ++ [issue p true atUnless]
def adverse := issue p true atUnless :: allFour
def forwardProof : Path := .pair .leaf (.pair .leaf (.pair .leaf .leaf))
def backProof : Path := .right (.right (.right .leaf))
def job := target p allFour true
def yes : Reply := propose p allFour true none forwardProof
def no : Reply := propose p stopped false none backProof
def entry : Cached Snapshot := ⟨job,forwardProof⟩
def sameBits := target p (allFour ++ allFour) true

theorem expected : requirements p = allFour := rfl
theorem order : ReportProjection.originals (requests p) = allFour := ReportProjection.ordered 0 (requirements p)
theorem yes_branch : decideAt p allFour = some (.prove true forwardProof) := by decide
theorem no_branch : decideAt p stopped = some (.prove false backProof) := by decide
theorem missing : decideAt p base = some .wait := by decide
theorem contradiction : decideAt p adverse = some .warn := by decide
theorem shifted : decideAt {p with review := 2} allFour = some .wait := by decide
theorem empty : decideAt p [] = some .wait := by decide
theorem same : decideAt p (allFour ++ allFour) = some (.prove true forwardProof) := by decide
theorem bound : steps forwardProof = 7 := (exact_size yes_branch)
theorem unrelated : decideAt p (issue p true {atUnless with start := 11} :: base) = some .wait :=
  by decide
theorem bypass : ReportDecision.inspect (coordinate p base) base (requests p)
    (answers p allFour) = none := by decide
theorem forged : ReportDecision.inspect (coordinate p base) base (requests p)
    (ReportProjection.table (coordinate p base) allFour (requests p)) = none := by decide
theorem conflict_erasure : ReportDecision.inspect (coordinate p adverse) adverse (requests p)
    (ReportProjection.table (coordinate p adverse) allFour (requests p)) = none := by decide
theorem cached : plan job (some entry) forwardProof = .load := by decide
theorem duplicated : plan sameBits (some entry) forwardProof = .derive forwardProof := by decide
theorem stale : plan (target {p with review := 2} allFour true) (some entry) forwardProof =
    .derive forwardProof := by decide
theorem changed_goal : plan (target p allFour false) (some entry) forwardProof =
    .derive forwardProof := by decide
theorem invalid_entry : plan job (some ⟨job,.leaf⟩) forwardProof = .derive forwardProof := by decide
theorem changed_branch : ready doc here text p allFour
    {yes with reading := {readAs with reading := ⟨false,.prohibition⟩}} = false := by decide
theorem wrong_edition : ready {doc with edition := "earlier"} here text p allFour yes = false :=
  by decide
theorem no_inverse : success job none {yes.proof with answer := {job.reference with inverse := []}} =
    false := by decide
theorem wrong_proof : success job none {yes.proof with first := .derive .leaf} = false := by decide
theorem exact_text : job.reference.inverse = text := by decide
theorem repeated_clause : (cost yes.proof).clause <
    (cost {yes.proof with copies := [job.reference]}).clause := by decide
theorem repeated_path : (cost yes.proof).proof <
    (cost {yes.proof with more := [.derive forwardProof]}).proof := by decide
theorem counter_with_gaps : decideAt p (issue p true atUnless :: []) = some (.prove false backProof) := by decide

theorem shared : aligned p (allFour ++ allFour) = true := ClauseTotal.aligned_table _ _
theorem positive_spec : check p allFour = .supported :=
  ClauseTotal.positive_path.mp ⟨_,yes_branch⟩
theorem counter_spec : ∃ a, check p stopped = .counter a :=
  ClauseTotal.negative_path.mp ⟨_,no_branch⟩
theorem unknown_spec : ∃ a, check p base = .pending a :=
  ClauseTotal.unknown.mp missing
theorem conflict_spec : ∃ a, check p adverse = .conflict a :=
  ClauseTotal.conflict.mp contradiction
theorem no_positive_invoice (cache : Option (Cached Snapshot)) :
    ¬ ClauseTotal.Full doc here text p stopped true cache := by
  intro quote
  obtain ⟨_,failure⟩ := counter_spec
  have ok := (ClauseTotal.support.mp quote).2
  rw [failure] at ok
  cases ok
theorem price_if_bound (h : p.source ∈ present doc here text) :
    ClauseTotal.Full doc here text p allFour true none :=
  ClauseTotal.support.mpr ⟨h,positive_spec⟩
theorem counter_if_bound (h : p.source ∈ present doc here text) :
    ClauseTotal.Full doc here text p stopped false none :=
  ClauseTotal.counter.mpr ⟨h,counter_spec⟩

end IPFSLogic.Tests.EvidenceSelection.ClauseDecision

#print axioms IPFSLogic.Tests.EvidenceSelection.FullDecision.short_test
#print axioms IPFSLogic.Tests.EvidenceSelection.FullDecision.equal_test
#print axioms IPFSLogic.Tests.EvidenceSelection.FullDecision.over_test
#print axioms IPFSLogic.Tests.EvidenceSelection.FullDecision.old_boundary
#print axioms IPFSLogic.Tests.EvidenceSelection.FullDecision.before
#print axioms IPFSLogic.Tests.EvidenceSelection.FullDecision.at_margin
#print axioms IPFSLogic.Tests.EvidenceSelection.FullDecision.over
#print axioms IPFSLogic.Tests.EvidenceSelection.FullDecision.long
#print axioms IPFSLogic.Tests.EvidenceSelection.FullDecision.full
#print axioms IPFSLogic.Tests.EvidenceSelection.FullDecision.bodies
#print axioms IPFSLogic.Tests.EvidenceSelection.FullDecision.no_skipping
#print axioms IPFSLogic.Tests.EvidenceSelection.FullDecision.unknown
#print axioms IPFSLogic.Tests.EvidenceSelection.FullDecision.shortcut
#print axioms IPFSLogic.Tests.EvidenceSelection.FullDecision.fallback
#print axioms IPFSLogic.Tests.EvidenceSelection.FullDecision.contrary
#print axioms IPFSLogic.Tests.EvidenceSelection.FullDecision.tie
#print axioms IPFSLogic.Tests.EvidenceSelection.FullDecision.margin
#print axioms IPFSLogic.Tests.EvidenceSelection.FullDecision.charge
#print axioms IPFSLogic.Tests.EvidenceSelection.FullDecision.adjusted_flag
#print axioms IPFSLogic.Tests.EvidenceSelection.FullDecision.load
#print axioms IPFSLogic.Tests.EvidenceSelection.FullDecision.regenerate
#print axioms IPFSLogic.Tests.EvidenceSelection.FullDecision.bad_cache
#print axioms IPFSLogic.Tests.EvidenceSelection.FullDecision.omission
#print axioms IPFSLogic.Tests.EvidenceSelection.FullDecision.paid_long
#print axioms IPFSLogic.Tests.EvidenceSelection.ClauseDecision.expected
#print axioms IPFSLogic.Tests.EvidenceSelection.ClauseDecision.order
#print axioms IPFSLogic.Tests.EvidenceSelection.ClauseDecision.yes_branch
#print axioms IPFSLogic.Tests.EvidenceSelection.ClauseDecision.no_branch
#print axioms IPFSLogic.Tests.EvidenceSelection.ClauseDecision.missing
#print axioms IPFSLogic.Tests.EvidenceSelection.ClauseDecision.contradiction
#print axioms IPFSLogic.Tests.EvidenceSelection.ClauseDecision.shifted
#print axioms IPFSLogic.Tests.EvidenceSelection.ClauseDecision.empty
#print axioms IPFSLogic.Tests.EvidenceSelection.ClauseDecision.same
#print axioms IPFSLogic.Tests.EvidenceSelection.ClauseDecision.bound
#print axioms IPFSLogic.Tests.EvidenceSelection.ClauseDecision.unrelated
#print axioms IPFSLogic.Tests.EvidenceSelection.ClauseDecision.bypass
#print axioms IPFSLogic.Tests.EvidenceSelection.ClauseDecision.forged
#print axioms IPFSLogic.Tests.EvidenceSelection.ClauseDecision.conflict_erasure
#print axioms IPFSLogic.Tests.EvidenceSelection.ClauseDecision.cached
#print axioms IPFSLogic.Tests.EvidenceSelection.ClauseDecision.duplicated
#print axioms IPFSLogic.Tests.EvidenceSelection.ClauseDecision.stale
#print axioms IPFSLogic.Tests.EvidenceSelection.ClauseDecision.changed_goal
#print axioms IPFSLogic.Tests.EvidenceSelection.ClauseDecision.invalid_entry
#print axioms IPFSLogic.Tests.EvidenceSelection.ClauseDecision.changed_branch
#print axioms IPFSLogic.Tests.EvidenceSelection.ClauseDecision.wrong_edition
#print axioms IPFSLogic.Tests.EvidenceSelection.ClauseDecision.no_inverse
#print axioms IPFSLogic.Tests.EvidenceSelection.ClauseDecision.wrong_proof
#print axioms IPFSLogic.Tests.EvidenceSelection.ClauseDecision.exact_text
#print axioms IPFSLogic.Tests.EvidenceSelection.ClauseDecision.repeated_clause
#print axioms IPFSLogic.Tests.EvidenceSelection.ClauseDecision.repeated_path
#print axioms IPFSLogic.Tests.EvidenceSelection.ClauseDecision.counter_with_gaps
#print axioms IPFSLogic.Tests.EvidenceSelection.ClauseDecision.shared
#print axioms IPFSLogic.Tests.EvidenceSelection.ClauseDecision.positive_spec
#print axioms IPFSLogic.Tests.EvidenceSelection.ClauseDecision.counter_spec
#print axioms IPFSLogic.Tests.EvidenceSelection.ClauseDecision.unknown_spec
#print axioms IPFSLogic.Tests.EvidenceSelection.ClauseDecision.conflict_spec
#print axioms IPFSLogic.Tests.EvidenceSelection.ClauseDecision.no_positive_invoice
#print axioms IPFSLogic.Tests.EvidenceSelection.ClauseDecision.price_if_bound
#print axioms IPFSLogic.Tests.EvidenceSelection.ClauseDecision.counter_if_bound
end VerifyEvidenceSelection

section VerifySignedGate

/- All cases here are schematic. They do not populate a legal record. -/
set_option autoImplicit false
set_option maxRecDepth 4096
set_option maxHeartbeats 5000000
namespace IPFSLogic.Tests.SignedGate
open Conditions GateProof GateReports SignedEvidence SignedAudit PremiseReport
open GateReplay GateCredit

def p : Point Nat := ⟨17,3,5,11,21⟩
def a := ask p (Probe.fact "Eligible") true
def b := ask p (Probe.fact "Exception") false
def g := (positive "Eligible").except (positive "Exception")
def req := [a,b]
def witness : Path := .pair .leaf (.flip .leaf)
def direct : GateReplay.Task Nat := ⟨p,req,g,true,⟨[1,2,3],[4,5,6]⟩⟩
def old : GateReplay.Task Nat := {direct with point := {p with review := 20}}
def cached : Option (Cached Nat) := some ⟨direct,witness⟩
def bid : Submission := ⟨.derive witness,[],direct.reference,[]⟩
def fetch : Submission := {bid with first := .load}

theorem needed : audit req req = .supported := by decide
theorem empty : audit [] req = .pending a := by decide
theorem still_open : audit [a] req = .pending b := by decide
theorem rejected : audit [opposite b] req = .counter b := by decide
theorem conflict_first : audit [opposite b,b] req = .conflict b := by decide
theorem related : audit [a,opposite a,b] req = .conflict a := by decide
theorem no_explosion : audit [a,opposite a] [b] = .pending b := by decide
theorem no_strengthening : audit [a,a] req = .pending b := by decide
theorem silent : accepts p [a] g true witness = false := by decide
theorem wrong_branch : accepts p req g true (.left .leaf) = false := by decide
theorem denied : accepts p [opposite a] g false (.left .leaf) = true := by decide
theorem named : accepts p req g true witness = true := by decide
theorem required_pair : GateMinimum.best (GateReports.read p req) g true = some witness := by decide
theorem explicit_cross :
    accepts p [a,b,opposite b] (.either (positive "Eligible") (positive "Exception"))
      true (.left .leaf) = false := by decide
theorem other_person :
    accepts {p with person := 4} req g true witness = false := by decide
theorem changed_time : accepts {p with instant := 10} req g true witness = false := by decide
theorem other_place : accepts {p with source := 11} req g true witness = false := by decide
theorem other_scenario : accepts {p with world := 4} req g true witness = false := by decide
theorem programmed : Conditions.Program.infer (GateReports.read p req) g .yes = true :=
  (exact_run.mp (show ExistsPath (accepts p req g true) from ⟨witness,named⟩)).2
theorem later_shorter :
    GateMinimum.best (fun _ => .yes) (.either (.both (positive "X") (positive "Y")) (positive "Z"))
      true = some (.right .leaf) := by decide
theorem equal_choose_left :
    GateMinimum.best (fun _ => .no) (.both (positive "X") (positive "Y")) false =
      some (.left .leaf) := by decide
theorem no_cache : award direct none fetch = none := by decide
theorem valid_cache : award direct cached fetch = some ⟨8,8⟩ := by decide
theorem exact : award direct none bid = some ⟨32,32⟩ := by decide
theorem expensive : award direct cached bid = some ⟨8,20⟩ := by decide
theorem repetition : award direct none {bid with more := [bid.first]} = some ⟨32,48⟩ := by decide
theorem redundant : award direct none {bid with copies := [bid.answer]} = some ⟨32,48⟩ := by decide
theorem duplicate_bad : award direct none {bid with more := [.derive .close]} = none := by decide
theorem stale_cache : award direct (some ⟨old,witness⟩) fetch = none := by decide
theorem damaged_cache : award direct (some ⟨direct,.leaf⟩) fetch = none := by decide
theorem extra_report : award {direct with reports := a :: req} cached fetch = none := by decide
theorem wrong_sign : award {direct with want := false} cached fetch = none := by decide
theorem unrelated_rule : award {direct with test := .unconditional} cached fetch = none := by decide
theorem missing_term : award direct cached {fetch with answer := ⟨[],[4,5,6]⟩} = none := by decide
theorem changed_inverse : award direct cached {fetch with answer := ⟨[1,2,3],[4,6,5]⟩} = none := by decide
theorem empty_reference : award {direct with reference := ⟨[],[]⟩} none
    {bid with answer := ⟨[],[]⟩} = none := by decide
theorem zero_result :
    GateMinimum.best (fun _ => .unknown) g true = none ∧
    GateMinimum.best (fun _ => .unknown) g false = none := by decide

end IPFSLogic.Tests.SignedGate

#print axioms IPFSLogic.Tests.SignedGate.needed
#print axioms IPFSLogic.Tests.SignedGate.empty
#print axioms IPFSLogic.Tests.SignedGate.still_open
#print axioms IPFSLogic.Tests.SignedGate.rejected
#print axioms IPFSLogic.Tests.SignedGate.conflict_first
#print axioms IPFSLogic.Tests.SignedGate.related
#print axioms IPFSLogic.Tests.SignedGate.no_explosion
#print axioms IPFSLogic.Tests.SignedGate.no_strengthening
#print axioms IPFSLogic.Tests.SignedGate.silent
#print axioms IPFSLogic.Tests.SignedGate.wrong_branch
#print axioms IPFSLogic.Tests.SignedGate.denied
#print axioms IPFSLogic.Tests.SignedGate.named
#print axioms IPFSLogic.Tests.SignedGate.required_pair
#print axioms IPFSLogic.Tests.SignedGate.explicit_cross
#print axioms IPFSLogic.Tests.SignedGate.other_person
#print axioms IPFSLogic.Tests.SignedGate.changed_time
#print axioms IPFSLogic.Tests.SignedGate.other_place
#print axioms IPFSLogic.Tests.SignedGate.other_scenario
#print axioms IPFSLogic.Tests.SignedGate.programmed
#print axioms IPFSLogic.Tests.SignedGate.later_shorter
#print axioms IPFSLogic.Tests.SignedGate.equal_choose_left
#print axioms IPFSLogic.Tests.SignedGate.no_cache
#print axioms IPFSLogic.Tests.SignedGate.valid_cache
#print axioms IPFSLogic.Tests.SignedGate.exact
#print axioms IPFSLogic.Tests.SignedGate.expensive
#print axioms IPFSLogic.Tests.SignedGate.repetition
#print axioms IPFSLogic.Tests.SignedGate.redundant
#print axioms IPFSLogic.Tests.SignedGate.duplicate_bad
#print axioms IPFSLogic.Tests.SignedGate.stale_cache
#print axioms IPFSLogic.Tests.SignedGate.damaged_cache
#print axioms IPFSLogic.Tests.SignedGate.extra_report
#print axioms IPFSLogic.Tests.SignedGate.wrong_sign
#print axioms IPFSLogic.Tests.SignedGate.unrelated_rule
#print axioms IPFSLogic.Tests.SignedGate.missing_term
#print axioms IPFSLogic.Tests.SignedGate.changed_inverse
#print axioms IPFSLogic.Tests.SignedGate.empty_reference
#print axioms IPFSLogic.Tests.SignedGate.zero_result
end VerifySignedGate

section VerifySignedClause

/- Synthetic exception, repeated observation and scope controls. -/
set_option autoImplicit false
set_option maxRecDepth 12000
set_option maxHeartbeats 10000000
namespace IPFSLogic.Tests.SignedClause
open USCode USCode.Surface USCode.ClauseTape USCode.ClauseSites USCode.ClauseScope
open USCode.ClauseEvidence PremiseReport SignedEvidence SignedAudit

def guardSite : Site := ⟨0,0,.word ⟨.antecedent,0,true,w "If"⟩⟩
def unlessSite : Site := ⟨2,17,.word ⟨.exception,1,false,w "unless"⟩⟩
def conditional : Plan :=
  ⟨[⟨[],guardSite.sign⟩,⟨w " A, B ",.modal ⟨.may,false⟩⟩,⟨w " file ",unlessSite.sign⟩],w " C."⟩
def candidate : Candidate :=
  ⟨⟨⟨"example","two",0,26⟩,conditional,⟨1,8,.modal ⟨.may,false⟩⟩⟩,⟨false,.permission⟩⟩
def p : Subject := ⟨candidate,7,8,23,1⟩
def base : List Answer :=
  [ask p Test.applicability true,ask p Test.bearer true,issue p true guardSite]
def table := base ++ [issue p false unlessSite]

theorem aligned : requirements p = table := rfl
theorem enough : check p table = .supported := by decide
theorem exception_missing : check p base = .pending (issue p false unlessSite) := by decide
theorem cannot_assume : check p base ≠ .supported :=
  no_silent_exception (k := unlessSite) (.head _)
    ((SignedAudit.gap (db := base) (issue p false unlessSite)).mp (by decide))
theorem occurrence : check p (base ++ [issue p true unlessSite]) =
    .counter (issue p false unlessSite) := by decide
theorem inconsistency : check p (issue p true unlessSite :: table) =
    .conflict (issue p false unlessSite) := by decide
theorem no_applicability : check p table.tail = .pending (ask p Test.applicability true) := by decide
theorem duplicate : check p (table ++ table) = .supported := by decide
theorem wrong_revision : check {p with review := 2} (requirements p) ≠ .supported :=
  no_transfer (q := p) (by decide) (addressed p)
theorem earlier_sign :
    check p (issue p false {unlessSite with start := 16} :: base) =
      .pending (issue p false unlessSite) := by decide
theorem limit_not_trigger :
    let k : Site := ⟨1,11,.word ⟨.necessary,0,false,w "only if"⟩⟩
    let z : Plan := ⟨[⟨w "B ",.modal ⟨.may,false⟩⟩,⟨w " file ",k.sign⟩],w " C."⟩
    let x : Candidate := ⟨⟨⟨"example","one",0,21⟩,z,⟨0,2,.modal ⟨.may,false⟩⟩⟩,⟨false,.permission⟩⟩
    let focus : Subject := ⟨x,7,8,23,1⟩
    cone x .limit = [k] ∧ requirements focus =
      [ask focus Test.applicability true,ask focus Test.bearer true] := ⟨rfl,rfl⟩

end IPFSLogic.Tests.SignedClause

#print axioms IPFSLogic.Tests.SignedClause.aligned
#print axioms IPFSLogic.Tests.SignedClause.enough
#print axioms IPFSLogic.Tests.SignedClause.exception_missing
#print axioms IPFSLogic.Tests.SignedClause.cannot_assume
#print axioms IPFSLogic.Tests.SignedClause.occurrence
#print axioms IPFSLogic.Tests.SignedClause.inconsistency
#print axioms IPFSLogic.Tests.SignedClause.no_applicability
#print axioms IPFSLogic.Tests.SignedClause.duplicate
#print axioms IPFSLogic.Tests.SignedClause.wrong_revision
#print axioms IPFSLogic.Tests.SignedClause.earlier_sign
#print axioms IPFSLogic.Tests.SignedClause.limit_not_trigger
end VerifySignedClause

section VerifyLegislative

/- A fictional outline. The first five ink runs exactly partition the
   decoded member. The attempted rewrites use status, scope, ancestry
   and interval boundaries independently. -/
set_option autoImplicit false
namespace IPFSLogic.Tests.Legislative
open USCode.LegislativeFrame USCode.LegislativeStack USCode.LegislativeAttachment

def issue : SourcePartition.Source := ⟨"e","t","source",21⟩
def headPath : USCode.LegislativeStack.Stack := beginAt [] 1 (role 45) false
def leftPath := beginAt headPath 3 (role 36) false
def rightPath := beginAt headPath 6 (role 36) false
def lead : Entry := ⟨issue,beginAt headPath 2 (role 8) false,⟨0,3,false⟩,"if"⟩
def armA : Entry := ⟨issue,beginAt leftPath 4 (role 13) false,⟨3,4,false⟩,"a"⟩
def localTail : Entry := ⟨issue,beginAt leftPath 5 (role 14) false,⟨7,2,false⟩,"tail"⟩
def armB : Entry := ⟨issue,beginAt rightPath 7 (role 13) false,⟨9,4,false⟩,"b"⟩
def limit : Entry := ⟨issue,beginAt headPath 8 (role 39) false,⟨13,8,false⟩,"limit"⟩

theorem geometry :
    SourcePartition.scan issue 0 ([lead,armA,localTail,armB,limit].map USCode.LegislativeAttachment.piece)
      = true := by decide

theorem lead_both : Local lead armA .preamble ∧ Local lead armB .preamble := by decide
theorem local_only : Local localTail armA .continuation := by decide
theorem limit_both : Local limit armA .proviso ∧ Local limit armB .proviso := by decide

theorem wrong_sibling :
    ¬ Local {localTail with place := ⟨13,2,false⟩} armB .continuation := by decide
theorem wrong_direction : ¬ Local {lead with place := ⟨8,1,false⟩} armA .preamble := by decide
theorem wrong_label : ¬ Local limit armA .continuation := by decide
theorem wrong_edition :
    ¬ Local {lead with document := {issue with edition := "next"}} armA .preamble := by decide
theorem second_topic :
    ¬ Local lead {armA with path := pushPath leftPath [(4,.topic,false),(5,.fragment .content,false)]}
      .preamble := by decide
theorem same_bytes :
    ¬ Local lead {armA with place := ⟨2,2,false⟩} .preamble := by decide
theorem no_empty_arm :
    ¬ Local lead {armA with place := ⟨3,0,false⟩} .preamble := by decide
theorem no_padding :
    ¬ Local lead {armA with place := ⟨3,4,true⟩} .preamble := by decide
theorem clipped :
    ¬ Local {limit with place := ⟨13,9,false⟩} armA .proviso := by decide

theorem status_above :
    ¬ Local lead {armA with path := pushPath headPath [(3,.division,true),(4,.fragment .content,false)]}
       .preamble := by decide
theorem first_boundary :
    (focus (pushPath armA.path [(9,role 41,false),(10,role 40,false)])).outer =
      some .reference := by decide
theorem quotation_has_no_arm :
    candidate lead {armA with path := beginAt armA.path 9 (role 40) false}
      .preamble = none := by decide
theorem note_escapes_no_further :
    unwindMany 3 (pushPath leftPath [(4,role 32,false),(5,.topic,false),(6,role 13,true)]) =
      some leftPath := by decide
theorem inline_still_same : focus (beginAt armA.path 9 (role 35) false) = context armA := by decide
theorem high_bits :
    readBand (sectionOf (beginAt armA.path 9 (role 3) true) 0 1 true) = 434 := by decide
theorem out_of_scope :
    candidate {lead with path := beginAt lead.path 9 (role 22) false} armB .preamble = none := by decide

end IPFSLogic.Tests.Legislative

#print axioms IPFSLogic.Tests.Legislative.geometry
#print axioms IPFSLogic.Tests.Legislative.lead_both
#print axioms IPFSLogic.Tests.Legislative.local_only
#print axioms IPFSLogic.Tests.Legislative.limit_both
#print axioms IPFSLogic.Tests.Legislative.wrong_sibling
#print axioms IPFSLogic.Tests.Legislative.wrong_direction
#print axioms IPFSLogic.Tests.Legislative.wrong_label
#print axioms IPFSLogic.Tests.Legislative.wrong_edition
#print axioms IPFSLogic.Tests.Legislative.second_topic
#print axioms IPFSLogic.Tests.Legislative.same_bytes
#print axioms IPFSLogic.Tests.Legislative.no_empty_arm
#print axioms IPFSLogic.Tests.Legislative.no_padding
#print axioms IPFSLogic.Tests.Legislative.clipped
#print axioms IPFSLogic.Tests.Legislative.status_above
#print axioms IPFSLogic.Tests.Legislative.first_boundary
#print axioms IPFSLogic.Tests.Legislative.quotation_has_no_arm
#print axioms IPFSLogic.Tests.Legislative.note_escapes_no_further
#print axioms IPFSLogic.Tests.Legislative.inline_still_same
#print axioms IPFSLogic.Tests.Legislative.high_bits
#print axioms IPFSLogic.Tests.Legislative.out_of_scope
end VerifyLegislative

section VerifyGuardPlacement

/- Two interpretations share the same words. The observed situation can
   fail a condition that holds in ideal alternatives, and vice versa.
   These countermodels refute inference rules, not readings of a statute. -/
set_option autoImplicit false
namespace IPFSLogic.Tests.GuardPlacement
open USCode.LegislativeGuard

def other : Access Bool := fun _ _ v => v = true
def common : Access Bool := fun _ _ _ => True
def nowhere : Access Bool := fun _ _ _ => False
def atIdeal : Claim Bool := fun v _ => v = true
def atHome : Claim Bool := fun v _ => v = false
def never : Claim Bool := fun _ _ => False
def alwaysHere : Claim Bool := fun _ _ => True

theorem serial : Serial other := fun _ _ => ⟨true,rfl⟩

theorem different_guard :
    effect other .obligation atIdeal never .trigger false 0 ∧
    ¬ effect other .obligation atIdeal never .inScope false 0 := by
  constructor
  · intro h
    cases h
  · exact fun h => h true rfl rfl

theorem opposite_guard :
    effect other .obligation atHome never .inScope false 0 ∧
    ¬ effect other .obligation atHome never .trigger false 0 := by
  constructor
  · intro v access h
    have eq : true = false := Eq.trans (Eq.symm access) h
    cases eq
  · exact fun h => h rfl true rfl

theorem sufficient_only :
    effect other .obligation never alwaysHere .trigger false 0 ∧
    ¬ effect other .obligation never alwaysHere .necessary false 0 :=
  ⟨fun _ _ _ => True.intro,fun h => h (fun _ _ => True.intro)⟩

theorem necessary_only :
    effect other .obligation alwaysHere never .necessary false 0 ∧
    ¬ effect other .obligation alwaysHere never .trigger false 0 :=
  ⟨fun _ => True.intro,fun h => h True.intro true rfl⟩

theorem no_implicit_exception :
    effect other .obligation never never .trigger false 0 ∧
    ¬ effect other .obligation never never .exception false 0 :=
  ⟨fun z => False.elim z,fun h => h (fun x => x) true rfl⟩

theorem no_implicit_permission :
    effect nowhere .permission never never .trigger false 0 ∧
    ¬ effect nowhere .permission never never .inScope false 0 := by
  constructor
  · exact fun z => False.elim z
  · rintro ⟨_,v,_⟩
    exact v

theorem one_world_required :
    effect common .permission alwaysHere atIdeal .trigger false 0 ∧
    effect common .permission alwaysHere atHome .trigger false 0 ∧
    ¬ effect common .permission atIdeal atHome .joint false 0 := by
  refine ⟨fun _ => ⟨true,True.intro,rfl⟩,fun _ => ⟨false,True.intro,rfl⟩,?_⟩
  rintro ⟨_,_,h,k⟩
  have bad : true = false := Eq.trans (Eq.symm h) k
  cases bad

theorem license_without_joint :
    effect common .permission atIdeal never .inScope false 0 ∧
    ¬ effect common .permission atIdeal never .joint false 0 := by
  constructor
  · refine ⟨false,True.intro,?_⟩
    intro h
    cases h
  · rintro ⟨_,_,_,z⟩
    exact z

theorem ban_omission (r : Access Bool) (g a : Claim Bool) (w : Bool) (t : Nat) :
    effect r .prohibition g a .trigger w t ↔
    effect r .requiredOmission g a .trigger w t := Iff.rfl

theorem detaches_off_center
    (q : effect other .obligation alwaysHere atIdeal .trigger false 0) :
    atIdeal true 0 ∧ ¬ atIdeal false 0 := by
  refine ⟨detach q True.intro true rfl,?_⟩
  intro h
  cases h

end IPFSLogic.Tests.GuardPlacement

#print axioms IPFSLogic.Tests.GuardPlacement.serial
#print axioms IPFSLogic.Tests.GuardPlacement.different_guard
#print axioms IPFSLogic.Tests.GuardPlacement.opposite_guard
#print axioms IPFSLogic.Tests.GuardPlacement.sufficient_only
#print axioms IPFSLogic.Tests.GuardPlacement.necessary_only
#print axioms IPFSLogic.Tests.GuardPlacement.no_implicit_exception
#print axioms IPFSLogic.Tests.GuardPlacement.no_implicit_permission
#print axioms IPFSLogic.Tests.GuardPlacement.one_world_required
#print axioms IPFSLogic.Tests.GuardPlacement.license_without_joint
#print axioms IPFSLogic.Tests.GuardPlacement.ban_omission
#print axioms IPFSLogic.Tests.GuardPlacement.detaches_off_center
end VerifyGuardPlacement

section VerifyLegislativeBlocks
/- A quotation between two pieces of one chapeau must remain separate.
   A tail touching only the first part of an arm cannot pass as a tail
   to its entire block. The two branches use different divisions. -/
set_option autoImplicit false
namespace IPFSLogic.Tests.LegislativeBlocks
open USCode.LegislativeFrame USCode.LegislativeStack USCode.LegislativeAttachment
open USCode.LegislativeBlock USCode.LegislativeChoices

def book : SourcePartition.Source := ⟨"test","f","member",30⟩
def top := beginAt [] 1 (role 45) false
def introPath := beginAt top 2 (role 8) false
def armPath := beginAt (beginAt top 4 (role 36) false) 5 (role 13) false
def slot (p : USCode.LegislativeStack.Stack) (a n : Nat) : Entry :=
  ⟨book,p,⟨a,n,false⟩,""⟩
def head : Block := ⟨slot introPath 0 3,slot introPath 6 2⟩
def quote := slot (beginAt introPath 3 (role 40) false) 3 3
def line : Block := ⟨slot armPath 8 1,slot (beginAt armPath 7 (role 6) false) 14 3⟩
def mid := slot (beginAt (beginAt top 4 (role 36) false) 6 (role 14) false) 10 2
def tailSlot := slot (beginAt top 8 (role 14) false) 17 3
def endSlot := slot (beginAt top 9 (role 39) false) 20 10

theorem first : Local head.first line.first .preamble := by decide
theorem across : test head line .preamble = true := rfl
theorem quoted : ¬ Local quote line.first .preamble := by decide
theorem not_ink :
    ¬ Local {head.last with place := ⟨6,2,true⟩} line.first .preamble := by decide
theorem first_arm : Local mid line.first .continuation := by decide
theorem crosses : test ⟨mid,mid⟩ line .continuation = false := rfl
theorem tail : test ⟨tailSlot,tailSlot⟩ line .continuation = true := rfl
theorem proviso : test ⟨endSlot,endSlot⟩ line .proviso = true := rfl
theorem cannot_relabel : test ⟨endSlot,endSlot⟩ line .continuation = false := rfl
theorem wrong_book : test head {line with first := {line.first with
    document := {book with identity := "other"}}} .preamble = false := rfl
theorem across_family : (offer head line .preamble 1).map project =
    some ⟨.trigger,.obligation⟩ := rfl
theorem except : (offer head line .preamble 10).map project =
    some ⟨.exception,.prohibition⟩ := rfl
theorem last : (offer head line .preamble 35).map project =
    some ⟨.joint,.permitOmission⟩ := rfl
theorem missing : offer head line .preamble 0 = none := rfl
theorem too_high : offer head line .preamble 36 = none := rfl
theorem order_first : offer ⟨mid,mid⟩ line .continuation 10 = none := rfl

theorem separated : ¬ Member quote head :=
  fun h => opened h.1.1.1

theorem tests_every_pair (h : Represents head [head.first,head.last])
    (b : Represents line [line.first,line.last]) :
    Local head.first line.last .preamble :=
  (all_pairs h b).mp across _ (.head _) _ (.tail _ (.head _))

end IPFSLogic.Tests.LegislativeBlocks

#print axioms IPFSLogic.Tests.LegislativeBlocks.first
#print axioms IPFSLogic.Tests.LegislativeBlocks.across
#print axioms IPFSLogic.Tests.LegislativeBlocks.quoted
#print axioms IPFSLogic.Tests.LegislativeBlocks.not_ink
#print axioms IPFSLogic.Tests.LegislativeBlocks.first_arm
#print axioms IPFSLogic.Tests.LegislativeBlocks.crosses
#print axioms IPFSLogic.Tests.LegislativeBlocks.tail
#print axioms IPFSLogic.Tests.LegislativeBlocks.proviso
#print axioms IPFSLogic.Tests.LegislativeBlocks.cannot_relabel
#print axioms IPFSLogic.Tests.LegislativeBlocks.wrong_book
#print axioms IPFSLogic.Tests.LegislativeBlocks.across_family
#print axioms IPFSLogic.Tests.LegislativeBlocks.except
#print axioms IPFSLogic.Tests.LegislativeBlocks.last
#print axioms IPFSLogic.Tests.LegislativeBlocks.missing
#print axioms IPFSLogic.Tests.LegislativeBlocks.too_high
#print axioms IPFSLogic.Tests.LegislativeBlocks.order_first
#print axioms IPFSLogic.Tests.LegislativeBlocks.separated
#print axioms IPFSLogic.Tests.LegislativeBlocks.tests_every_pair
end VerifyLegislativeBlocks

section VerifyWordActions
/- Inspect independently the phrase boundary, the full word extension,
   copy, one-bit contamination and both directions of the fixed edit. -/
set_option autoImplicit false
namespace IPFSLogic.Tests.WordActions
open USCode.WordActionWeights USCode.WordActionDecision
open USCode.LexicalWeights (Bits octet)

def mayBits : Bits := octet 109 ++ octet 97 ++ octet 121
def longer : Bits := mayBits ++ octet 32 ++ octet 110 ++ octet 111 ++ octet 116
def mayRow : Row := ⟨3,mayBits,mayBits,true⟩
def negative : Row := ⟨7,longer,longer,true⟩
def maybeRow := {mayRow with delimiter := false}

theorem role_width : mayBits.length = 24 := rfl
theorem phrase_width : longer.length = 56 := rfl
theorem row_valid : legal negative := ⟨by decide,by decide,rfl,rfl⟩
theorem boundary : fitsPattern mayRow := ⟨rfl,rfl⟩
theorem literal : ¬ fitsPattern maybeRow := fun h => Bool.noConfusion h.1
theorem misses_once : (value (some maybeRow)).charge = 96 := rfl
theorem skip : beats (value none) (value (some maybeRow)) :=
  missing_delimiter 3 (by decide) mayBits
theorem win : beats (value (some mayRow)) (value none) :=
  spelling (n := 3) (by decide) (template mayRow)
theorem prefer_long : beats (value (some negative)) (value (some mayRow)) :=
  longest (m := 3) (n := 7) (by decide) (template negative) (template mayRow)
theorem closest_limit : beats (word 18 [] []) (word 17 [] []) :=
  longest (by decide) _ _
theorem no_extension : beats copy (word 18 [false] [true]) :=
  missing_delimiter 18 (by decide) []
theorem no_flip : 100 * ((value (some mayRow)).gain + (value (some negative)).charge) + 200 <
                   100 * ((value (some negative)).gain + (value (some mayRow)).charge) + 0 :=
  clipped prefer_long (by decide) (by decide) _
theorem one_inverse_bit : beats (inverse [true,false] [true,false]) (inverse [true,false] [false,false]) :=
  invert rfl (by decide)
theorem outside_bound : ¬ beats (word 1 [] []) (word 26 [true] [false]) := by
  unfold beats
  decide
theorem equal_width : ¬ beats (value (some mayRow)) (value (some mayRow)) := by
  unfold beats
  decide
end IPFSLogic.Tests.WordActions

#print axioms IPFSLogic.Tests.WordActions.role_width
#print axioms IPFSLogic.Tests.WordActions.phrase_width
#print axioms IPFSLogic.Tests.WordActions.row_valid
#print axioms IPFSLogic.Tests.WordActions.boundary
#print axioms IPFSLogic.Tests.WordActions.literal
#print axioms IPFSLogic.Tests.WordActions.misses_once
#print axioms IPFSLogic.Tests.WordActions.skip
#print axioms IPFSLogic.Tests.WordActions.win
#print axioms IPFSLogic.Tests.WordActions.prefer_long
#print axioms IPFSLogic.Tests.WordActions.closest_limit
#print axioms IPFSLogic.Tests.WordActions.no_extension
#print axioms IPFSLogic.Tests.WordActions.no_flip
#print axioms IPFSLogic.Tests.WordActions.one_inverse_bit
#print axioms IPFSLogic.Tests.WordActions.outside_bound
#print axioms IPFSLogic.Tests.WordActions.equal_width
end VerifyWordActions

section VerifyWeave

/- Lexical alternatives on a synthetic clause. No sign is adopted. -/
set_option autoImplicit false
set_option maxRecDepth 10000
set_option maxHeartbeats 4000000
namespace IPFSLogic.Tests.Weave
open USCode USCode.TimedWeave USCode.Surface USCode.ComparisonWeights

def original := w "A shall not later than 18 months after B pay."
def word : ClauseTape.Sign := .modal ⟨.shallNot,false⟩
def post : ClauseTape.Sign := .word ⟨.later,0,false,w "after"⟩
def atTime : TimedTape.Point := (8,.digits ⟨.latest,false,18,.month,.after⟩)
def modalPart : ClauseTape.Plan :=
  ⟨[⟨w "A ",word⟩,⟨w " later than 18 months ",post⟩],w " B pay."⟩
def target := Plan.shared modalPart [atTime]
def wire := w "PX1\t8:Nl~ma18\tCT1\tA \t+FR-:0:0\t later than 18 months \t~l0\t B pay."
def narrow : Signal := ⟨.under,false,true,true⟩
def whole : Signal := ⟨.notLess,false,true,true⟩
def rejected : Signal := ⟨.earliest,true,true,false⟩
def ground := w "A shall not less than "
def first : Row := ⟨0,[⟨3,false,true⟩,⟨4,true,false⟩,⟨8,false,false⟩]⟩
def second : Row := ⟨14,[⟨6,false,false⟩,⟨3,true,true⟩]⟩

theorem text : render target = original := by decide
theorem program : encode target = wire := by decide
theorem two : (inventory target).cues = [(2,word),(33,post)] := by decide
theorem touch : cuts (2,word) atTime = true := by decide
theorem internal : cuts (33,post) atTime = false := by decide
theorem meet : crossing (inventory target) = true := by decide
theorem outside : crossing (inventory (.shared modalPart [])) = false := by decide
theorem offset : trace [atTime] = w "8:Nl~ma18" := by decide
theorem preceding : cuts (0,word) (9,atTime.2) = false := by decide
theorem right : cuts (38,post) atTime = false := by decide
theorem full_word : endsAt ground whole := by unfold endsAt; decide
theorem shorter : endsAt ground narrow := by unfold endsAt; decide
theorem joined : rank narrow = 46 ∧ rank whole = 50 := by decide
theorem limited : rank rejected = 35 := by decide
theorem left_bound : contained 128 first := by unfold contained; decide
theorem right_bound : contained 128 second := by unfold contained; decide
theorem choose : edited 128 (rank narrow) first < edited 128 (rank whole) second :=
  prefers_longest
    left_bound (by unfold hit; decide) (by unfold hit; decide) (by decide)
theorem choose_empty : edited 128 (rank rejected) second < edited 128 36 first :=
  rejects_partial
    right_bound (Or.inr rfl)
theorem choose_nonempty : edited 128 36 first < edited 128 (rank whole) second :=
  prefers_phrase
    left_bound (by unfold hit; decide)

end IPFSLogic.Tests.Weave

#print axioms IPFSLogic.Tests.Weave.text
#print axioms IPFSLogic.Tests.Weave.program
#print axioms IPFSLogic.Tests.Weave.two
#print axioms IPFSLogic.Tests.Weave.touch
#print axioms IPFSLogic.Tests.Weave.internal
#print axioms IPFSLogic.Tests.Weave.meet
#print axioms IPFSLogic.Tests.Weave.outside
#print axioms IPFSLogic.Tests.Weave.offset
#print axioms IPFSLogic.Tests.Weave.preceding
#print axioms IPFSLogic.Tests.Weave.right
#print axioms IPFSLogic.Tests.Weave.full_word
#print axioms IPFSLogic.Tests.Weave.shorter
#print axioms IPFSLogic.Tests.Weave.joined
#print axioms IPFSLogic.Tests.Weave.limited
#print axioms IPFSLogic.Tests.Weave.left_bound
#print axioms IPFSLogic.Tests.Weave.right_bound
#print axioms IPFSLogic.Tests.Weave.choose
#print axioms IPFSLogic.Tests.Weave.choose_empty
#print axioms IPFSLogic.Tests.Weave.choose_nonempty
end VerifyWeave

section VerifyAllocation

set_option autoImplicit false
set_option maxRecDepth 10000
set_option maxHeartbeats 4000000
namespace IPFSLogic.Tests.Allocation
open USCode USCode.NegationUse
attribute [local instance 2000] USCode.ItemCompiler.listed

def command : TimedTape.Cue := (2,.modal ⟨.shallNot,false⟩)
def must : TimedTape.Cue := (3,.modal ⟨.mustNot,false⟩)
def may : TimedTape.Cue := (4,.modal ⟨.mayNot,false⟩)
def raw : TimedTape.Cue := (2,.modal ⟨.shall,false⟩)
def interrupt : TimedTape.Cue := (2,.modal ⟨.shallNot,true⟩)
def p : TimedTape.Point := (8,.digits ⟨.latest,false,18,.month,.after⟩)
def q : TimedTape.Point := (48,.digits ⟨.notLess,false,9,.month,.before⟩)
def fixed : Form := .comparison ⟨.shall,false⟩ p

theorem shall_split : allocate command [p] = some fixed := by decide
theorem must_split : allocate must [p] = some (.comparison ⟨.must,false⟩ p) := by decide
theorem may_split : allocate may [p] = some (.comparison ⟨.may,false⟩ p) := by decide
theorem full_inventory : allocate command [p,q] = some fixed := by decide
theorem second_collision : allocate command [p,p] = none := by decide
theorem shifted : allocate command [(7,p.2)] = none := by decide
theorem left_overlap : allocate command [(1,p.2)] = none := by decide
theorem late_overlap : allocate command [(9,p.2)] = none := by decide
theorem comma : allocate interrupt [p] = none := by decide
theorem no_not : allocate command [(8,.digits ⟨.under,false,2,.month,.after⟩)] = none := by decide
theorem case_sensitive : allocate command [(8,.digits ⟨.latest,true,2,.month,.after⟩)] = none := by decide
theorem retained : allocate command [q] = some (.ordinary ⟨.shallNot,false⟩) := by decide
theorem unshared : allocate raw [p] = some (.ordinary ⟨.shall,false⟩) := by decide
theorem ends_at : allocate command [(11,p.2)] = some (.ordinary ⟨.shallNot,false⟩) := by decide
theorem cannot_reuse : ¬ WindowAllocation.attached fixed q := by decide
theorem applies_here : WindowAllocation.attached fixed p := by decide
theorem normal :
    ChainAgenda.admissible fixed.verb ⟨false,.obligation⟩ := by
  unfold ChainAgenda.admissible
  decide
theorem no_prohibition :
    ¬ ChainAgenda.admissible fixed.verb ⟨false,.prohibition⟩ := by
  unfold ChainAgenda.admissible
  decide
theorem keep_negative_subject :
    ChainAgenda.admissible fixed.verb ⟨true,.noDuty⟩ := by
  unfold ChainAgenda.admissible
  decide

abbrev Pair := ReadingIndex.Cell (Nat × Nat) Nat
def first : Pair := ⟨(10,8),4⟩
def other : Pair := ⟨(11,8),4⟩
def conflicting : Pair := ⟨(10,8),5⟩
def elsewhere : Pair := ⟨(10,12),4⟩
def decideOne (now live : List Pair) := ExclusiveReview.check Prod.snd ⟨now,live⟩ first
theorem active : decideOne [first] [first] = true := by decide
theorem different_key : decideOne [first,elsewhere] [first] = true := by decide
theorem same_key : decideOne [first,other] [first] = false := by decide
theorem different_value : decideOne [conflicting,first] [first] = false := by decide
theorem duplicate : decideOne [first,first] [first] = true := by decide
theorem stale : decideOne [] [first] = false := by decide
theorem not_live : decideOne [first] [] = false := by decide
theorem different_active : decideOne [first] [other] = false := by decide

def inventory : TimedTape.Views := ⟨[command,may,(19,.word ⟨.later,0,false,Surface.w "after"⟩)],[p,q]⟩
theorem both_marks : (AllocationDeck.project inventory).length = 2 := by decide
theorem comparing : AllocationDeck.anchors inventory fixed = [p] := by decide
theorem complete : AllocationDeck.anchors inventory (.ordinary ⟨.shall,false⟩) = [p,q] := by decide
theorem mixed : AllocationDeck.project inventory =
    [⟨command,some fixed⟩,⟨may,some (.comparison ⟨.may,false⟩ p)⟩] := by decide
theorem unresolved : AllocationDeck.project ⟨[command],[p,p]⟩ = [⟨command,none⟩] := by decide
theorem ordered : (AllocationDeck.project ⟨[may,command],[]⟩).map AllocationDeck.Row.marker =
    [may,command] := by decide

end IPFSLogic.Tests.Allocation

#print axioms IPFSLogic.Tests.Allocation.shall_split
#print axioms IPFSLogic.Tests.Allocation.must_split
#print axioms IPFSLogic.Tests.Allocation.may_split
#print axioms IPFSLogic.Tests.Allocation.full_inventory
#print axioms IPFSLogic.Tests.Allocation.second_collision
#print axioms IPFSLogic.Tests.Allocation.shifted
#print axioms IPFSLogic.Tests.Allocation.left_overlap
#print axioms IPFSLogic.Tests.Allocation.late_overlap
#print axioms IPFSLogic.Tests.Allocation.comma
#print axioms IPFSLogic.Tests.Allocation.no_not
#print axioms IPFSLogic.Tests.Allocation.case_sensitive
#print axioms IPFSLogic.Tests.Allocation.retained
#print axioms IPFSLogic.Tests.Allocation.unshared
#print axioms IPFSLogic.Tests.Allocation.ends_at
#print axioms IPFSLogic.Tests.Allocation.cannot_reuse
#print axioms IPFSLogic.Tests.Allocation.applies_here
#print axioms IPFSLogic.Tests.Allocation.normal
#print axioms IPFSLogic.Tests.Allocation.no_prohibition
#print axioms IPFSLogic.Tests.Allocation.keep_negative_subject
#print axioms IPFSLogic.Tests.Allocation.active
#print axioms IPFSLogic.Tests.Allocation.different_key
#print axioms IPFSLogic.Tests.Allocation.same_key
#print axioms IPFSLogic.Tests.Allocation.different_value
#print axioms IPFSLogic.Tests.Allocation.duplicate
#print axioms IPFSLogic.Tests.Allocation.stale
#print axioms IPFSLogic.Tests.Allocation.not_live
#print axioms IPFSLogic.Tests.Allocation.different_active
#print axioms IPFSLogic.Tests.Allocation.both_marks
#print axioms IPFSLogic.Tests.Allocation.comparing
#print axioms IPFSLogic.Tests.Allocation.complete
#print axioms IPFSLogic.Tests.Allocation.mixed
#print axioms IPFSLogic.Tests.Allocation.unresolved
#print axioms IPFSLogic.Tests.Allocation.ordered
end VerifyAllocation

section VerifyAllocationPrice

/- The denominator increases only for valid extra work. -/
set_option autoImplicit false
set_option maxRecDepth 5000
set_option maxHeartbeats 3000000
namespace IPFSLogic.Tests.AllocationPrice
open USCode USCode.AllocationCredit
open USCode.TimedCredit (cost)

def k : TimedTape.Cue := (2,.modal ⟨.shallNot,false⟩)
def p : TimedTape.Point := (8,.digits ⟨.latest,false,18,.month,.after⟩)
def q : TimedTape.Point := (70,.digits ⟨.earliest,false,6,.month,.before⟩)
def c : TimedTape.Cue := (44,.modal ⟨.may,false⟩)
def v : TimedTape.Views := ⟨[k,c],[p,q]⟩
def m := menu 3 18

theorem distinct : (schedule v).length = 2 := by decide
theorem spans : (schedule v).map Line.times = [[p],[p,q]] := by decide
theorem values : (schedule v).map (fun l => l.signs.length) = [4,3] := by decide
theorem retained : (schedule v).map (fun l => l.row.marker) = [k,c] := by decide
theorem expense : cells (schedule v) = 12 := by decide
theorem unresolved : cells (schedule ⟨[k],[p,p]⟩) = 1 := by decide
theorem empty_alternatives : (schedule ⟨[k],[p,p]⟩).map Line.signs = [[]] := by decide
theorem sizes :
    ProofRouter.styles.map (cost m) = [⟨1,19⟩,⟨5,19⟩,⟨10,19⟩,⟨5,38⟩,⟨0,0⟩,⟨0,0⟩] := by decide
theorem proof : Reward.compact m.direct m.indirect = ⟨190,285⟩ := by decide
theorem text : Reward.compact m.direct m.repeated = ⟨190,285⟩ := by decide
theorem both : Reward.compact m.direct ⟨10,38⟩ = ⟨190,380⟩ := by decide
theorem cheaper : Reward.compact m.cached m.direct = ⟨38,114⟩ := by decide
theorem hit : Reward.compact m.cached m.cached = ⟨38,38⟩ := by decide
theorem miss : Reward.compact m.direct m.direct = ⟨190,190⟩ := by decide
theorem zero_base : (menu 0 0).direct = ⟨2,1⟩ := by decide

end IPFSLogic.Tests.AllocationPrice

#print axioms IPFSLogic.Tests.AllocationPrice.distinct
#print axioms IPFSLogic.Tests.AllocationPrice.spans
#print axioms IPFSLogic.Tests.AllocationPrice.values
#print axioms IPFSLogic.Tests.AllocationPrice.retained
#print axioms IPFSLogic.Tests.AllocationPrice.expense
#print axioms IPFSLogic.Tests.AllocationPrice.unresolved
#print axioms IPFSLogic.Tests.AllocationPrice.empty_alternatives
#print axioms IPFSLogic.Tests.AllocationPrice.sizes
#print axioms IPFSLogic.Tests.AllocationPrice.proof
#print axioms IPFSLogic.Tests.AllocationPrice.text
#print axioms IPFSLogic.Tests.AllocationPrice.both
#print axioms IPFSLogic.Tests.AllocationPrice.cheaper
#print axioms IPFSLogic.Tests.AllocationPrice.hit
#print axioms IPFSLogic.Tests.AllocationPrice.miss
#print axioms IPFSLogic.Tests.AllocationPrice.zero_base
end VerifyAllocationPrice

section VerifyCalibration

/- The two samples with a distracting bit off or on do not certify all
   partial inputs. A tie on an omitted feature must fail the checker. -/
set_option autoImplicit false
namespace IPFSLogic.Tests.AllocationWeights
open USCode.AllocationWeights

def row : List Bit := [⟨0,11,false,true⟩,⟨1,10,false,true⟩,⟨2,6,true,false⟩]
def sample (n : Nat) : Mask := fun i => decide (i < n)
def noneOn : Mask := fun _ => false
def other : Mask := fun i => decide (i ≠ 0)

theorem cells : floor row = 21 ∧ ceiling row = 27 := by decide
theorem absent : score noneOn row = 6 := by decide
theorem omitCount : score (sample 1) row = 17 := by decide
theorem both : score (sample 2) row = 27 := by decide
theorem extra : score (sample 3) row = 21 := by decide
theorem partlyMissing : complete other row = false := by decide
theorem tie_misses : certified 0 17 row = false := by decide
theorem tie_hits : certified 0 21 row = false := by decide
theorem valid : certified 0 18 row = true := by decide
theorem shifted : certified 120 138 row = true := by decide
theorem positive : 18 < 0 + score (sample 3) row := accept valid (by decide)
theorem negative : 0 + score (sample 1) row < 18 := reject valid (by decide)
theorem exactly (x : Mask) : 18 < 0 + score x row ↔ complete x row = true :=
  decision valid
theorem invariant (x : Mask) :
    18 < 0 + score x row ↔ 138 < 120 + score x row :=
  transfer valid shifted rfl
theorem signed_required :
    certified 0 2 [⟨0,7,true,true⟩] = false := by decide
theorem missing_fallback : certified 0 0 [] = false := by decide
theorem no_condition : certified 1 0 [] = true := by decide
theorem retained_bonus :
    certified 1 5 [⟨1,0,false,false⟩,⟨2,6,false,true⟩] = true := by decide

end IPFSLogic.Tests.AllocationWeights

#print axioms IPFSLogic.Tests.AllocationWeights.cells
#print axioms IPFSLogic.Tests.AllocationWeights.absent
#print axioms IPFSLogic.Tests.AllocationWeights.omitCount
#print axioms IPFSLogic.Tests.AllocationWeights.both
#print axioms IPFSLogic.Tests.AllocationWeights.extra
#print axioms IPFSLogic.Tests.AllocationWeights.partlyMissing
#print axioms IPFSLogic.Tests.AllocationWeights.tie_misses
#print axioms IPFSLogic.Tests.AllocationWeights.tie_hits
#print axioms IPFSLogic.Tests.AllocationWeights.valid
#print axioms IPFSLogic.Tests.AllocationWeights.shifted
#print axioms IPFSLogic.Tests.AllocationWeights.positive
#print axioms IPFSLogic.Tests.AllocationWeights.negative
#print axioms IPFSLogic.Tests.AllocationWeights.exactly
#print axioms IPFSLogic.Tests.AllocationWeights.invariant
#print axioms IPFSLogic.Tests.AllocationWeights.signed_required
#print axioms IPFSLogic.Tests.AllocationWeights.missing_fallback
#print axioms IPFSLogic.Tests.AllocationWeights.no_condition
#print axioms IPFSLogic.Tests.AllocationWeights.retained_bonus

/- Distinguish the original spelling, its grammatical role, the
   retained links and its inverse. Some raw cues share a positive sign. -/
set_option autoImplicit false
set_option maxRecDepth 5000
set_option maxHeartbeats 3000000
namespace IPFSLogic.Tests.AllocationAlphabet
open USCode.AllocationAlphabet USCode.Modality USCode.AllocationWeights

theorem panels : heads.map (fun h => (panel h).length) = [9,21,5,9] := by decide
theorem widths : heads.map width = [7,10,3,13] := by decide
theorem labels : heads.map classes = [9,10,2,9] := by decide
theorem counts : heads.all (fun h =>
    (panel h).all (fun s => s.features.length == width h && s.label < classes h)) = true := by decide
theorem negative : (raw .mayNot).features =
    [false,false,false,true,false,false,true] := by decide
theorem return_order : (raw .allowed).label = 5 ∧ (reverse .allowed).label = 0 := by decide
theorem distinct : encode .must ≠ encode .shall ∧ encode .permitted ≠ encode .may := by decide
theorem ordinary : shared .shall = none := by decide
theorem lexical : ((shared .mayNot).map Sample.label) = some (raw .may).label := by decide
theorem explicit : (unresolved .mayNot).label = 9 := by decide
theorem supports : (panel .role).filter (fun s => s.label == 9) = allCues.map unresolved := by decide

def a : Plane := ⟨2,[]⟩
def b : Plane := ⟨1,[⟨1,2,true,false⟩,⟨2,2,true,false⟩]⟩
def c : Plane := ⟨0,[⟨1,2,true,false⟩,⟨2,2,true,false⟩]⟩
def d : Plane := ⟨4,[]⟩
def good := [d,b]

theorem jointly : passes .link good = true := by decide
theorem wrong_order : passes .link [b,d] = false := by decide
theorem missing : passes .link [a] = false := by decide
theorem extra : passes .link [d,b,a] = false := by decide
theorem tie : passes .link [d,c] = false := by decide
theorem invalid : correct ⟨[false],1⟩ [a] = false := by decide
theorem alias : passes .link [d,d] = false := by decide

end IPFSLogic.Tests.AllocationAlphabet

#print axioms IPFSLogic.Tests.AllocationAlphabet.panels
#print axioms IPFSLogic.Tests.AllocationAlphabet.widths
#print axioms IPFSLogic.Tests.AllocationAlphabet.labels
#print axioms IPFSLogic.Tests.AllocationAlphabet.counts
#print axioms IPFSLogic.Tests.AllocationAlphabet.negative
#print axioms IPFSLogic.Tests.AllocationAlphabet.return_order
#print axioms IPFSLogic.Tests.AllocationAlphabet.distinct
#print axioms IPFSLogic.Tests.AllocationAlphabet.ordinary
#print axioms IPFSLogic.Tests.AllocationAlphabet.lexical
#print axioms IPFSLogic.Tests.AllocationAlphabet.explicit
#print axioms IPFSLogic.Tests.AllocationAlphabet.supports
#print axioms IPFSLogic.Tests.AllocationAlphabet.jointly
#print axioms IPFSLogic.Tests.AllocationAlphabet.wrong_order
#print axioms IPFSLogic.Tests.AllocationAlphabet.missing
#print axioms IPFSLogic.Tests.AllocationAlphabet.extra
#print axioms IPFSLogic.Tests.AllocationAlphabet.tie
#print axioms IPFSLogic.Tests.AllocationAlphabet.invalid
#print axioms IPFSLogic.Tests.AllocationAlphabet.alias
end VerifyCalibration

section VerifyTransport

/- One choice blocks another question. An independent repetition can be
   legitimate, and a second optimum has to differ in a named output.
   Losing a row or a repeated slot fails the capacity test. -/
set_option autoImplicit false
namespace IPFSLogic.Tests.Transport
open Assignment AssignmentAudit

def a : Ticket := (0,4)
def b : Ticket := (1,0)
def x : Offer := ⟨a,0⟩
def y : Offer := ⟨b,1⟩
def z : Offer := ⟨b,9⟩
def rows : List Row := [⟨y,[x,y]⟩,⟨x,[x,z]⟩]
def pair : IPFSLogic.AssignmentAudit.Claim := ⟨3,true,rows,[a,b],1,[y,x]⟩

theorem cover : verify pair = true := by decide
theorem optimum {items : List Offer} (h : feasible pair.rows pair.stock items) :
    1 ≤ total Offer.cost items := minimum_cost cover h
theorem just_one : Unique pair := (classification cover).mp rfl
theorem greedy : spend [x,x] [a,b] = false := by decide
theorem lost : spend [x] [a,b] = false := by decide
theorem over : spend [x,y,y] [a,b] = false := by decide
theorem omit_first : verify {pair with rows := [⟨x,[x,z]⟩]} = false := by decide
theorem reorder : verify {pair with stock := [b,a]} = true := by decide
theorem wrongCost : verify {pair with cost := 0} = false := by decide
theorem weakScale : verify {pair with scale := 0} = false := by decide
theorem wrongFee : verify {pair with stock := [(0,1),b]} = false := by decide
theorem absent : verify {pair with rows := [⟨y,[x]⟩,⟨x,[x,z]⟩]} = false := by decide
theorem notBest : verify {pair with scale := 1, rows := [⟨x,[x,y]⟩,⟨z,[x,z]⟩], cost := 9, other := [x,z]} = false := by decide

def repeated : IPFSLogic.AssignmentAudit.Claim := ⟨4,true,[⟨x,[x,z]⟩,⟨x,[x,z]⟩],[a,a],0,[x,x]⟩
theorem twice : verify repeated = true := by decide
theorem lostCopy : verify {repeated with stock := [a]} = false := by decide
theorem copyCount : total (fun d : Offer => multiplicity 0 d.ticket) (selected repeated.rows) = 2 := rfl

def u : Offer := ⟨(0,0),0⟩
def v : Offer := ⟨(1,0),0⟩
def tied : IPFSLogic.AssignmentAudit.Claim := ⟨3,false,[⟨u,[u,v]⟩,⟨v,[u,v]⟩],[u.ticket,v.ticket],0,[v,u]⟩
theorem both : verify tied = true := by decide
theorem ambiguous : ¬ Unique tied := fun h => nomatch (classification both).mpr h
theorem falseUnique : verify {tied with strict := true,other := [u,v]} = false := by decide
theorem noSecond : verify {tied with other := [u,v]} = false := by decide
theorem badSecond : verify {tied with other := [v,v]} = false := by decide
theorem paidTwice : verify {pair with strict := false,other := [x,z]} = false := by decide
theorem shortOther : verify {tied with other := [v]} = false := by decide
theorem fullOther : feasible tied.rows tied.stock [v,u] := (two both rfl).1

end IPFSLogic.Tests.Transport

#print axioms IPFSLogic.Tests.Transport.cover
#print axioms IPFSLogic.Tests.Transport.optimum
#print axioms IPFSLogic.Tests.Transport.just_one
#print axioms IPFSLogic.Tests.Transport.greedy
#print axioms IPFSLogic.Tests.Transport.lost
#print axioms IPFSLogic.Tests.Transport.over
#print axioms IPFSLogic.Tests.Transport.omit_first
#print axioms IPFSLogic.Tests.Transport.reorder
#print axioms IPFSLogic.Tests.Transport.wrongCost
#print axioms IPFSLogic.Tests.Transport.weakScale
#print axioms IPFSLogic.Tests.Transport.wrongFee
#print axioms IPFSLogic.Tests.Transport.absent
#print axioms IPFSLogic.Tests.Transport.notBest
#print axioms IPFSLogic.Tests.Transport.twice
#print axioms IPFSLogic.Tests.Transport.lostCopy
#print axioms IPFSLogic.Tests.Transport.copyCount
#print axioms IPFSLogic.Tests.Transport.both
#print axioms IPFSLogic.Tests.Transport.ambiguous
#print axioms IPFSLogic.Tests.Transport.falseUnique
#print axioms IPFSLogic.Tests.Transport.noSecond
#print axioms IPFSLogic.Tests.Transport.badSecond
#print axioms IPFSLogic.Tests.Transport.paidTwice
#print axioms IPFSLogic.Tests.Transport.shortOther
#print axioms IPFSLogic.Tests.Transport.fullOther
end VerifyTransport

section VerifyTimed

/- Synthetic clauses only. Review and clock premises are not facts. -/
set_option autoImplicit false
set_option maxRecDepth 16000
set_option maxHeartbeats 6000000
namespace IPFSLogic.Tests.Timed
open USCode USCode.TimedTape USCode.Surface USCode.PeriodSite

def raw := w "A may file within two days after R."
def phrase : WordDurations.Term := ⟨⟨.within,false,2,.day,.after⟩,.single,false,false,false⟩
def frame : Quantity := .words phrase
def time : Deadline.Window := ⟨.post,5,.closed 4 5⟩
def allow : ClauseTape.Sign := .modal ⟨.may,false⟩
def span : ClauseTape.Sign := .word ⟨.window,0,false,w "within"⟩
def post : ClauseTape.Sign := .word ⟨.later,0,false,w "after"⟩
def target : Plan :=
  ⟨[⟨w "A ",.mark allow⟩,
    ⟨w " file ",.period frame [(0,span),(16,post)]⟩],w " R."⟩
def token := w "PT1\tA \tC+P-FN:0:0\t file \tW.~~.w~da2/1=~w0/17=~l0\t R."
def planC : ClauseTape.Plan :=
  ⟨[⟨w "A ",allow⟩,⟨w " file ",span⟩,⟨w " two days ",post⟩],w " R."⟩
def planP : WordDurations.Passage := ⟨[⟨w "A may file ",phrase⟩],w " R."⟩
def law : StatuteIndex.Source := ⟨"d","e",raw⟩
def atLaw : Passage.Place := ⟨"d","e",0,35⟩
def trigger : Passage.Place := ⟨"d","e",33,34⟩
def cue : ClauseSites.Candidate :=
  ⟨⟨atLaw,planC,⟨0,2,allow⟩⟩,⟨false,.permission⟩⟩
def start : WindowReading.Address := ⟨cue,.written planP,⟨0,11,frame⟩⟩
def c : WindowReading.Context :=
  ⟨law,atLaw,raw,law,"ticks-1",⟨Deadline.ticks .day,none⟩⟩
def reading : WindowReading.Choice := ⟨trigger,w "R",3,false,"ticks-1",.performance,time⟩
def x : WindowReading.Entry := ⟨start,reading⟩
def y : WindowReading.Entry := ⟨start,{ reading with placement := .assessment }⟩

theorem original : render target = raw := by decide
theorem wire : encode target = token := by decide
theorem exposed : (inventory target).cues = [(2,allow),(11,span),(27,post)] := by decide
theorem amount : (inventory target).numbers = [(11,frame)] := by decide
theorem rebuild : pack raw (inventory target) = some target := by decide
theorem simultaneous : ClauseTape.render planC = WordDurations.render planP := by decide
theorem sized : raw.length = 35 := by decide
theorem numbered : (Tape.written planP).spots = [start.period] := by decide
theorem stop : start.period.stop = 32 := by decide
theorem earlier : (Tape.written ⟨[⟨[],phrase⟩,⟨[32],phrase⟩],[]⟩).spots =
    [⟨0,0,frame⟩,⟨1,22,frame⟩] := by decide
theorem across : combine 2 [(10,frame)] [(3,.digits phrase.value)] =
    [(3,.digits phrase.value),(10,frame)] := rfl
theorem no_intersection :
    stitch 2 0 raw ⟨[(2,allow)],[(3,frame)]⟩ [] = none := by decide
theorem no_crossing : withinPeriod 5 10 [(8,post)] [] = none := by decide
theorem covered : withinPeriod 5 13 [(5,span),(13,post)] [] = some ([(0,span)],[(13,post)]) := by decide
theorem ungrounded : frame.seek ⟨Deadline.ticks .hour,none⟩ 3 false = none := by decide
theorem unresolved :
    (Quantity.words {phrase with omitSundays := true}).seek c.clocks 3 false = none :=
  exception_preserved _ rfl _ _ _
theorem dates : frame.seek c.clocks 3 false = some time := by decide
theorem count_event : frame.seek c.clocks 3 true = some ⟨.post,5,.closed 3 5⟩ := by decide
theorem alternative : frame.seek c.clocks 3 true ≠ some time := by decide
theorem missing_policy : ¬ WindowReading.basis {c with policy := ""} {reading with calendar := ""} := by decide
theorem wrong_trigger : ¬ WindowReading.basis c {reading with quote := w "Q"} := by decide
theorem changed_edition : ¬ WindowReading.basis
    {c with reference := {law with edition := "new"}}
    {reading with trigger := {trigger with edition := "new"}} := by decide
theorem changed_origin : ¬ WindowReading.basis
    {c with reference := {law with material := raw ++ [33]}} reading := by decide
theorem accepted_input : WindowReading.basis c reading := by decide
theorem wrong_calendar : ¬ WindowReading.basis c {reading with calendar := "other"} := by decide
theorem different (choices : List WindowReading.Entry) :
    ¬ ReadingIndex.Selected (WindowReading.book c choices) [y] x :=
  WindowReading.placements (by decide)
theorem silence : WindowReading.book c [] = [] := rfl
theorem whole (valid : forward raw = some target) : inverse token = some raw :=
  wire ▸ (paired valid).2.2
theorem marker_erasure (valid : forward raw = some target) :
    inverse (w "PT1\tA \tC+P-FN:0:0\t file \tW.~~.w~da2/1=~w0\t R.") ≠ some raw :=
  fun h => (by decide : token ≠ w "PT1\tA \tC+P-FN:0:0\t file \tW.~~.w~da2/1=~w0\t R.")
    (wire.symm.trans (no_hidden_edits valid h))

end IPFSLogic.Tests.Timed

#print axioms IPFSLogic.Tests.Timed.original
#print axioms IPFSLogic.Tests.Timed.wire
#print axioms IPFSLogic.Tests.Timed.exposed
#print axioms IPFSLogic.Tests.Timed.amount
#print axioms IPFSLogic.Tests.Timed.rebuild
#print axioms IPFSLogic.Tests.Timed.simultaneous
#print axioms IPFSLogic.Tests.Timed.sized
#print axioms IPFSLogic.Tests.Timed.numbered
#print axioms IPFSLogic.Tests.Timed.stop
#print axioms IPFSLogic.Tests.Timed.earlier
#print axioms IPFSLogic.Tests.Timed.across
#print axioms IPFSLogic.Tests.Timed.no_intersection
#print axioms IPFSLogic.Tests.Timed.no_crossing
#print axioms IPFSLogic.Tests.Timed.covered
#print axioms IPFSLogic.Tests.Timed.ungrounded
#print axioms IPFSLogic.Tests.Timed.unresolved
#print axioms IPFSLogic.Tests.Timed.dates
#print axioms IPFSLogic.Tests.Timed.count_event
#print axioms IPFSLogic.Tests.Timed.alternative
#print axioms IPFSLogic.Tests.Timed.missing_policy
#print axioms IPFSLogic.Tests.Timed.wrong_trigger
#print axioms IPFSLogic.Tests.Timed.changed_edition
#print axioms IPFSLogic.Tests.Timed.changed_origin
#print axioms IPFSLogic.Tests.Timed.accepted_input
#print axioms IPFSLogic.Tests.Timed.wrong_calendar
#print axioms IPFSLogic.Tests.Timed.different
#print axioms IPFSLogic.Tests.Timed.silence
#print axioms IPFSLogic.Tests.Timed.whole
#print axioms IPFSLogic.Tests.Timed.marker_erasure
end VerifyTimed

section VerifyWritten

set_option autoImplicit false
set_option maxHeartbeats 3400000
set_option maxRecDepth 7000
namespace IPFSLogic.Tests.Written
open USCode USCode.WordDurations
open USCode.Surface (w)

def joint21 : Term := ⟨⟨.within,false,21,.day,.after⟩,.dash,false,false,false⟩
def journal : Term := ⟨⟨.within,false,10,.day,.after⟩,.single,false,true,true⟩
def example21 : Passage := ⟨[⟨w "If ",joint21⟩],w " that."⟩

theorem small : Cardinals.read (w "four days") = some ⟨4,.single,false⟩ := by decide
theorem separated : Cardinals.read (w "twenty five Years") = some ⟨25,.space,false⟩ := by decide
theorem hours : Cardinals.read (w "forty-eight hours") = some ⟨48,.dash,false⟩ := by decide
theorem cap : Cardinals.read (w "Ninety-nine days") = some ⟨99,.dash,true⟩ := by decide
theorem few : Cardinals.read (w "zero") = none := by decide
theorem invalid : Cardinals.read (w "FOUR") = none := by decide
theorem ordinal : Cardinals.read (w "second") = none := by decide
theorem twenty : Cardinals.read (w "twenty years") = some ⟨20,.single,false⟩ := by decide
theorem old_age : inspect (w "thirty five Years,") =
    some ⟨⟨.plain,false,35,.year,.implicitBase⟩,.space,false,true,false⟩ := by decide
theorem shorter : inspect (w "within forty-eight hours for") =
    some ⟨⟨.within,false,48,.hour,.implicitBase⟩,.dash,false,false,false⟩ := by decide
theorem hyphen : inspect (w "within twenty-one days after receipt") = some joint21 := by decide
theorem twenty_one_key : code joint21 = w "-~~.w~da21" := by decide
theorem two_spellings : code joint21 ≠ code {joint21 with joint := .space} := by decide
theorem same_time : joint21.value = ({joint21 with joint := .space} : Term).value := rfl
theorem sundays : inspect (w "within ten Days (Sundays excepted) after it") =
    some journal := by decide
theorem exception_key : code journal = w ".~^Sw~da10" := by decide
theorem exception_mask : journal.resolve ⟨Deadline.ticks .day,none⟩ 0 false = none :=
  no_automatic_clock _ rfl _ _ _
theorem plain_calendar : (joint21.resolve ⟨Deadline.ticks .day,none⟩ 8 false).map
    Deadline.Window.boundary = some 29 := by decide
theorem wrong_calendar : joint21.resolve ⟨Deadline.ticks .hour,none⟩ 8 false = none := by decide
theorem parse : forward (w "If within twenty-one days after that.") = some example21 := by decide
theorem restore : inverse (w "WQ1\tIf \t-~~.w~da21\t that.") =
    some (w "If within twenty-one days after that.") := by decide
theorem mismatch : readCode (w "-~~.w~da10") = none := by decide
theorem missing_joint : readCode (w ".~~.w~da21") = none := by decide
theorem zero : readCode (w ".~~.0~h00") = none := by decide
theorem sign : readCode (w "+~~.w~da21") = none := by decide
theorem extra : readCode (w ".~~SH~ha10") = none := by decide
theorem different_unit : readCode (w ".~~Sw~ha10") = none := by decide
theorem duplicate : inverse (w "WQ1\twithin twenty-one days after\t-~~.w~da21\t") = none := by decide
theorem lone : forward (w "within one days") = none := by decide
theorem numbered : forward (w "fourth day") = none := by decide
theorem dates : forward (w "the 3d day of January") = none := by decide
theorem compound_year : forward (w "twenty-one-year period") = none := by decide
theorem lost_scale : forward (w "one hundred and twenty one days") = none := by decide
theorem mixed : forward (w "9 hundred five years") = none := by decide
theorem bare_label : inverse (w "WQ1\twithin ten days") = none := by decide
theorem ordinal_unit : inspect (w "four daysx") = none := by decide
theorem not_weakened : inspect (w "not more than two years") =
    some ⟨⟨.notMore,false,2,.year,.implicitBase⟩,.single,false,false,false⟩ := by decide

end IPFSLogic.Tests.Written

#print axioms IPFSLogic.Tests.Written.small
#print axioms IPFSLogic.Tests.Written.separated
#print axioms IPFSLogic.Tests.Written.hours
#print axioms IPFSLogic.Tests.Written.cap
#print axioms IPFSLogic.Tests.Written.few
#print axioms IPFSLogic.Tests.Written.invalid
#print axioms IPFSLogic.Tests.Written.ordinal
#print axioms IPFSLogic.Tests.Written.twenty
#print axioms IPFSLogic.Tests.Written.old_age
#print axioms IPFSLogic.Tests.Written.shorter
#print axioms IPFSLogic.Tests.Written.hyphen
#print axioms IPFSLogic.Tests.Written.twenty_one_key
#print axioms IPFSLogic.Tests.Written.two_spellings
#print axioms IPFSLogic.Tests.Written.same_time
#print axioms IPFSLogic.Tests.Written.sundays
#print axioms IPFSLogic.Tests.Written.exception_key
#print axioms IPFSLogic.Tests.Written.exception_mask
#print axioms IPFSLogic.Tests.Written.plain_calendar
#print axioms IPFSLogic.Tests.Written.wrong_calendar
#print axioms IPFSLogic.Tests.Written.parse
#print axioms IPFSLogic.Tests.Written.restore
#print axioms IPFSLogic.Tests.Written.mismatch
#print axioms IPFSLogic.Tests.Written.missing_joint
#print axioms IPFSLogic.Tests.Written.zero
#print axioms IPFSLogic.Tests.Written.sign
#print axioms IPFSLogic.Tests.Written.extra
#print axioms IPFSLogic.Tests.Written.different_unit
#print axioms IPFSLogic.Tests.Written.duplicate
#print axioms IPFSLogic.Tests.Written.lone
#print axioms IPFSLogic.Tests.Written.numbered
#print axioms IPFSLogic.Tests.Written.dates
#print axioms IPFSLogic.Tests.Written.compound_year
#print axioms IPFSLogic.Tests.Written.lost_scale
#print axioms IPFSLogic.Tests.Written.mixed
#print axioms IPFSLogic.Tests.Written.bare_label
#print axioms IPFSLogic.Tests.Written.ordinal_unit
#print axioms IPFSLogic.Tests.Written.not_weakened
end VerifyWritten

section VerifyFocus
set_option autoImplicit false
set_option maxHeartbeats 1500000
namespace IPFSLogic.Tests.Focus
open ProbeFocus Conditions Norms Constitution.DurationIndex Constitution
open USCode.Surface

def years : Probe := .quantity "years" .above 2
def elections : Probe := .quantity "elections" .above 2
def passed := positive "passed"
def long := Gate.check years
def often := Gate.check elections
def eligibility := Gate.both (.opposite passed) long
def contest := Gate.both eligibility (.either often long)

def p : Frame := .first (.second (.opposite passed) .hole) (.either often long)
def r : Frame := .second eligibility (.optionB often .hole)

theorem first_site : openAt [.first,.second] contest = some ⟨p,years⟩ := by decide
theorem second_site : openAt [.second,.optionB] contest = some ⟨r,years⟩ := by decide
theorem sibling_value : (openAt [.second,.optionA] contest).map Hit.leaf = some elections := by decide
theorem same_cap : elections ≠ years := by decide
theorem different : p ≠ r := by decide
theorem same_tree : p.put years = r.put years := rfl
theorem path_not_default : openAt [] contest = none := by decide
theorem terminator : openAt [.first,.second,.deny] contest = none := by decide
theorem bad_connective : openAt [.second,.second] contest = none := by decide
theorem sign_required : openAt [.first,.first] contest = none := by decide
theorem negative : (openAt [.first,.first,.deny] contest).map Hit.leaf = some (.fact "passed") := by decide
theorem output_label : openAt [] .unconditional = none := by decide
theorem other_side : openAt [.optionA] (.both long often) = none := by decide
theorem null_count : r.context (fun _ => .unknown) .yes = .unknown := by decide
theorem negated_false : p.context (fun _ => .yes) .yes = .no := by decide
theorem short : p.context (fun _ => .unknown) .no = .no := by decide

def variableYears (v : Observation) : Probe → Observation := fun a =>
  if a = years then v else .unknown

theorem unobserved : evaluate (variableYears .unknown) eligibility = .unknown := by decide
theorem no_estimate : evaluate (variableYears .yes) eligibility = .unknown := by decide
theorem exception : evaluate (variableYears .no) eligibility = .no := by decide
theorem certified : Conditions.Program.infer (variableYears .no) eligibility .no = true :=
  Conditions.Program.infer_iff.mpr exception
theorem replace_one : p.put elections = .both (.both (.opposite passed) often) (.either often long) := rfl

def prop : Reading := .named "duration"
def counted : Reading := .measured "duration" .year .atLeast
theorem fact_key : prop.target 7 = prop.target 3 := rfl
theorem distinct_limits : counted.target 7 ≠ counted.target 3 := by decide
theorem same_word : prop.target 7 ≠ counted.target 7 := by decide
theorem no_lost_period : DurationTable.index.length - DurationTable.sites.length = 2 := by decide
theorem dual_term : (DurationTable.index.filter fun c => c.ref == ⟨.article 2,some 1,1⟩ &&
    c.start == 128).map Candidate.bearer = ["President","VicePresident"] := by decide
theorem exception_clock : (DurationTable.index.filter fun c =>
    c.label == w ".~^Sw~da10").map Candidate.ordinal = [1,2] := by decide
theorem repeated_text : (DurationTable.index.filter fun c =>
    c.label == w "-~~.w~da21").map Candidate.start = [744,851] := by decide
theorem separate_days : (DurationTable.index.filter fun c =>
    c.label == w "-~~.w~da21").map Candidate.reading =
    [.measured "decisionDaysFromReceipt" .day .atMost,
     .measured "decisionDaysFromRequiredAssembly" .day .atMost] := by decide

end IPFSLogic.Tests.Focus

#print axioms IPFSLogic.Tests.Focus.first_site
#print axioms IPFSLogic.Tests.Focus.second_site
#print axioms IPFSLogic.Tests.Focus.sibling_value
#print axioms IPFSLogic.Tests.Focus.same_cap
#print axioms IPFSLogic.Tests.Focus.different
#print axioms IPFSLogic.Tests.Focus.same_tree
#print axioms IPFSLogic.Tests.Focus.path_not_default
#print axioms IPFSLogic.Tests.Focus.terminator
#print axioms IPFSLogic.Tests.Focus.bad_connective
#print axioms IPFSLogic.Tests.Focus.sign_required
#print axioms IPFSLogic.Tests.Focus.negative
#print axioms IPFSLogic.Tests.Focus.output_label
#print axioms IPFSLogic.Tests.Focus.other_side
#print axioms IPFSLogic.Tests.Focus.null_count
#print axioms IPFSLogic.Tests.Focus.negated_false
#print axioms IPFSLogic.Tests.Focus.short
#print axioms IPFSLogic.Tests.Focus.unobserved
#print axioms IPFSLogic.Tests.Focus.no_estimate
#print axioms IPFSLogic.Tests.Focus.exception
#print axioms IPFSLogic.Tests.Focus.certified
#print axioms IPFSLogic.Tests.Focus.replace_one
#print axioms IPFSLogic.Tests.Focus.fact_key
#print axioms IPFSLogic.Tests.Focus.distinct_limits
#print axioms IPFSLogic.Tests.Focus.same_word
#print axioms IPFSLogic.Tests.Focus.no_lost_period
#print axioms IPFSLogic.Tests.Focus.dual_term
#print axioms IPFSLogic.Tests.Focus.exception_clock
#print axioms IPFSLogic.Tests.Focus.repeated_text
#print axioms IPFSLogic.Tests.Focus.separate_days
end VerifyFocus

section VerifySenate

set_option autoImplicit false
set_option maxRecDepth 12000
set_option maxHeartbeats 4600000
namespace IPFSLogic.Tests.Senate
open USCode USCode.ReferenceTape USCode.SenateCredentials
open Constitution.Senate

/- July 119-102, usc02.xml content/p for 2 USC 1, 1a, 1b.
   Indexed body ranges [36,416), [44,240), [51,142) count UTF-8
   bytes after the headings in ipfs_uscode 91ca1838. Query 851 is
   distinct from table-of-contents query 832 for the same key.
   The one-key fixture cannot establish global uniqueness by itself. -/
def ed := "55c8d19543c4a972a33e33532b592ac3984c83fdcb04de9f5a64ef1f8483d300"

/-- The fixture bodies are ASCII. The transport for Unicode uses real
    scalars. None of these three bodies contains a non-ASCII byte. -/
def ascii (s : String) : Text :=
  s.toUTF8.data.toList.map (fun b => Char.ofNat b.toNat)

def body1 := ascii "At the regular election held in any State next preceding the expiration of the term for which any Senator was elected to represent such State in Congress, at which election a Representative to Congress is regularly by law to be chosen, a United States Senator from said State shall be elected by the people thereof for the term commencing on the 3d day of January next thereafter."
def bodyA := ascii "It shall be the duty of the executive of the State from which any Senator has been chosen to certify his election, under the seal of the State, to the President of the Senate of the United States."
def graphB := ascii "The certificate mentioned in shall be countersigned by the secretary of state of the State."
def houseB := ascii "The certificate mentioned in section 1a of this title shall be countersigned by the secretary of state of the State."
def cite : Mark :=
  ⟨29,⟨ed,⟨1,4992⟩,some prior,none⟩,ascii "section 1a of this title"⟩

def timing : Input :=
  ⟨ed,"sha256:0ed1946758082c994f06c68a024129a91ca00c817b4e4eb3b2756e51bab795ab",
    SenateCalendar.statute,⟨1,4949⟩,body1,body1,[]⟩
def stateSeal : Input :=
  ⟨ed,"sha256:65e2eebb08f7a285947a8397bb00a04c9c2c5dec7a6a3d27b097b470da608ca5",
    prior,⟨1,4972⟩,bodyA,bodyA,[]⟩
def sign : Input :=
  ⟨ed,"sha256:3ddc420f97d10397e93189b951dcd7e838134db0f4aecd8a1592967408a942b9",
    following,⟨1,4987⟩,graphB,houseB,[cite]⟩

def index : Reference.Index :=
  fun k => if k = ⟨ed,.identifier,prior⟩ then [stateSeal.site] else []
def edit : List Piece :=
  [.copy (ascii "The certificate mentioned in "),
   .reference cite.ref cite.label,.space [] [' '],
   .copy (ascii "shall be countersigned by the secretary of state of the State.")]
def file : Packet := ⟨stateSeal,sign,[.copy bodyA],edit,cite⟩
theorem unedited (a : Input) (same : a.indexed = a.official) (empty : a.marks = []) :
    Aligned a [.copy a.indexed] := by
  refine ⟨PassageBank.append_done _,(PassageBank.append_done _).trans same,empty.symm,?_⟩
  intro p h
  cases h with
  | head => exact True.intro
  | tail _ no => cases no

theorem first : Aligned timing [.copy body1] := unedited timing rfl rfl

theorem body : Aligned sign edit := by
  refine ⟨rfl,rfl,rfl,?_⟩
  intro p h
  cases h with
  | head => exact True.intro
  | tail _ h => cases h with
    | head => exact ⟨rfl,rfl,by decide,by decide⟩
    | tail _ h => cases h with
      | head => exact ⟨rfl,rfl⟩
      | tail _ h => cases h with
        | head => exact True.intro
        | tail _ no => cases no

theorem signed : Joined index file :=
  ⟨rfl,rfl,by decide,rfl,by decide,unedited stateSeal rfl rfl,
    rfl,rfl,body,.head _,by decide⟩
theorem stored : restore sign edit graphB = some houseB := (linked_views signed).2.1
theorem initial : project sign edit houseB = some graphB := (linked_views signed).1
/-- A toy pair with one Greek character before the pointer. Unicode
    offsets and UTF-8 offsets disagree here by one. A control also moves
    the reference to the byte position and changes its order. -/
def selected : Mark := ⟨1,cite.ref,['x']⟩
def greeting : Input :=
  {sign with indexed := ['α',' ','β'], official := ['α','x','β'], marks := [selected]}
def answer : List Piece :=
  [.copy ['α'],.reference selected.ref ['x'],.space [' '] [],.copy ['β']]
theorem Unicode : ReferenceWeave.complete greeting = some answer := by decide
theorem movedByte :
    ReferenceWeave.complete {greeting with marks := [{selected with offset := 2}]} = none :=
  by decide
theorem addedGlyph :
    ReferenceWeave.complete {greeting with indexed := ['α','γ','β']} = none := by decide
theorem droppedGlyph :
    ReferenceWeave.complete {greeting with indexed := ['α']} = none := by decide
theorem doubledHole : ReferenceWeave.complete
    {greeting with official := ['α','x','x','β'], marks := [selected,{selected with offset := 2}]} = none := by decide
theorem otherOccurrence : ¬Joined index
    {file with citation := { cite with ref := { cite.ref with origin := ⟨1,4902⟩ } }} := by
  intro h
  have seen := (from_body h).1
  have place : ∀ m ∈ sign.marks, m.ref.origin.ordinal = 4992 := by
    intro m mem
    cases mem with
    | head => rfl
    | tail _ no => cases no
  have bad : (4902 : Nat) = 4992 := place _ seen
  exact (by decide : (4902 : Nat) ≠ 4992) bad
theorem repeated : ¬Joined (fun _ => [stateSeal.site,stateSeal.site]) file := by
  intro h
  have single := (from_body h).2.2
  change [stateSeal.site,stateSeal.site] = [stateSeal.site] at single
  cases single
theorem moved : ¬Aligned {sign with marks := [{cite with offset := 28}]} edit := by
  intro h
  have mh := body.2.2.1.symm.trans h.2.2.1
  have failed := congrArg (fun v : List Mark => v.map Mark.offset) mh
  change [29] = [28] at failed
  have numeric : (29 : Nat) = 28 := congrArg (fun zs => zs.headD 0) failed
  exact (by decide : (29 : Nat) ≠ 28) numeric
theorem lostWord :
    ¬Aligned {sign with indexed := ascii "x" ++ graphB}
      (.space ['x'] [] :: edit) := by
  intro h
  have hidden := (h.2.2.2 (.space ['x'] []) (.head _)).1
  exact (by decide : ink ['x'] ≠ []) hidden
theorem lostLink : ¬Aligned sign [.copy graphB] := by
  intro h
  have bad := h.2.2.1
  change ([] : List Mark) = [cite] at bad
  cases bad
theorem wrongEdition : ¬Aligned {sign with edition := "another edition"} edit := by
  intro h
  have bad := (h.2.2.2 (.reference cite.ref cite.label) (.tail _ (.head _))).1
  exact (by decide : ed ≠ "another edition") bad
theorem sameWordWrongReference : ¬Links index sign edit {cite with offset := 80} stateSeal.site :=
  cannot_guess (by
    intro seen
    have loc : ∀ m ∈ sign.marks, m.offset = 29 := by
      intro m mem
      cases mem with
      | head => rfl
      | tail _ no => cases no
    have bad : (80 : Nat) = 29 := loc _ seen
    exact (by decide : (80 : Nat) ≠ 29) bad)

def old : Docket := ⟨10,9,.yes,.yes,.no⟩
def new : Docket := {old with opens := 10}
theorem savedElectionNewVacancy :
    (regular new.valid 9).byWhom = .legislature ∧
    (read new).executiveWrit = .active ∧ (read new).limit = .popularFillAsDirected :=
  two_dates (chosen := 9) (x := new) (show 9 < 10 by decide) (by decide) rfl
theorem earlier : (read old).executivePower = .active ∧
    (read old).limit = .legislatureMeets := ⟨rfl,rfl⟩
theorem cannotAppoint (s t : State) : ¬Act new .appoint s t := by
  intro step
  have bad := (appointment_is_not_a_writ step).2
  cases bad
theorem uncertainty :
    (read {new with authorization := .unknown}).executivePower = .undecided := rfl
theorem distinctActions :
    Act {new with authorization := .yes} .appoint ⟨.openSeat,false⟩ ⟨.interim,false⟩ :=
  .temporary rfl
theorem endpoint (s : State) :
    ¬Act new (.close .legislatureMeets) s ⟨.ended,s.issued⟩ := by
  intro step
  have bad := end_event (x := new) (by decide) step
  cases bad
theorem thresholds :
    senator ⟨30,9,.yes⟩ = .active ∧ senator ⟨29,9,.yes⟩ = .inactive ∧
    senator ⟨30,8,.yes⟩ = .inactive ∧ senator ⟨30,9,.unknown⟩ = .undecided ∧
    elector .unknown = .undecided := by decide

/-- A deliberately artificial calendar separating the attachment choices. -/
def cal : SenateCalendar.Calendar where
  regular := fun s t => s = 4 ∧ (t = 2 ∨ t = 3)
  representativeRegularlyDue := fun s t => s = 4 ∧ t = 2
  startJanThree := fun n => 2*n
  noonJanThree := fun n => 2*n+1
  beforeNoon := fun _ => Nat.lt_succ_self _
  ordered := by
    intro i j h
    have le := Nat.mul_le_mul_left 2 (show i+1 ≤ j from h)
    rw [Nat.mul_succ] at le
    exact le

def seat : SenateCalendar.Term := ⟨4,7,3,True⟩
theorem qualifying : SenateCalendar.Election cal seat .lastQualifying 2 := by
  refine ⟨True.intro,⟨by decide,⟨rfl,.inl rfl⟩,fun _ => ⟨rfl,rfl⟩⟩,⟨rfl,rfl⟩,?_⟩
  intro other ok
  exact Nat.le_of_eq (ok.2.2 rfl).2
theorem strict : ¬SenateCalendar.Election cal seat .lastRegular 2 :=
  (SenateCalendar.disagreement (u := 3) qualifying (by decide)
    (by decide) ⟨rfl,.inr rfl⟩).2
theorem sameMorning : ¬SenateCalendar.FollowingYear cal 6 3 :=
  fun h => Nat.lt_irrefl 6 h.1

end IPFSLogic.Tests.Senate

#print axioms IPFSLogic.Tests.Senate.unedited
#print axioms IPFSLogic.Tests.Senate.first
#print axioms IPFSLogic.Tests.Senate.body
#print axioms IPFSLogic.Tests.Senate.signed
#print axioms IPFSLogic.Tests.Senate.stored
#print axioms IPFSLogic.Tests.Senate.initial
#print axioms IPFSLogic.Tests.Senate.Unicode
#print axioms IPFSLogic.Tests.Senate.movedByte
#print axioms IPFSLogic.Tests.Senate.addedGlyph
#print axioms IPFSLogic.Tests.Senate.droppedGlyph
#print axioms IPFSLogic.Tests.Senate.doubledHole
#print axioms IPFSLogic.Tests.Senate.otherOccurrence
#print axioms IPFSLogic.Tests.Senate.repeated
#print axioms IPFSLogic.Tests.Senate.moved
#print axioms IPFSLogic.Tests.Senate.lostWord
#print axioms IPFSLogic.Tests.Senate.lostLink
#print axioms IPFSLogic.Tests.Senate.wrongEdition
#print axioms IPFSLogic.Tests.Senate.sameWordWrongReference
#print axioms IPFSLogic.Tests.Senate.savedElectionNewVacancy
#print axioms IPFSLogic.Tests.Senate.earlier
#print axioms IPFSLogic.Tests.Senate.cannotAppoint
#print axioms IPFSLogic.Tests.Senate.uncertainty
#print axioms IPFSLogic.Tests.Senate.distinctActions
#print axioms IPFSLogic.Tests.Senate.endpoint
#print axioms IPFSLogic.Tests.Senate.thresholds
#print axioms IPFSLogic.Tests.Senate.qualifying
#print axioms IPFSLogic.Tests.Senate.strict
#print axioms IPFSLogic.Tests.Senate.sameMorning
end VerifySenate

section VerifyTimes

set_option autoImplicit false
set_option maxHeartbeats 2200000
set_option maxRecDepth 5000
namespace IPFSLogic.Tests.Times
open USCode USCode.Deadline USCode.Durations TimeBand
open USCode.Surface (w)

def d : Value := ⟨.within,false,60,.day,.after⟩
def p : Durations.Passage := ⟨[⟨w "act ",d⟩],w " that;"⟩
def r : Request := ⟨d,3,false⟩

theorem digits : numeral (w "1000") = some 1000 := by decide
theorem leadingZero : numeral (w "010") = none := by decide
theorem tooMany : numeral (w "12345") = none := by decide
theorem malformed : numeral (w "2x") = none := by decide
theorem code_order : code d = w "w~da60" := by decide
theorem unknown_unit : readCode (w "w~xa60") = none := by decide
theorem business_days :
    readCode (w "w~Ba60") = some {d with unit := .businessDay} := by decide
theorem singular : phrase {d with quantity := 1} = w "within 1 day after" := by decide
theorem plural : phrase d = w "within 60 days after" := by decide
theorem locate : inspect (w "Not later than 6 months after the") =
    some ⟨.latest,true,6,.month,.after⟩ := by decide
theorem false_unit : inspect (w "2 daysx") = none := by decide
theorem grouped : inspect (w "6,000 days") = none := by decide
theorem priorTo : inspect (w "at least 3 days prior to noon") =
    some ⟨.atLeast,false,3,.day,.prior⟩ := by decide
theorem lexer : forward (w "act within 60 days after that;") = some p := by decide
theorem remote : inverse (encode p) = some (w "act within 60 days after that;") :=
  (paired lexer).2.2
theorem noncanonical : inverse (w "QT1\tact \tw~da060\t that;") = none := by decide
theorem omitted : inverse (w "QT1\tact within 60 days after that;") = none := by decide
theorem elapsed : resolve (ticks .day) r = some ⟨.post,63,.closed 4 63⟩ := by decide
theorem inclusive :
    resolve (ticks .day) {r with includeAnchor := true} = some ⟨.post,63,.closed 3 63⟩ := by decide
theorem wrong_tick : resolve (ticks .year) r = none := by decide
theorem unspecified : resolve (ticks .day) {r with term := {d with relation := .ofWord}} = none :=
  by decide
theorem backwards :
    resolve (ticks .day) {r with term := {d with relation := .prior}} = none := by decide
theorem wrong_side : resolve (fun _ _ _ _ => some 2) r = none := by decide
theorem lead :
    resolve (ticks .day) ⟨⟨.atLeast,false,30,.day,.before⟩,50,true⟩ =
      some ⟨.prior,20,.closed 0 20⟩ := by decide
theorem lag :
    resolve (ticks .day) ⟨⟨.atLeast,false,30,.day,.after⟩,50,true⟩ =
      some ⟨.post,80,.onward 80⟩ := by decide
theorem earliestBefore :
    resolve (ticks .day) ⟨⟨.noEarlier,false,30,.day,.before⟩,50,true⟩ =
      some ⟨.prior,20,.onward 20⟩ := by decide
theorem notLimit : ¬fits (interval .post false 3 63 .span) 64 := by decide
theorem lastAllowed : fits (interval .post false 3 63 .span) 63 := by decide
theorem strictPrior : ¬fits (interval .prior false 3 0 .span) 3 := by decide
theorem previous : fits (interval .prior false 3 0 .span) 2 := by decide
theorem noBeforeZero : ¬fits (before 0) 0 := by decide
theorem reversed : ¬fits (.closed 10 7) 8 := by decide
theorem crossed :
    ∃ q : Claim Unit, happens q (.closed 0 60) () 0 ∧ ¬happens q (.closed 0 59) () 0 :=
  distinguished (d := 60) (by decide) (by decide)
theorem cannotSubstitute : ¬(∀ q : Claim Unit,
    Entails (happens q (.closed 0 60)) (happens q (.closed 0 59))) := by
  intro h
  have bad := (TimeBand.extensional _ _).mp h 60 (by decide)
  exact (by decide : ¬fits (.closed 0 59) 60) bad

open USCode.Disapproval

def situation : Setting Unit where
  mind := ⟨fun _ _ _ _ _ => True,fun _ _ _ _ => True,fun _ _ _ _ _ => False⟩
  category := fun _ => .nonprofitPrivate
  filedUnderA := fun _ _ _ => True
  decisionNotToApprove := fun _ _ _ i => i = 0
  statesWrittenObjections := fun _ _ _ i => i = 60
  practicableAssistance := fun _ _ extent _ i => extent = 11 ∧ i = 65
  compliantHearing := fun _ _ _ i => i = 80
  requiredExtent := fun _ _ _ => 11

def applicant : Application := ⟨7,92⟩

theorem model : rule situation applicant false () 0 := by
  intro t _ h
  have first : t = 0 := h.2.2
  cases first
  exact ⟨fun _ _ => ⟨60,by decide,rfl⟩,
    fun _ _ => ⟨65,Nat.zero_le _,rfl,rfl⟩,fun _ _ => ⟨80,Nat.zero_le _,rfl⟩⟩

theorem notAllWithin :
    ¬TDFOL.byTime 60 (situation.compliantHearing .assistantSecretary applicant) () 0 := by
  rintro ⟨i,hi,done⟩
  have eq : i = 80 := (Nat.zero_add i).symm.trans done
  exact (by decide : ¬80 ≤ 60) (eq ▸ hi)

theorem insufficient : ¬situation.practicableAssistance .assistantSecretary applicant 1 () 65 :=
  fun h => (by decide : (1 : Nat) ≠ 11) h.1

theorem open_trigger : ¬fits (sixty false) 0 := by decide
theorem inclusive_trigger : fits (sixty true) 0 := by decide
theorem shared_endpoint (keep : Bool) : fits (sixty keep) 60 := by
  cases keep <;> decide

end IPFSLogic.Tests.Times

#print axioms IPFSLogic.Tests.Times.digits
#print axioms IPFSLogic.Tests.Times.leadingZero
#print axioms IPFSLogic.Tests.Times.tooMany
#print axioms IPFSLogic.Tests.Times.malformed
#print axioms IPFSLogic.Tests.Times.code_order
#print axioms IPFSLogic.Tests.Times.unknown_unit
#print axioms IPFSLogic.Tests.Times.business_days
#print axioms IPFSLogic.Tests.Times.singular
#print axioms IPFSLogic.Tests.Times.plural
#print axioms IPFSLogic.Tests.Times.locate
#print axioms IPFSLogic.Tests.Times.false_unit
#print axioms IPFSLogic.Tests.Times.grouped
#print axioms IPFSLogic.Tests.Times.priorTo
#print axioms IPFSLogic.Tests.Times.lexer
#print axioms IPFSLogic.Tests.Times.remote
#print axioms IPFSLogic.Tests.Times.noncanonical
#print axioms IPFSLogic.Tests.Times.omitted
#print axioms IPFSLogic.Tests.Times.elapsed
#print axioms IPFSLogic.Tests.Times.inclusive
#print axioms IPFSLogic.Tests.Times.wrong_tick
#print axioms IPFSLogic.Tests.Times.unspecified
#print axioms IPFSLogic.Tests.Times.backwards
#print axioms IPFSLogic.Tests.Times.wrong_side
#print axioms IPFSLogic.Tests.Times.lead
#print axioms IPFSLogic.Tests.Times.lag
#print axioms IPFSLogic.Tests.Times.earliestBefore
#print axioms IPFSLogic.Tests.Times.notLimit
#print axioms IPFSLogic.Tests.Times.lastAllowed
#print axioms IPFSLogic.Tests.Times.strictPrior
#print axioms IPFSLogic.Tests.Times.previous
#print axioms IPFSLogic.Tests.Times.noBeforeZero
#print axioms IPFSLogic.Tests.Times.reversed
#print axioms IPFSLogic.Tests.Times.crossed
#print axioms IPFSLogic.Tests.Times.cannotSubstitute
#print axioms IPFSLogic.Tests.Times.model
#print axioms IPFSLogic.Tests.Times.notAllWithin
#print axioms IPFSLogic.Tests.Times.insufficient
#print axioms IPFSLogic.Tests.Times.open_trigger
#print axioms IPFSLogic.Tests.Times.inclusive_trigger
#print axioms IPFSLogic.Tests.Times.shared_endpoint
end VerifyTimes

section VerifyClauseSuite

set_option autoImplicit false
set_option maxRecDepth 18000
set_option maxHeartbeats 9500000
namespace IPFSLogic.Tests.ClauseTape
open USCode USCode.Surface USCode.ClauseTape

def sample : Plan :=
  ⟨[⟨w "(a) ",.word ⟨.antecedent,0,true,w "If"⟩⟩,
     ⟨w " A wins, B ",.modal ⟨.may,false⟩⟩,
     ⟨w " file\n",.word ⟨.exception,1,false,w "unless"⟩⟩],w " C objects."⟩
def source := w "(a) If A wins, B may file\nunless C objects."
def term := w "CT1\t(a) \t^a0\t A wins, B \t+P-FN:0:0\t file\n\t~x1\t C objects."
def shorter := w "CT1\t(a) \t^a0\t A wins, B \t+P-FN:0:0\t file."
theorem bytes : render sample = source := by decide
theorem tag_bytes : encode sample = term := by decide
theorem omitted (h : forward source = some sample) : inverse shorter ≠ some source :=
  fun e => (by decide : term ≠ shorter) (tag_bytes.symm.trans (no_hidden_edits h e))
theorem exact_response (h : forward source = some sample) : inverse term = some source :=
  tag_bytes ▸ (from_text h).2.2
theorem defeat_is_separate : (Sign.word ⟨.exception,1,false,w "unless"⟩).branches = [] :=
  no_norm _
theorem anonymous_word : (Sign.word ⟨.entitlement,0,false,w "is entitled"⟩).branches = [] :=
  no_norm _
theorem complete_profile :
    (Sign.modal ⟨.may,false⟩).branches =
      [⟨false,.permission⟩,⟨true,.prohibition⟩,⟨true,.noPermission⟩] := rfl
theorem forbidden_drop :
    (Sign.modal ⟨.shallNot,true⟩).branches =
      [⟨false,.prohibition⟩,⟨false,.requiredOmission⟩] := rfl
theorem no_double_cancel :
    ¬ ChainAgenda.admissible ⟨.shallNot,false⟩ ⟨true,.permission⟩ := by
  intro h
  change Modality.Sense.permission ∈ ([] : List Modality.Sense) at h
  cases h
theorem newline : leftBoundary 10 = true := rfl
theorem hyphen : rightBoundary (w "-like") = false := by decide
theorem dash : rightBoundary (w "—\n(1)") = true := by decide
theorem distinct : rightBoundary (w "ing") = false := by decide
theorem outside (p : Plan) (ok : readTerm term = some p) :
    forward (render p) = some p ∧ encode p = term := from_term ok
theorem tail_presence (pre post : List Link) (t : Text) :
    render ⟨pre ++ ⟨w "\n(B) ",.modal ⟨.may,false⟩⟩ :: post,t⟩ =
       pre.flatMap Link.bytes ++ w "\n(B) " ++ w "may" ++ (post.flatMap Link.bytes ++ t) :=
  render_place pre post ⟨w "\n(B) ",.modal ⟨.may,false⟩⟩ t

end IPFSLogic.Tests.ClauseTape

#print axioms IPFSLogic.Tests.ClauseTape.bytes
#print axioms IPFSLogic.Tests.ClauseTape.tag_bytes
#print axioms IPFSLogic.Tests.ClauseTape.omitted
#print axioms IPFSLogic.Tests.ClauseTape.exact_response
#print axioms IPFSLogic.Tests.ClauseTape.defeat_is_separate
#print axioms IPFSLogic.Tests.ClauseTape.anonymous_word
#print axioms IPFSLogic.Tests.ClauseTape.complete_profile
#print axioms IPFSLogic.Tests.ClauseTape.forbidden_drop
#print axioms IPFSLogic.Tests.ClauseTape.no_double_cancel
#print axioms IPFSLogic.Tests.ClauseTape.newline
#print axioms IPFSLogic.Tests.ClauseTape.hyphen
#print axioms IPFSLogic.Tests.ClauseTape.dash
#print axioms IPFSLogic.Tests.ClauseTape.distinct
#print axioms IPFSLogic.Tests.ClauseTape.outside
#print axioms IPFSLogic.Tests.ClauseTape.tail_presence

/- Schematic countermodels. These sentences are synthetic. -/
set_option autoImplicit false
set_option maxRecDepth 10000
set_option maxHeartbeats 6000000
namespace IPFSLogic.Tests.ClauseRules
open USCode USCode.Surface USCode.ClauseTape USCode.ClauseSites
open USCode.ClauseScope USCode.ClauseRules USCode.ClauseAuthority
open TDFOL

def prerequisite : Site := ⟨1,11,.word ⟨.necessary,0,false,w "only if"⟩⟩
def plan : Plan :=
  ⟨[⟨w "B ",.modal ⟨.may,false⟩⟩,⟨w " file ",prerequisite.sign⟩],w " C."⟩
def constrained : Candidate :=
  ⟨⟨⟨"example","one",0,21⟩,plan,⟨0,2,.modal ⟨.may,false⟩⟩⟩,⟨false,.permission⟩⟩
def guard : Site := ⟨0,0,.word ⟨.antecedent,0,true,w "If"⟩⟩
def exclusion : Site := ⟨2,17,.word ⟨.exception,1,false,w "unless"⟩⟩
def conditional : Plan :=
  ⟨[⟨[],guard.sign⟩,⟨w " A, B ",.modal ⟨.may,false⟩⟩,⟨w " file ",exclusion.sign⟩],w " C."⟩
def rule : Candidate :=
  ⟨⟨⟨"example","two",0,26⟩,conditional,⟨1,8,.modal ⟨.may,false⟩⟩⟩,⟨false,.permission⟩⟩

def single (allowed : Nat → Prop) : Status.Reading Unit where
  domain := fun _ => Unit
  referent := fun _ => ()
  applicable := fun _ _ _ => True
  inClass := fun _ _ _ _ => True
  statusOf := fun _ _ _ _ _ => False
  acts := fun _ _ _ t => allowed t
  fiscalWording := fun _ _ _ _ => False
  ideal := fun _ _ _ => True

def reading (act : Nat → Prop) (check : Site → Prop) : Reading Unit where
  base := single act
  names := fun _ => ⟨w "example",w "B",w "file"⟩
  condition := fun _ k _ _ _ => check k

def no : Reading Unit := reading (fun _ => False) (fun _ => True)
def once : Reading Unit := reading (fun t => t = 0) (fun k => k.ordinal = 0)

theorem first_text : render plan = w "B may file only if C." := by decide
theorem second_text : render conditional = w "If A, B may file unless C." := by decide
theorem select_limit : cone constrained .limit = [prerequisite] := rfl
theorem only_is_not_if : cone constrained .antecedent = [] := rfl
theorem positive : cone rule .antecedent = [guard] := rfl
theorem negative : cone rule .exception = [exclusion] := rfl
theorem permission_option : rule ∈ expand rule.source.place conditional (sites conditional) :=
  alternatives.mpr ⟨rfl,rfl,.tail _ (.head _),.head _⟩
theorem not_elsewhere {d : StatuteIndex.Source} {p : Passage.Place} {s : Text} :
    ReadingIndex.select (present d p s) [constrained] rule ≠ true :=
  other_offset (by decide)
theorem authorization_missing : ¬Effect no constrained () () 0 := by
  rintro ⟨_,_,wrong⟩
  exact wrong
theorem necessary_satisfied :
    holds (model no) (actor no ()) (tests constrained .limit).val () 0 :=
  (read_cone no constrained () .limit () 0).mpr (fun _ _ => True.intro)
theorem required_but_no_grant : holds (model no) empty (statement constrained) () 0 ∧
    Eligible no constrained () () 0 ∧ ¬Effect no constrained () () 0 := by
  refine ⟨(faithful no constrained () 0).mpr ?_,⟨True.intro,?_,?_⟩,authorization_missing⟩
  · intro _ x _
    cases x
    exact (restriction_alone select_limit authorization_missing).1
  · intro _ h
    cases h
  · intro _ h
    cases h
theorem defeated : ¬Eligible no rule () () 0 :=
  exception_blocks (k := exclusion) (.head _) True.intro
theorem blocked : holds (model no) empty (statement rule) () 0 := by
  apply (faithful no rule () 0).mpr
  intro _ x ok
  cases x
  exact False.elim (defeated ok)
theorem in_scope (date : Nat) : Eligible once rule () () date := by
  refine ⟨True.intro,?_,?_⟩
  · intro k h
    rw [positive] at h
    cases h with
    | head => rfl
    | tail _ h => cases h
  · intro k h
    rw [negative] at h
    cases h with
    | head => exact Nat.noConfusion
    | tail _ h => cases h
theorem one_date : holds (model once) empty (atDate rule).val () 0 := by
  apply (faithful once rule () 0).mpr
  intro _ x _
  change ∃ h : Unit, True ∧ (0 : Nat) = 0
  exact ⟨(),True.intro,rfl⟩
theorem later_missing : ¬holds (model once) empty (continuing rule) () 0 := by
  intro claim
  have law := (through_time once rule () 0).mp claim 1 (Nat.zero_le 1)
  have effect : Effect once rule () () 1 := law True.intro () (in_scope 1)
  obtain ⟨_,_,bad⟩ := effect
  exact Nat.noConfusion bad
theorem still_eligible : holds (model once) (actor once ()) (ongoingGate rule).val () 0 :=
  (deadline_free once rule () () 0).mpr (fun u _ => in_scope u)
theorem no_forget :
    CEC.factual (ClauseEvents.event rule DCEC.principal DCEC.event) = false :=
  ClauseEvents.ideal_only _ _ _

end IPFSLogic.Tests.ClauseRules

#print axioms IPFSLogic.Tests.ClauseRules.first_text
#print axioms IPFSLogic.Tests.ClauseRules.second_text
#print axioms IPFSLogic.Tests.ClauseRules.select_limit
#print axioms IPFSLogic.Tests.ClauseRules.only_is_not_if
#print axioms IPFSLogic.Tests.ClauseRules.positive
#print axioms IPFSLogic.Tests.ClauseRules.negative
#print axioms IPFSLogic.Tests.ClauseRules.permission_option
#print axioms IPFSLogic.Tests.ClauseRules.not_elsewhere
#print axioms IPFSLogic.Tests.ClauseRules.authorization_missing
#print axioms IPFSLogic.Tests.ClauseRules.necessary_satisfied
#print axioms IPFSLogic.Tests.ClauseRules.required_but_no_grant
#print axioms IPFSLogic.Tests.ClauseRules.defeated
#print axioms IPFSLogic.Tests.ClauseRules.blocked
#print axioms IPFSLogic.Tests.ClauseRules.in_scope
#print axioms IPFSLogic.Tests.ClauseRules.one_date
#print axioms IPFSLogic.Tests.ClauseRules.later_missing
#print axioms IPFSLogic.Tests.ClauseRules.still_eligible
#print axioms IPFSLogic.Tests.ClauseRules.no_forget

set_option autoImplicit false
set_option maxRecDepth 10000
set_option maxHeartbeats 4800000
namespace IPFSLogic.Tests.ClauseCredit
open USCode USCode.Surface USCode.ClauseSites USCode.ClauseCredit

def standard : ClauseTape.Plan :=
  ⟨[⟨[],.word ⟨.antecedent,0,true,w "If"⟩⟩,⟨w " A, B ",.modal ⟨.may,false⟩⟩,
    ⟨w " file ",.word ⟨.exception,1,false,w "unless"⟩⟩],w " C."⟩
def restricted : ClauseTape.Plan :=
  ⟨[⟨w "B ",.modal ⟨.may,false⟩⟩,⟨w " file ",.word ⟨.necessary,0,false,w "only if"⟩⟩],w " C."⟩
def marks (p : ClauseTape.Plan) := ClauseDeck.serialize (ClauseDeck.listing p)
theorem labels : marks standard = w "D?[+P-F-N]!" := by decide
theorem one_way : marks restricted = w "R[+P-F-N]^" := by decide
theorem repeat_kept :
    (ClauseDeck.listing ⟨standard.links ++ standard.links,[]⟩).length = 6 := rfl
theorem profile (p : Passage.Place) :
    (ClauseDeck.atInstant p standard).length = 3 := rfl

variable (e : Lesson)
theorem warm : (award e (reference e) (some (reference e)) .reuse).isSome = true := by
  have h : award e (reference e) (some (reference e)) .reuse =
      some (Reward.compact (best e (some (reference e))) (cost e .reuse)) :=
    paid.mpr ⟨rfl,rfl,rfl⟩
  rw [h]
  rfl
theorem cold : award e (reference e) none .reuse = none :=
  stale (fun h => nomatch h)
theorem changed_source (a : Answer) (wrong : (reference e).whereAt.source ≠ a.whereAt.source) :
    award e (reference e) (some a) .reuse = none := by
  apply stale
  intro eq
  exact wrong (congrArg (fun x : Answer => x.whereAt.source) (Option.some.inj eq).symm)
theorem longer_proof (c : Option Answer) :
    Falls (Reward.compact (best e c) (cost e .expand))
       (Reward.compact (best e c) (cost e .repeatProof)) := redundant_proof e c
theorem longer_clause (c : Option Answer) :
    Falls (Reward.compact (best e c) (cost e .expand))
       (Reward.compact (best e c) (cost e .repeatClause)) := redundant_clause e c
theorem omission : award e (reference e) (some (reference e)) .omit = none :=
  (shortcut _ _ _).1
theorem no_proof : award e (reference e) (some (reference e)) .missing = none :=
  (shortcut _ _ _).2
theorem no_inverse {c : Option Answer} {p : Answer} {r : Reward.Fraction} {a : ProofRouter.Style}
    (bad : p.prose = []) : award e p c a ≠ some r :=
  fun h => e.nonempty ((fixed h).2.1.symm.trans bad)
theorem altered_term {c : Option Answer} {p : Answer} {r : Reward.Fraction} {a : ProofRouter.Style}
    (bad : p.term ≠ ClauseTape.encode e.view) : award e p c a ≠ some r :=
  fun h => bad (congrArg Answer.term (paid.mp h).1)

end IPFSLogic.Tests.ClauseCredit

#print axioms IPFSLogic.Tests.ClauseCredit.labels
#print axioms IPFSLogic.Tests.ClauseCredit.one_way
#print axioms IPFSLogic.Tests.ClauseCredit.repeat_kept
#print axioms IPFSLogic.Tests.ClauseCredit.profile
#print axioms IPFSLogic.Tests.ClauseCredit.warm
#print axioms IPFSLogic.Tests.ClauseCredit.cold
#print axioms IPFSLogic.Tests.ClauseCredit.changed_source
#print axioms IPFSLogic.Tests.ClauseCredit.longer_proof
#print axioms IPFSLogic.Tests.ClauseCredit.longer_clause
#print axioms IPFSLogic.Tests.ClauseCredit.omission
#print axioms IPFSLogic.Tests.ClauseCredit.no_proof
#print axioms IPFSLogic.Tests.ClauseCredit.no_inverse
#print axioms IPFSLogic.Tests.ClauseCredit.altered_term
end VerifyClauseSuite

section VerifyFragmentBook

set_option autoImplicit false
namespace IPFSLogic.Tests.FragmentBook
open Constitution Constitution.FragmentBook Constitution.Clauses Constitution.CharterIndex
open ReadingIndex IPFSLogic.ProvisionFragments

/-- Reuse the actual candidate terms. The fixture does not bind source
    bytes and cannot replace the separate digest and interval replay. -/
def firstOf (p : Paragraph) : Proposed :=
  ⟨⟨p.ref,p.digest,0,p.first.stop,1⟩,p.first.first,p.first.concerns⟩
def opening := firstOf Congress.paragraphs[0]
def powers := firstOf Congress.paragraphs[1]
def election := firstOf Legislation.paragraphs[0]

theorem first_purpose : opening.rule.force = .purpose := rfl
theorem first_flags : inspect opening = ⟨true,true,true,true⟩ := rfl
theorem first_bearer : opening.rule.bearer = "USPeople" := rfl
theorem position : powers.rule.force = .position .power := rfl
theorem power_flags : inspect powers = ⟨true,true,true,false⟩ := rfl
theorem election_duty : election.rule.force = .norm .obligation := rfl
theorem election_flags : inspect election = ⟨true,true,false,false⟩ := rfl
theorem no_authority : ¬Selected [one "fixture" election] [] (one "fixture" election) :=
  fun h => nomatch (selected_iff.mp h).2
def moved : Proposed := { opening with location := {opening.location with stop := 251} }

theorem no_truncation (xs : List Register.Joined) :
    ¬Selected (book "x" xs) [one "x" opening] (one "x" moved) :=
  refused (.inr (fun h => by
    have bad : 251 = (252 : Nat) := congrArg (fun p => p.location.stop) h
    exact (by decide : 251 ≠ 252) bad))

end IPFSLogic.Tests.FragmentBook

#print axioms IPFSLogic.Tests.FragmentBook.first_purpose
#print axioms IPFSLogic.Tests.FragmentBook.first_flags
#print axioms IPFSLogic.Tests.FragmentBook.first_bearer
#print axioms IPFSLogic.Tests.FragmentBook.position
#print axioms IPFSLogic.Tests.FragmentBook.power_flags
#print axioms IPFSLogic.Tests.FragmentBook.election_duty
#print axioms IPFSLogic.Tests.FragmentBook.election_flags
#print axioms IPFSLogic.Tests.FragmentBook.no_authority
#print axioms IPFSLogic.Tests.FragmentBook.no_truncation
end VerifyFragmentBook

section VerifyChainFragments

set_option autoImplicit false
namespace IPFSLogic.Tests.ChainFragments
open IPFSLogic.USCode IPFSLogic.USCode.ChainFragments IPFSLogic.USCode.ChainAgenda
open FirstOrder DCEC

def names : Names := ⟨Surface.w "case",Surface.w "unit",Surface.w "notify"⟩

theorem obligation_quantified : timeless (statement names .obligation) = true := rfl
theorem action_requires_modal :
    nondeontic (statement names .noPermission) = false := modal_required _ _
theorem applicability_single_point :
    nondeontic (applies names).val = true ∧ timeless (applies names).val = true := ⟨rfl,rfl⟩
theorem observed_event : CEC.factual (observed event).val = true := rfl
theorem no_duty_outside_cec :
    CEC.factual (eventRule deputy event .noDuty) = false := never_observed _ _ _

theorem principal_duty : exampleAt (eventRule principal event .obligation) := agent_change.1
theorem deputy_different : ¬exampleAt (eventRule deputy event .obligation) := agent_change.2.1
theorem negative_duty : exampleAt (eventRule deputy event .noDuty) := deputy_different
theorem permission : exampleAt (eventRule principal event .permission) := agent_change.2.2.2.1
theorem no_permission : exampleAt (eventRule deputy event .noPermission) := by
  rintro ⟨v,h,y⟩
  exact Bool.noConfusion (y.1.trans h)
theorem ban : exampleAt (eventRule deputy event .prohibition) := agent_change.2.2.2.2
theorem omission : exampleAt (eventRule deputy event .requiredOmission) := ban
theorem choice_of_omission : exampleAt (eventRule deputy event .permitOmission) :=
  ⟨false,rfl,fun h => Bool.noConfusion h.1⟩
theorem obligation_without_occurrence :
    exampleAt (eventRule principal event .obligation) ∧
    ¬CEC.interpret (CEC.forget probe) probeValues (observed event) false 1 :=
  ⟨principal_duty,attitude_change.2.2⟩
theorem permission_without_occurrence :
    exampleAt (eventRule principal event .permission) ∧
    ¬CEC.interpret (CEC.forget probe) probeValues (observed event) false 1 :=
  ⟨permission,attitude_change.2.2⟩

end IPFSLogic.Tests.ChainFragments

#print axioms IPFSLogic.Tests.ChainFragments.obligation_quantified
#print axioms IPFSLogic.Tests.ChainFragments.action_requires_modal
#print axioms IPFSLogic.Tests.ChainFragments.applicability_single_point
#print axioms IPFSLogic.Tests.ChainFragments.observed_event
#print axioms IPFSLogic.Tests.ChainFragments.no_duty_outside_cec
#print axioms IPFSLogic.Tests.ChainFragments.principal_duty
#print axioms IPFSLogic.Tests.ChainFragments.deputy_different
#print axioms IPFSLogic.Tests.ChainFragments.negative_duty
#print axioms IPFSLogic.Tests.ChainFragments.permission
#print axioms IPFSLogic.Tests.ChainFragments.no_permission
#print axioms IPFSLogic.Tests.ChainFragments.ban
#print axioms IPFSLogic.Tests.ChainFragments.omission
#print axioms IPFSLogic.Tests.ChainFragments.choice_of_omission
#print axioms IPFSLogic.Tests.ChainFragments.obligation_without_occurrence
#print axioms IPFSLogic.Tests.ChainFragments.permission_without_occurrence
end VerifyChainFragments

section VerifyProvisionFragments

set_option autoImplicit false
namespace IPFSLogic.Tests.ProvisionFragments
open IPFSLogic.ProvisionFragments IPFSLogic.Provision TDFOL IPFSLogic.FirstOrder Conditions

def sample (k : Force) : Rule := ⟨"subject",.unconditional,k,positive "written"⟩
def version : Nat := 7
def deadline : Rule := sample .constitutive

def extension : Symbol Nat → Claim Unit
  | .effective n => fun _ t => n = version ∧ 1 ≤ t
  | .condition _ => fun _ _ => False
  | .standing _ _ | .bearer _ | .objective _ | .interpretation _ => fun _ _ => True

def m : Model (language Nat) Unit where
  domain := fun _ => Unit
  interpret := fun f => nomatch f
  extension := fun {args} f => match args,f with
    | _,.context k => fun _ => extension k
  ideal := fun _ _ _ => True

theorem respectful : Extensional m where
  symbol := fun f => nomatch f
  atom := by
    intro _ p
    cases p
    exact fun _ _ _ _ _ => Iff.rfl

theorem snapshot_true :
    holds (atInstant m 0) empty (atDate version deadline).val () 0 := by
  intro c a pre
  have h : 1 ≤ 0 := pre.1.2
  exact False.elim ((by decide : ¬ 1 ≤ 0) h)

theorem next_false :
    ¬holds (atInstant m 1) empty (atDate version deadline).val () 0 :=
  fun law => law () () ⟨⟨rfl,Nat.le_refl 1⟩,True.intro,rfl⟩

theorem snapshot_insufficient :
    ¬holds m empty (statement version deadline) () 0 :=
  fun h => next_false ((by_date m respectful version deadline () 0).mp h 1 (Nat.zero_le _))

theorem no_frozen_policy : timeless (statement version deadline) = false := rfl
theorem temporal_without_box : nondeontic (statement version deadline) = true := rfl
theorem forbidden_time_local :
    timeless (pointwise version (sample (.norm .forbidden))) = true := rfl
theorem no_permission_erasure :
    nondeontic (statement version (sample (.norm .permission))) = false := rfl
theorem split_status :
    nondeontic (statement version (sample (.position .power))) = true ∧
    CEC.factual (relativeRule version (sample (.position .power))) = false := ⟨rfl,rfl⟩
theorem denial_retained :
    CEC.factual (relativeRule version (sample (.lacks .power))) = false := rfl
theorem explicit_purpose :
    CEC.factual (relativeRule version (sample .purpose)) = true := rfl
theorem construction :
    CEC.factual (relativeRule version (sample .construction)) = true := rfl

end IPFSLogic.Tests.ProvisionFragments

#print axioms IPFSLogic.Tests.ProvisionFragments.respectful
#print axioms IPFSLogic.Tests.ProvisionFragments.snapshot_true
#print axioms IPFSLogic.Tests.ProvisionFragments.next_false
#print axioms IPFSLogic.Tests.ProvisionFragments.snapshot_insufficient
#print axioms IPFSLogic.Tests.ProvisionFragments.no_frozen_policy
#print axioms IPFSLogic.Tests.ProvisionFragments.temporal_without_box
#print axioms IPFSLogic.Tests.ProvisionFragments.forbidden_time_local
#print axioms IPFSLogic.Tests.ProvisionFragments.no_permission_erasure
#print axioms IPFSLogic.Tests.ProvisionFragments.split_status
#print axioms IPFSLogic.Tests.ProvisionFragments.denial_retained
#print axioms IPFSLogic.Tests.ProvisionFragments.explicit_purpose
#print axioms IPFSLogic.Tests.ProvisionFragments.construction
end VerifyProvisionFragments

section VerifyOperatorChain

set_option autoImplicit false
set_option maxRecDepth 18000
set_option maxHeartbeats 8500000
namespace IPFSLogic.Tests.OperatorChain
open USCode USCode.Surface USCode.ModalChain USCode.OperatorChain

def source := w "The office shall report as the board may require."
def pair : Packet :=
  ⟨[],w "The office",⟨⟨.shall,false⟩,w "report as the board"⟩,⟨⟨.may,false⟩,w "require"⟩,[]⟩
def term := w "MF1\t\tThe office\t+O-FRD:0:0\treport as the board\t+P-FN:0:0\trequire"
theorem addressed : translate source = some pair := by decide
theorem emits : emit pair = term := by decide
theorem recovers : reconstruct term = some source := emits ▸ (checked addressed).2.2
theorem unscoped : (choices (profile pair.first.mark)).length = 4 := rfl
theorem unresolved : (profile ⟨.mustNot,true⟩).negative = [] := rfl
theorem negative_alternatives :
    (profile ⟨.mayNot,false⟩).positive = [.prohibition,.noPermission,.permitOmission] := rfl
theorem spelling_matters :
    symbol (profile ⟨.shallNot,true⟩) ≠ symbol (profile ⟨.mustNot,true⟩) :=
  fun h => (by decide : Mark.mk .shallNot true ≠ Mark.mk .mustNot true) (injective h)
theorem three_spellings :
    readSymbol (w "+P-FN:1:0") = some ⟨.permitted,false⟩ ∧
    readSymbol (w "+P-FN:2:0") = some ⟨.allowed,false⟩ := by decide
theorem past_end : readSymbol (w "+P-FN:3:0") = none := by decide
theorem omit_case : readSymbol (w "+O-FR:0:0") = none := by decide
theorem wrong_punctuation : readSymbol (w "+O-FRD:0:2") = none := by decide
theorem unknown_operator : readSymbol (w "+W-FRD:0:0") = none := by decide
theorem original_labels_cannot_pay :
    reconstruct (encode pair) = none := by decide
theorem shorter :
    reconstruct (w "MF1\t\tThe office\t+O-FRD:0:0\treport") = none := by decide
theorem changed :
    reconstruct (w "MF1\t\tThe office\t+O-RD:0:0\treport as the board\t+P-FN:0:0\trequire") ≠
      some source :=
  fun h => (by decide : emit pair ≠ w "MF1\t\tThe office\t+O-RD:0:0\treport as the board\t+P-FN:0:0\trequire")
    (USCode.OperatorChain.unique addressed h)

end IPFSLogic.Tests.OperatorChain

#print axioms IPFSLogic.Tests.OperatorChain.addressed
#print axioms IPFSLogic.Tests.OperatorChain.emits
#print axioms IPFSLogic.Tests.OperatorChain.recovers
#print axioms IPFSLogic.Tests.OperatorChain.unscoped
#print axioms IPFSLogic.Tests.OperatorChain.unresolved
#print axioms IPFSLogic.Tests.OperatorChain.negative_alternatives
#print axioms IPFSLogic.Tests.OperatorChain.spelling_matters
#print axioms IPFSLogic.Tests.OperatorChain.three_spellings
#print axioms IPFSLogic.Tests.OperatorChain.past_end
#print axioms IPFSLogic.Tests.OperatorChain.omit_case
#print axioms IPFSLogic.Tests.OperatorChain.wrong_punctuation
#print axioms IPFSLogic.Tests.OperatorChain.unknown_operator
#print axioms IPFSLogic.Tests.OperatorChain.original_labels_cannot_pay
#print axioms IPFSLogic.Tests.OperatorChain.shorter
#print axioms IPFSLogic.Tests.OperatorChain.changed
end VerifyOperatorChain

section VerifyCEC

set_option autoImplicit false
namespace IPFSLogic.Tests.CEC
open TDFOL DCEC IPFSLogic.CEC

theorem supports_report : factual report = true := rfl
theorem time_allowed : factual (.atTime instant report) = true := rfl
theorem knowledge_allowed : factual (.cognitive .knowledge principal report) = true := rfl
theorem no_knowledge_of_norm :
    factual (.cognitive .knowledge principal (.norm .permission deputy report)) = false := rfl
theorem no_unknown_position :
    factual (.atTime instant (.position .power none report)) = false := rfl
theorem no_unary_duty : factual (.unary .negate (.unary .obligatory report)) = false := rfl
theorem temporal_allowed :
    factual (.binary .since (.cognitive .belief principal report) report) = true := rfl
theorem no_nested_ban :
    factual (.binary .either report (.unary .next (.unary .forbidden report))) = false := rfl

theorem base_agrees : Extensional probe.base where
  symbol := fun f => nomatch f
  atom := fun p => nomatch p

def eventClaim : IPFSLogic.CEC.Formula probeLanguage TestScope :=
  ⟨.cognitive .knowledge principal (.atTime instant report),rfl⟩

theorem records_knowledge :
    IPFSLogic.CEC.interpret (forget probe) probeValues eventClaim true 0 :=
  (IPFSLogic.CEC.invariant probe base_agrees probeValues eventClaim true 0).mpr
    (fun _ h => ⟨h.symm,rfl⟩)

theorem distinguishes_histories :
    ¬IPFSLogic.CEC.interpret (forget probe) probeValues eventClaim false 0 := by
  intro h
  have step := (IPFSLogic.CEC.invariant probe base_agrees probeValues eventClaim false 0).mp h
  exact Bool.noConfusion (step false rfl).1

theorem message_keeps_time :
    factual (notification probeLanguage) = true := rfl

theorem no_projection_of_attitude : project eventClaim.val = none := rfl

theorem kept (m : World probeLanguage Bool) : forget (extendWorld m) = m :=
  model_roundtrip m

end IPFSLogic.Tests.CEC

#print axioms IPFSLogic.Tests.CEC.supports_report
#print axioms IPFSLogic.Tests.CEC.time_allowed
#print axioms IPFSLogic.Tests.CEC.knowledge_allowed
#print axioms IPFSLogic.Tests.CEC.no_knowledge_of_norm
#print axioms IPFSLogic.Tests.CEC.no_unknown_position
#print axioms IPFSLogic.Tests.CEC.no_unary_duty
#print axioms IPFSLogic.Tests.CEC.temporal_allowed
#print axioms IPFSLogic.Tests.CEC.no_nested_ban
#print axioms IPFSLogic.Tests.CEC.base_agrees
#print axioms IPFSLogic.Tests.CEC.records_knowledge
#print axioms IPFSLogic.Tests.CEC.distinguishes_histories
#print axioms IPFSLogic.Tests.CEC.message_keeps_time
#print axioms IPFSLogic.Tests.CEC.no_projection_of_attitude
#print axioms IPFSLogic.Tests.CEC.kept
end VerifyCEC

section VerifyFirstOrder

set_option autoImplicit false
namespace IPFSLogic.Tests.FirstOrder
open TDFOL IPFSLogic.FirstOrder

inductive Fact : List Kind → Type where
  | issued : Fact []

def language : Signature where
  symbol := fun _ _ => Empty
  predicate := Fact

def commission : Model language Bool where
  domain := fun _ => Nat
  interpret := fun f => nomatch f
  extension := fun _ _ w t => w = true ∧ t = 1
  ideal := fun _ _ v => v = true

theorem respectful : Extensional commission where
  symbol := fun f => nomatch f
  atom := fun _ _ _ _ _ _ => Iff.rfl

def issued : Formula language [] :=
  .atom (args := []) Fact.issued empty
def same : Formula language [] :=
  .all .agent (.some .agent (.equal (.var .here) (.var (.there .here))))
def grant : Formula language [] := .unary .permissible issued
def soon : Formula language [] := .unary .next issued
def combined : Formula language [] := .unary .always grant

theorem quantified_both : timeless same = true ∧ nondeontic same = true := ⟨rfl,rfl⟩
theorem permission_only : timeless grant = true ∧ nondeontic grant = false := ⟨rfl,rfl⟩
theorem temporal_only : timeless soon = false ∧ nondeontic soon = true := ⟨rfl,rfl⟩
theorem both_axes : timeless combined = false ∧ nondeontic combined = false := ⟨rfl,rfl⟩
def issuedHere : Formula language [.agent] := .atom (args := []) Fact.issued empty

theorem embedded_release : timeless (.all .agent
    (.binary .implies issuedHere
      (.binary .release (.unary .negate issuedHere) issuedHere))) = false := rfl
theorem since_needs_time : timeless (.binary .since issued issued) = false := rfl
theorem weak_until_needs_time : timeless (.binary .weakUntil issued grant) = false := rfl

theorem diagonal : holds (atHistory (atInstant commission 0) true) empty same false 5 :=
  (point commission respectful empty ⟨same,quantified_both⟩ true false 0 5).mpr
    (fun x => ⟨x,rfl⟩)

theorem duty_view : holds (atInstant commission 1) empty grant false 17 :=
  (instant commission respectful 1 empty grant permission_only.1 false 17).mpr
    ⟨true,rfl,rfl,rfl⟩

theorem clock_view : holds (atHistory commission true) empty soon false 0 :=
  (history commission respectful true empty soon temporal_only.2 false 0).mpr ⟨rfl,rfl⟩

theorem cannot_freeze_next :
    holds commission empty soon true 0 ∧ ¬holds (atInstant commission 0) empty soon true 0 :=
  ⟨⟨rfl,rfl⟩, fun h => Nat.noConfusion h.2⟩

theorem cannot_collapse_permission :
    holds commission empty grant false 1 ∧ ¬holds (atHistory commission false) empty grant false 1 :=
  ⟨⟨true,rfl,rfl,rfl⟩,fun ⟨_,no,_⟩ => no⟩

end IPFSLogic.Tests.FirstOrder

#print axioms IPFSLogic.Tests.FirstOrder.respectful
#print axioms IPFSLogic.Tests.FirstOrder.quantified_both
#print axioms IPFSLogic.Tests.FirstOrder.permission_only
#print axioms IPFSLogic.Tests.FirstOrder.temporal_only
#print axioms IPFSLogic.Tests.FirstOrder.both_axes
#print axioms IPFSLogic.Tests.FirstOrder.embedded_release
#print axioms IPFSLogic.Tests.FirstOrder.since_needs_time
#print axioms IPFSLogic.Tests.FirstOrder.weak_until_needs_time
#print axioms IPFSLogic.Tests.FirstOrder.diagonal
#print axioms IPFSLogic.Tests.FirstOrder.duty_view
#print axioms IPFSLogic.Tests.FirstOrder.clock_view
#print axioms IPFSLogic.Tests.FirstOrder.cannot_freeze_next
#print axioms IPFSLogic.Tests.FirstOrder.cannot_collapse_permission
end VerifyFirstOrder

section VerifyItemCompiler

set_option autoImplicit false
set_option maxRecDepth 18000
set_option maxHeartbeats 8000000
namespace IPFSLogic.Tests.ItemCompiler
open USCode USCode.Surface USCode.ItemList USCode.ItemCompiler

def simple : Packet :=
  ⟨w "The clerk may",⟨w "1",w "copy papers",.joint⟩,⟨w "2",w "send notices",.stop⟩,[]⟩

def openJoin : Packet := {simple with first := {simple.first with ending := .next}}
def negative : Packet := {simple with stem := w "The clerk may not"}
def anyOne : Packet := {simple with first := {simple.first with ending := .choice}}
def rejected : Packet := {simple with second := {simple.second with marker := w "1"}}

theorem both_scopes : choices simple =
    [⟨.permission,.together,.shared⟩,⟨.permission,.together,.separate⟩] := by decide

theorem existing_formula : (propose simple).length = 2 := by decide

theorem both_joins : choices openJoin =
    [⟨.permission,.together,.shared⟩,⟨.permission,.together,.separate⟩,
     ⟨.permission,.alternative,.shared⟩,⟨.permission,.alternative,.separate⟩] := by decide

theorem only_alternative : choices anyOne =
    [⟨.permission,.alternative,.shared⟩,⟨.permission,.alternative,.separate⟩] := by decide

theorem preserve_negative_ambiguity : choices negative =
    [⟨.prohibition,.together,.shared⟩,⟨.prohibition,.together,.separate⟩,
     ⟨.noPermission,.together,.shared⟩,⟨.noPermission,.together,.separate⟩,
     ⟨.permitOmission,.together,.shared⟩,⟨.permitOmission,.together,.separate⟩] := by decide

theorem reject_duplicate : choices rejected = [] := by decide

theorem no_reading (r : ItemScope.Reading rejected) : False := by
  have h : key r ∈ choices rejected := (exactly_the_keys _).mpr ⟨r,rfl⟩
  rw [reject_duplicate] at h
  cases h

theorem missing_action :
    choices {simple with second := {simple.second with body := []}} = [] := by decide

theorem new_subject :
    choices {simple with second := {simple.second with body := w "the board must sign"}} = [] := by decide

theorem every_item (r : ItemScope.Reading simple) :
    ∃ u, u ∈ r.first :: r.others ∧ expansionOf simple simple.second = some u ∧
      r.cue ∈ Modal.hypotheses u :=
  (tied r).2 _ (.tail _ (.head _))

end IPFSLogic.Tests.ItemCompiler

#print axioms IPFSLogic.Tests.ItemCompiler.both_scopes
#print axioms IPFSLogic.Tests.ItemCompiler.existing_formula
#print axioms IPFSLogic.Tests.ItemCompiler.both_joins
#print axioms IPFSLogic.Tests.ItemCompiler.only_alternative
#print axioms IPFSLogic.Tests.ItemCompiler.preserve_negative_ambiguity
#print axioms IPFSLogic.Tests.ItemCompiler.reject_duplicate
#print axioms IPFSLogic.Tests.ItemCompiler.no_reading
#print axioms IPFSLogic.Tests.ItemCompiler.missing_action
#print axioms IPFSLogic.Tests.ItemCompiler.new_subject
#print axioms IPFSLogic.Tests.ItemCompiler.every_item
end VerifyItemCompiler

section VerifyChainAgenda

set_option autoImplicit false
set_option maxRecDepth 18000
set_option maxHeartbeats 7000000
namespace IPFSLogic.Tests.ChainAgenda
open USCode.Surface USCode.ModalChain USCode.ChainAgenda

def body := w "The agency shall report as the director may require."
def primary : Segment := ⟨⟨.shall,false⟩,w "report as the director"⟩
def latter : Segment := ⟨⟨.may,false⟩,w "require"⟩
def packet : Packet := ⟨[],w "The agency",primary,latter,[]⟩
def source : Header := ⟨⟨"draft","example",4,4 + body.length⟩,packet⟩
def newLaw : Header := {source with whereAt := {source.whereAt with edition := "successor"}}
def first : Slot := ⟨source,0,primary⟩
def last : Slot := ⟨source,1,latter⟩
def required : Proposal := ⟨first,⟨false,.obligation⟩⟩
def negativeAlternative : Proposal := ⟨first,⟨true,.noDuty⟩⟩

theorem subordinate : forward body = some packet := by decide
theorem scope_anchored : sourceOK source body := ⟨subordinate,rfl⟩
theorem separated : slots source = [first,last] := by decide
theorem explicit_sign : alternatives primary.mark =
    [⟨false,.obligation⟩,⟨true,.prohibition⟩,⟨true,.requiredOmission⟩,⟨true,.noDuty⟩] := by decide
theorem may_not : alternatives ⟨.mayNot,false⟩ =
    [⟨false,.prohibition⟩,⟨false,.noPermission⟩,⟨false,.permitOmission⟩] := by decide
theorem no_automatic_double_negation : optionsAt ⟨.mustNot,true⟩ true = [] := by decide
theorem seven_options : (agenda (slots source)).length = 7 := by decide
theorem both_kept :
    required ∈ agenda (slots source) ∧ negativeAlternative ∈ agenda (slots source) :=
  ⟨.head _, .tail _ (.tail _ (.tail _ (.head _)))⟩
theorem no_wrong_role :
    ReadingIndex.Cell.mk last ⟨false,.obligation⟩ ∉ agenda (slots source) := by
  intro h
  have claim := (membership.mp h).2
  change USCode.Modality.Sense.obligation ∈ [USCode.Modality.Sense.permission] at claim
  cases claim with
  | tail _ rest => cases rest
theorem no_transfer : required ∉ agenda (slots newLaw) := by
  intro h
  have bad : source = newLaw := (order (membership.mp h).1).1
  exact (by decide : source ≠ newLaw) bad
theorem reverse_body : inverse (encode required.source.origin.packet) = some body :=
  (reverse scope_anchored both_kept.1).1
theorem no_review : ¬ ReadingIndex.Selected (agenda (slots source)) [] required := by
  intro h
  cases (ReadingIndex.selected_iff.mp h).2

def sameCue : Header := {source with packet :=
    ⟨[],w "Agencies",primary,primary,[primary]⟩}
theorem repeat_index : (slots sameCue).map Slot.index = [0,1,2] := by decide
theorem changed_index : (Slot.mk sameCue 0 primary) ≠ Slot.mk sameCue 1 primary := by decide
theorem no_loss (names : Proposal → Names) : (translated names source).length = 7 := rfl

end IPFSLogic.Tests.ChainAgenda

#print axioms IPFSLogic.Tests.ChainAgenda.subordinate
#print axioms IPFSLogic.Tests.ChainAgenda.scope_anchored
#print axioms IPFSLogic.Tests.ChainAgenda.separated
#print axioms IPFSLogic.Tests.ChainAgenda.explicit_sign
#print axioms IPFSLogic.Tests.ChainAgenda.may_not
#print axioms IPFSLogic.Tests.ChainAgenda.no_automatic_double_negation
#print axioms IPFSLogic.Tests.ChainAgenda.seven_options
#print axioms IPFSLogic.Tests.ChainAgenda.both_kept
#print axioms IPFSLogic.Tests.ChainAgenda.no_wrong_role
#print axioms IPFSLogic.Tests.ChainAgenda.no_transfer
#print axioms IPFSLogic.Tests.ChainAgenda.reverse_body
#print axioms IPFSLogic.Tests.ChainAgenda.no_review
#print axioms IPFSLogic.Tests.ChainAgenda.repeat_index
#print axioms IPFSLogic.Tests.ChainAgenda.changed_index
#print axioms IPFSLogic.Tests.ChainAgenda.no_loss
end VerifyChainAgenda

section VerifyChainEdits

set_option autoImplicit false
set_option maxRecDepth 24000
set_option maxHeartbeats 12000000
namespace IPFSLogic.Tests.ChainEdits
open USCode USCode.Surface USCode.Passage USCode.ChainEdits

def body := w "The agency shall report as the director may require."
def single := w "MC1\t\tThe agency\tshall\treport as the director\tmay\trequire"
def home : Place := ⟨"edition","reference",3,3+body.length⟩
def pair : Pair := ⟨home,single,body⟩
def ref : ProofRouter.Reference := ⟨home,body,options body⟩
def lab : ProofRouter.Lesson := ⟨ref,by decide,rfl⟩

theorem accepted : Exact lab pair := by decide
theorem both_tapes : ModalChain.inverse pair.toCode = some pair.toText := inverse accepted
theorem cold : (credit lab pair none .expand).isSome = true := by decide
theorem warm : (credit lab pair (some ref) .reuse).isSome = true := by decide
theorem invented_cache : credit lab pair none .reuse = none := by decide
theorem wrong_edition : credit lab pair (some {ref with location := {home with edition := "old"}})
    .reuse = none := by decide
theorem moved : credit lab {pair with address := {home with firstByte := 4}}
    (some ref) .reuse = none := by decide
theorem shorter_output : credit lab {pair with toCode := w "MC1\t\tThe agency\tshall\treport"}
    (some ref) .reuse = none := by decide
theorem wrong_boundary : credit lab {pair with
    toCode := w "MC1\t\tThe agency\tshall\treport as the director may\trequire"}
    none .expand = none := by decide
theorem sentence_lost : credit lab {pair with toText := w "The agency shall report."}
    (some ref) .expand = none := by decide
theorem punctuation : credit lab {pair with toText := body.dropLast}
    none .expand = none := by decide
theorem no_admission_by_compression :
    credit lab pair none .omit = none ∧ credit lab pair none .missing = none := no_shortening

def broken : ProofRouter.Lesson :=
  ⟨{ref with location := {home with stopByte := 3}},by decide,rfl⟩
theorem reject_wrong_span : credit broken {pair with address := broken.ref.location}
    (some broken.ref) .reuse = none := by decide

end IPFSLogic.Tests.ChainEdits

#print axioms IPFSLogic.Tests.ChainEdits.accepted
#print axioms IPFSLogic.Tests.ChainEdits.both_tapes
#print axioms IPFSLogic.Tests.ChainEdits.cold
#print axioms IPFSLogic.Tests.ChainEdits.warm
#print axioms IPFSLogic.Tests.ChainEdits.invented_cache
#print axioms IPFSLogic.Tests.ChainEdits.wrong_edition
#print axioms IPFSLogic.Tests.ChainEdits.moved
#print axioms IPFSLogic.Tests.ChainEdits.shorter_output
#print axioms IPFSLogic.Tests.ChainEdits.wrong_boundary
#print axioms IPFSLogic.Tests.ChainEdits.sentence_lost
#print axioms IPFSLogic.Tests.ChainEdits.punctuation
#print axioms IPFSLogic.Tests.ChainEdits.no_admission_by_compression
#print axioms IPFSLogic.Tests.ChainEdits.reject_wrong_span
end VerifyChainEdits

section VerifySourcePartition

set_option autoImplicit false
namespace IPFSLogic.Tests.SourcePartition
open IPFSLogic.SourcePartition

def sample : Source := ⟨"old","file","fingerprint",11⟩
def later : Source := {sample with edition := "new"}
def first : Piece := ⟨sample,0,2,1,0,"header"⟩
def nested : Piece := ⟨sample,2,8,2,2,"wording"⟩
def finalPart : Piece := ⟨sample,8,11,1,0,"end"⟩
def document := [first,nested,finalPart]

theorem total : complete sample document := rfl
theorem origin : scan sample 0 [nested,finalPart] = false := rfl
theorem omitted : scan sample 0 [first,finalPart] = false := rfl
theorem trailing : scan sample 0 [first,nested] = false := rfl
theorem empty : scan sample 0 [] = false := rfl
theorem overlap : scan sample 0 [first,{nested with first := 1},finalPart] = false := rfl
theorem doubled : scan sample 0 [first,nested,nested,finalPart] = false := rfl
theorem no_width : scan sample 0 [first,{nested with stop := 2},nested,finalPart] = false := rfl
theorem swapped : scan sample 0 [first,{nested with document := later},finalPart] = false := rfl
theorem area : scan sample 0 [first,nested,{finalPart with stop := 12}] = false := rfl
theorem ending : ¬ contains finalPart 11 :=
  outside total (.tail _ (.tail _ (.head _))) (Nat.le_refl _)

def reviewed (x : Piece) : Prop := x.topic = 0
theorem blind : ¬∃ p ∈ document, contains p 2 ∧ reviewed p := by
  have gap : ¬ reviewed nested := by unfold reviewed; exact (by decide)
  exact (missing total reviewed (.tail _ (.head _)) gap).2
theorem unique_boundary (z : Piece) (mem : z ∈ document) (h : contains z 2) :
    z = nested :=
  unique total mem (.tail _ (.head _)) h ⟨Nat.le_refl _,by decide⟩
theorem no_wrong_version : nested.document ≠ later :=
  IPFSLogic.SourcePartition.identity total (.tail _ (.head _)) (by decide)

end IPFSLogic.Tests.SourcePartition

#print axioms IPFSLogic.Tests.SourcePartition.total
#print axioms IPFSLogic.Tests.SourcePartition.origin
#print axioms IPFSLogic.Tests.SourcePartition.omitted
#print axioms IPFSLogic.Tests.SourcePartition.trailing
#print axioms IPFSLogic.Tests.SourcePartition.empty
#print axioms IPFSLogic.Tests.SourcePartition.overlap
#print axioms IPFSLogic.Tests.SourcePartition.doubled
#print axioms IPFSLogic.Tests.SourcePartition.no_width
#print axioms IPFSLogic.Tests.SourcePartition.swapped
#print axioms IPFSLogic.Tests.SourcePartition.area
#print axioms IPFSLogic.Tests.SourcePartition.ending
#print axioms IPFSLogic.Tests.SourcePartition.blind
#print axioms IPFSLogic.Tests.SourcePartition.unique_boundary
#print axioms IPFSLogic.Tests.SourcePartition.no_wrong_version
end VerifySourcePartition

section VerifyReviewTrace

/- A synthetic corpus with two readings of one interval and the same
   wording locator in a new edition. A positive check is hypothetical. -/
set_option autoImplicit false
namespace IPFSLogic.Tests.ReviewTrace
open ReadingIndex IPFSLogic.ReviewTrace

abbrev Row := Cell (Nat × Nat) Nat
def a : Row := ⟨(1,8),5⟩
def b : Row := ⟨(1,8),6⟩
def c : Row := ⟨(2,8),5⟩
def book := [a,b,c]

theorem first : select book [a] a = true := by decide
theorem last : select book [c] c = true := by decide
theorem none_checked : select book [] a = false := by decide
theorem orphan : select [] [a] a = false := by decide
theorem value_changed : select book [a] b = false := by decide
theorem edition_changed : select book [a] c = false := by decide
theorem decoy : select book [c,b] a = false := by decide
theorem supported : Selected book [b,c,a] b := witness.mp (by decide)
theorem no_transfer : ¬Selected book [c] a := cannot_substitute (by decide) book
theorem projected : FrameProgram.proved (frames book) (slot b) :=
  frame_iff.mpr (.tail a (.head _))
theorem compiled :
    Datalog.Derives (frames book) (FrameProgram.program [] (frames book)) (slot b) :=
  (compiled_iff []).mpr projected
theorem no_inheritance : ¬FrameProgram.proved (frames [a,c]) (slot b) :=
  fun h =>
    let success := witness.mpr (selected_iff.mpr
      (show b ∈ [a,c] ∧ b ∈ [b] from ⟨frame_iff.mp h,.head _⟩))
    (show select [a,c] [b] b ≠ true by decide) success
theorem not_reviewed : ¬Selected book [] a :=
  fun h => nomatch (selected_iff.mp h).2

abbrev Snapshot := State (Nat × Nat) Nat
def cold : Snapshot := ⟨[],[]⟩
def seen : Snapshot := ⟨[a],[]⟩
def live : Snapshot := ⟨[a],[a]⟩
def stale : Snapshot := ⟨[],[a]⟩

theorem receive : Step book cold seen := Step.receive cold a
theorem admit : Step book seen live := Step.use seen a (witness.mp first)
theorem withdraw : Step book live cold :=
  Step.restrict live cold (fun _ e => nomatch e) (fun _ e => nomatch e) (fun _ e => nomatch e)
theorem legal_stutter : TLA.square (system book).step (system book).view live live :=
  .inr rfl
theorem safe_live : Safe book live :=
  (IPFSLogic.ReviewTrace.invariant book).step seen live
    ((IPFSLogic.ReviewTrace.invariant book).step cold seen ((IPFSLogic.ReviewTrace.invariant book).base cold ⟨rfl,rfl⟩) receive) admit
theorem refuse_stale : ¬TLA.square (system book).step (system book).view live stale := by
  intro h
  have safe := TLA.preserve (IPFSLogic.ReviewTrace.invariant book) safe_live h
  exact not_reviewed (safe a (.head _))

end IPFSLogic.Tests.ReviewTrace

#print axioms IPFSLogic.Tests.ReviewTrace.first
#print axioms IPFSLogic.Tests.ReviewTrace.last
#print axioms IPFSLogic.Tests.ReviewTrace.none_checked
#print axioms IPFSLogic.Tests.ReviewTrace.orphan
#print axioms IPFSLogic.Tests.ReviewTrace.value_changed
#print axioms IPFSLogic.Tests.ReviewTrace.edition_changed
#print axioms IPFSLogic.Tests.ReviewTrace.decoy
#print axioms IPFSLogic.Tests.ReviewTrace.supported
#print axioms IPFSLogic.Tests.ReviewTrace.no_transfer
#print axioms IPFSLogic.Tests.ReviewTrace.projected
#print axioms IPFSLogic.Tests.ReviewTrace.compiled
#print axioms IPFSLogic.Tests.ReviewTrace.no_inheritance
#print axioms IPFSLogic.Tests.ReviewTrace.not_reviewed
#print axioms IPFSLogic.Tests.ReviewTrace.receive
#print axioms IPFSLogic.Tests.ReviewTrace.admit
#print axioms IPFSLogic.Tests.ReviewTrace.withdraw
#print axioms IPFSLogic.Tests.ReviewTrace.legal_stutter
#print axioms IPFSLogic.Tests.ReviewTrace.safe_live
#print axioms IPFSLogic.Tests.ReviewTrace.refuse_stale
end VerifyReviewTrace

section VerifySupportGate

set_option autoImplicit false
namespace IPFSLogic.Tests.SupportGate
open IPFSLogic.USCode.SupportGate

theorem hits_mid : activated [false,true] [[false],[false,true],[true]] = true := by decide
theorem prefix_only : activated [false] [[false,true],[true]] = false := by decide
theorem added_tail : activated [false,true,false] [[false,true],[true]] = false := by decide
theorem duplicate : activated [false,true] [[false,true],[false,true]] = true := by decide
theorem empty_bank : activated [] [] = false := rfl
theorem mixed_forward :
    paired [[false]] [[true]] (some [false]) (some [false]) (1,2) (3,4) = (1,4) := by decide
theorem mixed_inverse :
    paired [[false]] [[true]] (some [true]) (some [true]) (1,2) (3,4) = (3,2) := by decide
theorem no_code :
    paired [[]] [[]] none none (1,2) (3,4) = (3,4) := rfl
theorem different_content :
    paired [[false]] [[true]] (some [true]) (some [false]) (1,2) (3,4) = (3,4) := by decide
theorem collision :
    4 ∉ ([5] : List Nat) ∧ activated [true] ([5].map (fun _ : Nat => [true])) = true :=
  alias_risk (encode := fun _ : Nat => [true]) (x := 4) (y := 5) (by decide) rfl

end IPFSLogic.Tests.SupportGate

#print axioms IPFSLogic.Tests.SupportGate.hits_mid
#print axioms IPFSLogic.Tests.SupportGate.prefix_only
#print axioms IPFSLogic.Tests.SupportGate.added_tail
#print axioms IPFSLogic.Tests.SupportGate.duplicate
#print axioms IPFSLogic.Tests.SupportGate.empty_bank
#print axioms IPFSLogic.Tests.SupportGate.mixed_forward
#print axioms IPFSLogic.Tests.SupportGate.mixed_inverse
#print axioms IPFSLogic.Tests.SupportGate.no_code
#print axioms IPFSLogic.Tests.SupportGate.different_content
#print axioms IPFSLogic.Tests.SupportGate.collision
end VerifySupportGate

section VerifyPassageBank

/- Synthetic text. All examples check proposals or byte reconstruction only. -/
set_option autoImplicit false
set_option maxRecDepth 16384
set_option maxHeartbeats 4000000
namespace IPFSLogic.Tests.PassageBank
open USCode.Surface USCode.Passage USCode.PassageBank

def splitExample := "\tRègle  one.\r\nA?\u00a0B!  tail \t"
def text1 := w "“part” means disk and sleeve."
def labels (t : Text) := (classify t).all.map (fun x => x.kind.tag)

theorem whitespace :
    USCode.PassageBank.split splitExample =
      [⟨w "\t",w "Règle  one."⟩,⟨w "\r\n",w "A?"⟩,⟨w "\u00a0",w "B!"⟩,
       ⟨w "  ",w "tail"⟩,⟨w " \t",[]⟩] := by decide

theorem no_synthetic_text :
    USCode.PassageBank.split "\r\n\u3000" = [⟨w "\r\n\u3000",[]⟩] := by decide

theorem no_break :
    USCode.PassageBank.split "7.11?A !B." = [⟨[],w "7.11?A !B."⟩] := by decide

theorem all_definitions :
    labels text1 = ["definition","compoundDefinition"] := by decide

theorem ambiguous_recovery : USCode.PassageBank.read (classify text1) = some text1 :=
  read_iff.mpr rfl

def changesRejected (s : Text) : Bool :=
  match (classify s).all with
  | [] => false
  | [_] => false
  | [p,q] =>
    [Content.terms p [],.terms q [],.terms q [p],.terms p [p],.terms p [q,q],
      .terms p [⟨q.kind,[]⟩],.unresolved s,.outside s].all
      (fun k => (USCode.PassageBank.read k).isNone)
  | _ :: _ :: _ :: _ => false

theorem every_alternative : changesRejected text1 = true := by decide

theorem mental_cue :
    (labels (w "A person who knows that danger exists shall report.")).contains "mental" =
      true := by decide

theorem cross_reference :
    (labels (w "For filing, see section 12(a).")).contains "topic" = true := by decide

theorem multi_cue :
    (labels (w "A may act and must pay.")).contains "modalChain" = true := by decide

theorem comparable_modal :
    (labels (w "The board shall file.")).contains "modal" = true := by decide

theorem pending_text :
    classify (w "X!") = .unresolved (w "X!") := by decide

theorem empty_layout : classify [] = .layout := by decide

theorem invalid_language : lookup "status " = none := by decide

theorem bad_term :
    USCode.PassageBank.read (.terms ⟨.mental,w "fake"⟩ []) = none := by decide

theorem overlap_only_at_source :
    (⟨⟨"v2","s",1,2⟩,⟨.topic,[]⟩⟩ : Item) ∉ index ⟨"v1","s",0,1⟩ text1 := by
  intro m
  have e : 1 = (0 : Nat) := congrArg Place.firstByte (index_exact.mp m).1
  exact Nat.noConfusion e

theorem preserves_all :
    USCode.PassageBank.reverse (represent (USCode.PassageBank.split splitExample)) =
      some (USCode.PassageBank.split splitExample) :=
  recover_all _


/- A split immediately after the abbreviation belongs to the search
   view. It must not hide the longer modal term. -/
open USCode

def prose := w "The U.S. board shall send records."
def paragraph := w "The board shall send records."
def page : StatuteIndex.Source := ⟨"v3","m", [195,169] ++ prose⟩
def place : Place := ⟨"v3","m",2,2 + prose.length⟩

theorem split_identity (s : String) :
    material (USCode.PassageBank.split s) = w s := lossless _

theorem restore_whole :
    reopen (window prose) = some prose ∧
      dividedView (window prose) = some (represent (segments prose)) :=
  ⟨reopen_iff.mpr rfl,(preserves_segments (reopen_iff.mpr rfl)).1⟩

theorem whole_is_not_a_fragment :
    reopen (.divided (represent (segments prose))) ≠ some prose := by
  intro h
  have a : proposals prose ≠ [] := by decide
  exact a (divided_iff.mp h).1

def alternatives : Bool :=
  match window paragraph with
  | .intact x [y] =>
    [Window.intact x [], .intact y [], .intact y [x], .intact x [x],
      .intact x [y,y], .intact ⟨x.kind,w "broken"⟩ [y],
      .divided [⟨[],.unresolved paragraph⟩]].all (fun b => (reopen b).isNone)
  | _ => false

#guard (window prose).whole.map (·.kind.tag) == ["modal"]
#guard (segments prose).length == 2
#guard (window paragraph).whole.map (·.kind.tag) == ["modal","ground"]
#guard alternatives
#guard (reopen (.divided [⟨[],.unresolved (w "A? B.")⟩])).isNone
#guard (reopen (window (w splitExample))) == some (w splitExample)
#guard (reopen (window [])) == some []
#guard (window (List.replicate 8301 65)).whole.isEmpty
#guard (bindWindow page place (window prose)).isSome
#guard (bindWindow { page with edition := "v2" } place (window prose)).isNone
#guard (bindWindow page { place with source := "other" } (window prose)).isNone
#guard (bindWindow page { place with firstByte := 1 } (window prose)).isNone
#guard (bindWindow page { place with stopByte := place.stopByte + 1 } (window prose)).isNone
#guard (bindWindow { page with material := [195,169] ++ paragraph } place (window prose)).isNone
#guard (bindWindow page place (.divided (represent (segments prose)))).isNone

/-- The unchecked reading cannot be selected. A cache hit needs the
    same location even when the prose and every alternative agree. -/
def routeCheck : Bool :=
  match bindWindow page place (window prose) with
  | none => false
  | some e =>
    let tags := ProofRouter.keys e.ref.forms
    let req : ProofRouter.Request := ⟨place,tags,tags,.reuse⟩
    let good := some e.ref
    let changed := some { e.ref with location := {place with firstByte := 0} }
    let pay := ProofRouter.replay e
    let p := Passage.index place prose
    (pay good req).isSome && (pay changed req).isNone &&
    (pay good { req with prose := [] }).isNone && (pay good { req with terms := [] }).isNone &&
    (pay good { req with route := .omit }).isNone &&
    (pay none { req with route := .expand }).isSome &&
    (p.any (fun x => ReadingIndex.select p [x] x && !(ReadingIndex.select p [] x)))

#guard routeCheck

end IPFSLogic.Tests.PassageBank

#print axioms IPFSLogic.Tests.PassageBank.whitespace
#print axioms IPFSLogic.Tests.PassageBank.no_synthetic_text
#print axioms IPFSLogic.Tests.PassageBank.no_break
#print axioms IPFSLogic.Tests.PassageBank.all_definitions
#print axioms IPFSLogic.Tests.PassageBank.ambiguous_recovery
#print axioms IPFSLogic.Tests.PassageBank.every_alternative
#print axioms IPFSLogic.Tests.PassageBank.mental_cue
#print axioms IPFSLogic.Tests.PassageBank.cross_reference
#print axioms IPFSLogic.Tests.PassageBank.multi_cue
#print axioms IPFSLogic.Tests.PassageBank.comparable_modal
#print axioms IPFSLogic.Tests.PassageBank.pending_text
#print axioms IPFSLogic.Tests.PassageBank.empty_layout
#print axioms IPFSLogic.Tests.PassageBank.invalid_language
#print axioms IPFSLogic.Tests.PassageBank.bad_term
#print axioms IPFSLogic.Tests.PassageBank.overlap_only_at_source
#print axioms IPFSLogic.Tests.PassageBank.preserves_all
#print axioms IPFSLogic.Tests.PassageBank.split_identity
#print axioms IPFSLogic.Tests.PassageBank.restore_whole
#print axioms IPFSLogic.Tests.PassageBank.whole_is_not_a_fragment
end VerifyPassageBank

section VerifyStatuteIndex

set_option autoImplicit false
set_option maxRecDepth 12000
set_option maxHeartbeats 3000000
namespace IPFSLogic.Tests.StatuteIndex
open USCode USCode.Surface USCode.StatuteIndex ReadingIndex

def exampleText := w "The board may not act."
def versionA : Source := ⟨"v1","doc",w "§ The board may not act. More."⟩
def address : Passage.Place := ⟨"v1","doc",3,25⟩
def proposal : Modal.Packet := ⟨[],[],.named,w "The board",.may,true,false,w "act"⟩
def entry (k : Modality.Sense) : StatuteIndex.Entry := ⟨address,⟨proposal,k⟩⟩
def catalog := book versionA address exampleText

theorem three_readings : catalog =
    [entry .prohibition, entry .noPermission, entry .permitOmission] := by decide

theorem no_approval : select catalog [] (entry .prohibition) ≠ true := without_evidence

theorem no_transfer :
    select catalog [entry .noPermission] (entry .prohibition) = false := by decide

theorem no_cross_release :
    book {versionA with edition := "v2"} address exampleText = [] := by decide

theorem no_cross_source :
    book versionA {address with source := "doc2"} exampleText = [] := by decide

theorem no_unicode_shift :
    book versionA {address with firstByte := 2} exampleText = [] := by decide

theorem no_clipped_suffix :
    book versionA {address with stopByte := 100} exampleText = [] := by decide

theorem no_new_language :
    book versionA address (w "The board may act.") = [] := by decide

theorem positive :
    select catalog [entry .permitOmission] (entry .permitOmission) = true := by decide

theorem no_swapping :
    select catalog [⟨address,⟨{proposal with negative := false},.permission⟩⟩]
      (entry .permitOmission) = false := by decide

theorem compiled :
    Datalog.Derives (frames catalog) (FrameProgram.program [] (frames catalog))
      (slot (entry .prohibition)) := by
  apply (compiled_iff _).mpr
  apply frame_iff.mpr
  rw [three_readings]
  exact .head _

end IPFSLogic.Tests.StatuteIndex

#print axioms IPFSLogic.Tests.StatuteIndex.three_readings
#print axioms IPFSLogic.Tests.StatuteIndex.no_approval
#print axioms IPFSLogic.Tests.StatuteIndex.no_transfer
#print axioms IPFSLogic.Tests.StatuteIndex.no_cross_release
#print axioms IPFSLogic.Tests.StatuteIndex.no_cross_source
#print axioms IPFSLogic.Tests.StatuteIndex.no_unicode_shift
#print axioms IPFSLogic.Tests.StatuteIndex.no_clipped_suffix
#print axioms IPFSLogic.Tests.StatuteIndex.no_new_language
#print axioms IPFSLogic.Tests.StatuteIndex.positive
#print axioms IPFSLogic.Tests.StatuteIndex.no_swapping
#print axioms IPFSLogic.Tests.StatuteIndex.compiled
end VerifyStatuteIndex

section VerifyProofRouter

set_option autoImplicit false
set_option maxRecDepth 16384
set_option maxHeartbeats 4000000
namespace IPFSLogic.Tests.ProofRouter
open USCode USCode.Surface USCode.Passage USCode.ProofRouter

def wording := w "“part” means disk and sleeve."
def address : Place := ⟨"v1","mock",0,wording.length⟩
def ref : ProofRouter.Reference := ⟨address,wording,options wording⟩
def task : Lesson := ⟨ref,by decide,rfl⟩

def takeBoth := keys ref.forms
def perfect (a : Style) : Request := ⟨address,takeBoth,takeBoth,a⟩

theorem expected : takeBoth = [.basic .definition,.basic .compoundDefinition] := by decide

theorem canonical : (certify ref).isSome = true := by decide

theorem omission : (certify {ref with forms := ref.forms.take 1}).isNone = true := by decide

theorem empty : (certify ⟨address,w "X!",[]⟩).isNone = true := by decide

theorem cache : (replay task (some ref) (perfect .reuse)).isSome = true := by decide

theorem miss : replay task none (perfect .reuse) = none := by decide

theorem stale_release :
    replay task (some {ref with location := {address with edition := "old"}})
      (perfect .reuse) = none := by decide

theorem verify_without_cache :
    (replay task none (perfect .expand)).isSome = true := by decide

theorem verify_after_release_change :
    (replay task (some {ref with location := {address with edition := "old"}})
      (perfect .expand)).isSome = true := by decide

theorem omitted_code :
    replay task (some ref) {(perfect .reuse) with prose := [.basic .definition]} = none := by decide

theorem omitted_inverse :
    replay task none {(perfect .expand) with terms := [.basic .definition]} = none := by decide

theorem duplicate :
    replay task none {(perfect .expand) with terms := [.basic .definition,.basic .definition]} =
      none := by decide

theorem order :
    replay task (some ref) {(perfect .reuse) with prose := takeBoth.reverse} = none := by decide

theorem extra_proof :
    (cost ref .expand).proof = 3 ∧ (cost ref .repeatProof).proof = 6 := by decide

theorem no_omission_bonus :
    replay task (some ref) (perfect .omit) = none ∧
    replay task (some ref) (perfect .missing) = none := by decide

theorem extra_words :
    (cost ref .expand).clause < (cost ref .repeatClause).clause :=
  twice_size task

end IPFSLogic.Tests.ProofRouter

#print axioms IPFSLogic.Tests.ProofRouter.expected
#print axioms IPFSLogic.Tests.ProofRouter.canonical
#print axioms IPFSLogic.Tests.ProofRouter.omission
#print axioms IPFSLogic.Tests.ProofRouter.empty
#print axioms IPFSLogic.Tests.ProofRouter.cache
#print axioms IPFSLogic.Tests.ProofRouter.miss
#print axioms IPFSLogic.Tests.ProofRouter.stale_release
#print axioms IPFSLogic.Tests.ProofRouter.verify_without_cache
#print axioms IPFSLogic.Tests.ProofRouter.verify_after_release_change
#print axioms IPFSLogic.Tests.ProofRouter.omitted_code
#print axioms IPFSLogic.Tests.ProofRouter.omitted_inverse
#print axioms IPFSLogic.Tests.ProofRouter.duplicate
#print axioms IPFSLogic.Tests.ProofRouter.order
#print axioms IPFSLogic.Tests.ProofRouter.extra_proof
#print axioms IPFSLogic.Tests.ProofRouter.no_omission_bonus
#print axioms IPFSLogic.Tests.ProofRouter.extra_words
end VerifyProofRouter

section VerifyRouteFeatures

set_option autoImplicit false
namespace IPFSLogic.Tests.RouteFeatures
open USCode USCode.Surface USCode.RouteFeatures

def atom := w "1\tequivalent \"term\" (literal \"x or y\")"
def alternatives := w "1\tequivalent \"term\" (eitherOf \"x\" \"y\")"
def conflict : Pair Nat := ⟨7,7,.basic .definition,.basic .compoundDefinition⟩

theorem one : signal atom = .unary := by decide
theorem two : signal alternatives = .binary := by decide
theorem escape : signal (w "(f \"quoted \\\" heading (national)\" \"é\")") = .binary := by decide
theorem outside : signal (w "\"(f)\"") = .quiet := by decide
theorem unbalanced : signal (w "(f \"clause)") = .quiet := by decide
theorem nested : signal (w "(f (g \"clause\"))") = .quiet := by decide
theorem repeated : signal (w "(f \"x\")(g \"y\")") = .quiet := by decide
theorem too_many : signal (w "(f \"x\" \"y\" \"z\")") = .quiet := by decide
theorem clash : Clash conflict := ⟨rfl,by decide⟩
theorem at_least_two (f : Nat → Passage.Language) :
    2 ≤ losses f [conflict,conflict] :=
  lower_bound f (xs:=[conflict,conflict]) ⟨clash,clash,True.intro⟩

theorem now_distinct : augment 7 atom ≠ augment 7 alternatives :=
  IPFSLogic.USCode.RouteFeatures.split one two

end IPFSLogic.Tests.RouteFeatures

#print axioms IPFSLogic.Tests.RouteFeatures.one
#print axioms IPFSLogic.Tests.RouteFeatures.two
#print axioms IPFSLogic.Tests.RouteFeatures.escape
#print axioms IPFSLogic.Tests.RouteFeatures.outside
#print axioms IPFSLogic.Tests.RouteFeatures.unbalanced
#print axioms IPFSLogic.Tests.RouteFeatures.nested
#print axioms IPFSLogic.Tests.RouteFeatures.repeated
#print axioms IPFSLogic.Tests.RouteFeatures.too_many
#print axioms IPFSLogic.Tests.RouteFeatures.clash
#print axioms IPFSLogic.Tests.RouteFeatures.at_least_two
#print axioms IPFSLogic.Tests.RouteFeatures.now_distinct
end VerifyRouteFeatures

section VerifySectionLabel

set_option autoImplicit false
namespace IPFSLogic.Tests.SectionLabel
open USCode USCode.Surface USCode.SectionLabel

def token : Label := ⟨true,[w "276c",w "7"]⟩
def ask : Request := ⟨⟨"first","row",0,12⟩,w "2",token⟩
def site : Association := ⟨"row","first",⟨1,42⟩,w "/us/usc/t2/s276c-7"⟩
def other : Association := {site with atSite := ⟨2,3⟩}

theorem bare : forward (w "§ 5531.") = some ⟨false,[w "5531"]⟩ := by decide
theorem printed_dash : forward (w "§ 276c–7.") = some token := by decide
theorem recovered : inverse (encode token) = some (w "§ 276c–7.") := USCode.SectionLabel.exact printed_dash
theorem different_style : encode token ≠ encode {token with wide := false} := by decide
theorem no_double : forward (w "§§ 3–5.") = none := by decide
theorem no_range : forward (w "§ 3 – 5.") = none := by decide
theorem no_end : forward (w "§ 34") = none := by decide
theorem no_clause : forward (w "§ 4. Pay X.") = none := by decide
theorem reject_inexact : forward (w "§ 276c—7.") = none := by decide
theorem positive : result ask [site] = .single site.atSite := by decide
theorem no_shift : result {ask with atText := {ask.atText with firstByte := 1}} [site] = .absent := by decide
theorem no_transfer : result ask [{site with edition := "other"}] = .absent := by decide
theorem different_title : result {ask with title := w "3"} [site] = .absent := by decide
theorem repeated : (result ask [site,other]).scalar = none := by decide
theorem preserve : (result ask [site,other]).destinations = [site.atSite,other.atSite] := by decide

end IPFSLogic.Tests.SectionLabel

#print axioms IPFSLogic.Tests.SectionLabel.bare
#print axioms IPFSLogic.Tests.SectionLabel.printed_dash
#print axioms IPFSLogic.Tests.SectionLabel.recovered
#print axioms IPFSLogic.Tests.SectionLabel.different_style
#print axioms IPFSLogic.Tests.SectionLabel.no_double
#print axioms IPFSLogic.Tests.SectionLabel.no_range
#print axioms IPFSLogic.Tests.SectionLabel.no_end
#print axioms IPFSLogic.Tests.SectionLabel.no_clause
#print axioms IPFSLogic.Tests.SectionLabel.reject_inexact
#print axioms IPFSLogic.Tests.SectionLabel.positive
#print axioms IPFSLogic.Tests.SectionLabel.no_shift
#print axioms IPFSLogic.Tests.SectionLabel.no_transfer
#print axioms IPFSLogic.Tests.SectionLabel.different_title
#print axioms IPFSLogic.Tests.SectionLabel.repeated
#print axioms IPFSLogic.Tests.SectionLabel.preserve
end VerifySectionLabel

section VerifyItemList

set_option autoImplicit false
set_option maxRecDepth 12000
set_option maxHeartbeats 5000000
namespace IPFSLogic.Tests.ItemList
open USCode USCode.Surface USCode.ItemList

def sample := w "Duties\n(a) The board shall—\n(1) keep records; and\n(2) file reports."
def p : Packet := ⟨w "Duties\n(a) The board shall",⟨w "1",w "keep records",.joint⟩,
  ⟨w "2",w "file reports",.stop⟩,[]⟩

theorem written : forward sample = some p := by decide
theorem replayed : inverse (encode p) = some sample := USCode.ItemList.exact written
theorem longer : (forward (w "The board may—\n(A) read;\n(B) write; or\n(C) copy.")).isSome := by decide
theorem without_link :
    (forward (w "The board shall file—\n(i) records;\n(ii) reports.")).isSome := by decide
theorem duplicate : forward (w "The board shall—\n(1) read; and\n(1) write.") = none := by decide
theorem truncated : forward (w "The board shall—\n(1) read; and") = none := by decide
theorem another_modal :
    forward (w "The board may—\n(A) read; or\n(B) the chair shall write.") = none := by decide
theorem premature :
    forward (w "The board shall—\n(A) read; or\n(B) file; and\n(C) write.") = none := by decide
theorem missing_stop :
    forward (w "The board shall—\n(1) read; and\n(2) write;") = none := by decide
theorem bad_key :
    forward (w "The board shall—\n(i) read; and\n(ii write.") = none := by decide
theorem different_choice :
    encode p ≠ encode {p with first := {p.first with ending := .choice}} := by decide
theorem swapped :
    inverse (encode {p with first := p.second,second := p.first}) = none := by decide

end IPFSLogic.Tests.ItemList

#print axioms IPFSLogic.Tests.ItemList.written
#print axioms IPFSLogic.Tests.ItemList.replayed
#print axioms IPFSLogic.Tests.ItemList.longer
#print axioms IPFSLogic.Tests.ItemList.without_link
#print axioms IPFSLogic.Tests.ItemList.duplicate
#print axioms IPFSLogic.Tests.ItemList.truncated
#print axioms IPFSLogic.Tests.ItemList.another_modal
#print axioms IPFSLogic.Tests.ItemList.premature
#print axioms IPFSLogic.Tests.ItemList.missing_stop
#print axioms IPFSLogic.Tests.ItemList.bad_key
#print axioms IPFSLogic.Tests.ItemList.different_choice
#print axioms IPFSLogic.Tests.ItemList.swapped
end VerifyItemList

section VerifyItemScope

set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 15000
namespace IPFSLogic.Tests.ItemScope
open USCode USCode.Surface USCode.ItemList USCode.ItemScope
open TDFOL

def pack : Packet := ⟨w "The clerk may",⟨w "1",w "copy papers",.joint⟩,
  ⟨w "2",w "send notices",.stop⟩,[]⟩
def left : Modal.Packet := ⟨[],[],.named,w "The clerk",.may,false,false,w "copy papers"⟩
def right := {left with payload := w "send notices"}

theorem parsed : forward (render pack) = some pack := by decide
theorem yes : links pack = [.together] := by decide
theorem unresolved : links {pack with first := {pack.first with ending := .next}} =
    [.together,.alternative] := by decide
theorem alternative : links {pack with first := {pack.first with ending := .choice}} =
    [.alternative] := by decide

def reading (sc : Scope) : USCode.ItemScope.Reading pack where
  first := left
  others := [right]
  cue := .permission
  link := .together
  scope := sc
  source := parsed
  agreed := by rfl
  context := by
    intro u mem
    cases mem with
    | head => rfl
    | tail _ h =>
      cases h with
      | head => rfl
      | tail _ z => cases z
  supported := by
    intro u mem
    cases mem with
    | head => exact .head _
    | tail _ h =>
      cases h with
      | head => exact .head _
      | tail _ z => cases z
  spelling := .head _

theorem shared (e : Status.Reading Bool) (w : Bool) (t : Nat) :
    holds (Status.model e) empty (statement (reading .shared)) w t ↔
    (e.applicable [] w t → ∃ v, e.ideal w t v ∧
      e.acts (Surface.w "copy papers") (e.referent (Surface.w "The clerk")) v t ∧
      e.acts (Surface.w "send notices") (e.referent (Surface.w "The clerk")) v t) :=
  semantic_at e (reading .shared) w t

theorem separate (e : Status.Reading Bool) (z : Bool) (t : Nat) :
    holds (Status.model e) empty (statement (reading .separate)) z t ↔
    (e.applicable [] z t →
      (∃ v, e.ideal z t v ∧ e.acts (w "copy papers") (e.referent (w "The clerk")) v t) ∧
      (∃ u, e.ideal z t u ∧ e.acts (w "send notices") (e.referent (w "The clerk")) u t)) :=
  semantic_at e (reading .separate) z t

end IPFSLogic.Tests.ItemScope

#print axioms IPFSLogic.Tests.ItemScope.parsed
#print axioms IPFSLogic.Tests.ItemScope.yes
#print axioms IPFSLogic.Tests.ItemScope.unresolved
#print axioms IPFSLogic.Tests.ItemScope.alternative
#print axioms IPFSLogic.Tests.ItemScope.shared
#print axioms IPFSLogic.Tests.ItemScope.separate
end VerifyItemScope

section VerifyWording

/- All strings are synthetic. Approval of a lexical form makes no
   claim that an apparent modal actually binds anyone. -/
set_option autoImplicit false
namespace IPFSLogic.Tests.Wording
open USCode.Wording USCode.Surface

def modalToken : Mark := ⟨0,false⟩
def capital : Mark := ⟨0,true⟩
def other : Mark := ⟨2,false⟩

theorem letter : modalToken.code = 1 := rfl
theorem upper : capital.code = 2 := rfl
theorem may_word : other.code = 5 := rfl
theorem reserved : codeOf 0 = none := rfl
theorem out_of_range : codeOf 256 = none := rfl
theorem wrong_format : decode [76,87,50,30,80] = none := rfl
theorem dangling : decode [76,87,49,30,31] = none := rfl
theorem cut_off : decode [76,87,49] = none := rfl
theorem no_empty : analyze [] = none := rfl
theorem tag_case : Piece.wire (.hit capital) ≠ Piece.wire (.hit modalToken) := by
  intro h
  have k : true = false := congrArg (fun t : Text => t == [31,2]) h
  exact Bool.noConfusion k

def back (x : String) : Bool :=
  let src := w x
  match forward src with
  | some p => inverse (encode p) == some src
  | none => false

def hits (s : String) :=
  (forward (w s)).map (fun p => p.filterMap (fun e =>
    match e with | .hit m => some m | _ => none))

#guard alphabet.size == 123 && checkedTable
#guard back "§ 5. Á shall pay €10 — unless β objects."
#guard back "Where possible,\n\tthe clerk  must not report.\n"
#guard back "こんにちは 🌐 — oﬃce 1⁄2  Z"
#guard back "“May” and May in a quotation"
#guard hits "mayor x_may MAY 3shall person2 abc123" == some []
#guard hits "Shall | shall may." == some [capital,modalToken,other]
#guard hits "May 12" == some [⟨2,true⟩]
#guard hits "shall—may" == some [modalToken,other]
#guard hits "a May" != hits "a may"
#guard forward [31,1] == none && forward [0] == none && forward [256] == none
#guard inverse (w "LW1" ++ [30] ++ w "shall") == none
#guard inverse (w "LW1" ++ [30,31,247]) == none
#guard inverse (w "LW1" ++ [30,31,0]) == none
#guard inverse (w "LW1" ++ [30,31,1,31,5]) == none
#guard inverse (w "LW1" ++ [30,31,1,32,31,5]) == some (w "shall may")
#guard inverse (w "LW1" ++ [30,31,1]) != some (w "Shall")
#guard inverse (w "LW1" ++ [30,31,1]) != some (w "shall not")

end IPFSLogic.Tests.Wording

#print axioms IPFSLogic.Tests.Wording.letter
#print axioms IPFSLogic.Tests.Wording.upper
#print axioms IPFSLogic.Tests.Wording.may_word
#print axioms IPFSLogic.Tests.Wording.reserved
#print axioms IPFSLogic.Tests.Wording.out_of_range
#print axioms IPFSLogic.Tests.Wording.wrong_format
#print axioms IPFSLogic.Tests.Wording.dangling
#print axioms IPFSLogic.Tests.Wording.cut_off
#print axioms IPFSLogic.Tests.Wording.no_empty
#print axioms IPFSLogic.Tests.Wording.tag_case
end VerifyWording

section VerifyWordingPolicy

/- Synthetic positives and adverse actions. Spelling inputs enter the
   backward draft as individual network actions. -/
set_option autoImplicit false
namespace IPFSLogic.Tests.WordingPolicy
open USCode.Surface USCode.Feedback USCode.Choice USCode.CheckedPolicy USCode.WordingPolicy

def s := w "I may."
def y : Text := [76,87,49,30,73,32,31,5,46]
def move : Trace := [13,1,25] ++ List.replicate 13 0
def ref : Reference := ⟨7,[40],[],s,y,[41]⟩

theorem cap_A : ordinal 65 = 27 := rfl
theorem cap_Z : ordinal 90 = 52 := rfl
theorem base_a : ordinal 97 = 1 := rfl
theorem base_z : ordinal 122 = 26 := rfl
theorem packet_width : width = 16 := rfl
theorem blank : expand [] = none := rfl
theorem zeroed : expand (List.replicate 16 0) = none := rfl
theorem overlong : expand (List.replicate 16 1) = none := rfl
theorem assembled : expand move = some [109,97,121] := rfl
theorem wrong_digit : expand (53 :: List.replicate 15 0) = none := rfl
theorem after_stop : expand ([3,0,5] ++ List.replicate 13 0) = none := rfl
theorem short : expand [1,0] = none := rfl

def test (p : Proposal) :=
  (teach task ref).map (fun e => realized e p)

#guard wordsIn (w "A_may shall 101days.") == [w "A_may",w "shall",w "101days"]
#guard draft .toTerm s [0,5] == some y
#guard draft .toWords y move == some s
#guard execute task .toTerm s [0,5] == some y && execute task .toWords y move == some s
#guard draft .toTerm s [0] == none && draft .toTerm s [0,5,0] == none
#guard draft .toWords y (move ++ [0]) == none
#guard draft .toWords y [13,1,25] == none
#guard draft .toTerm s [0,0] != none && execute task .toTerm s [0,0] == none
#guard draft .toTerm s [0,6] != none && execute task .toTerm s [0,6] == none
#guard draft .toTerm s [0,247] == none
#guard draft .toWords y (move.set 0 39) == some (w "I May.")
#guard execute task .toWords y (move.set 0 39) == none
#guard test ⟨[0,5],move,.direct⟩ == some 1024
#guard test ⟨[0,5],move,.repeatedProof⟩ == some 1022
#guard test ⟨[0,5],move,.repeatedClause⟩ == some 1014
#guard test ⟨[0,5],move,.missingProof⟩ == some 0
#guard test ⟨[0,5],move,.omitted⟩ == some 0
#guard test ⟨[0,5],move,.otherPosition⟩ == some 0
#guard test ⟨[0,0],move,.direct⟩ == some 0
#guard test ⟨[0,5],move.set 0 39,.direct⟩ == some 0
#guard (teach task {ref with source := []}).isNone
#guard (teach task {ref with evidence := []}).isNone
#guard (teach task {ref with sentence := w "I may not."}).isNone
#guard (teach task {ref with wire := [76,87,49,30] ++ s}).isNone
#guard (teach task ⟨8,[40],[],w "7.",[76,87,49,30,55,46],[41]⟩).isSome
#guard (teach task ⟨9,[40],[],w "Á may", w "LW1" ++ [30] ++ w "Á " ++ [31,5],[41]⟩).isSome

end IPFSLogic.Tests.WordingPolicy

#print axioms IPFSLogic.Tests.WordingPolicy.cap_A
#print axioms IPFSLogic.Tests.WordingPolicy.cap_Z
#print axioms IPFSLogic.Tests.WordingPolicy.base_a
#print axioms IPFSLogic.Tests.WordingPolicy.base_z
#print axioms IPFSLogic.Tests.WordingPolicy.packet_width
#print axioms IPFSLogic.Tests.WordingPolicy.blank
#print axioms IPFSLogic.Tests.WordingPolicy.zeroed
#print axioms IPFSLogic.Tests.WordingPolicy.overlong
#print axioms IPFSLogic.Tests.WordingPolicy.assembled
#print axioms IPFSLogic.Tests.WordingPolicy.wrong_digit
#print axioms IPFSLogic.Tests.WordingPolicy.after_stop
#print axioms IPFSLogic.Tests.WordingPolicy.short
end VerifyWordingPolicy

section VerifyLexicalWeights

set_option autoImplicit false
set_option maxRecDepth 4096
set_option maxHeartbeats 1500000
namespace IPFSLogic.Tests.LexicalWeights
open USCode.LexicalWeights USCode.Surface USCode.Wording

theorem first : octet 1 = [true,false,false,false,false,false,false,false] := rfl
theorem final : octet 128 = [false,false,false,false,false,false,false,true] := rfl
theorem exact_gate : fire (octet 135) (octet 135) = 1 := hit _
theorem inverse : fire (octet 135) (octet 134) = 0 := rfl
theorem mismatch_tail : fire [true,true] [true,true,false] = 0 := rfl
theorem empty : fire [] [] = 1 := rfl
theorem single : fire [true,false,true] [true,false,false] = 0 := rfl
theorem all_changed : fire [true,false] [false,true] = 0 := rfl
theorem size : (input (w "may")).length = 128 := rfl
theorem shall : fire (input (w "shall")) (input (w "shall")) = 1 := hit _
theorem case_sensitive : fire (input (w "may")) (input (w "May")) = 0 := by
  rfl
theorem ties : edited 64 [true] [true] (-20) = edited 64 [true] [false] 44 := rfl
theorem room : edited 64 [true] [false] 43 < edited 64 [true] [true] (-20) :=
  margin (hit _) (by decide) (by decide)
theorem transfer : (parameters ⟨0,false⟩).code = 1 := rfl
theorem shift : (parameters ⟨0,true⟩).code = 2 := rfl
theorem distinct : fire (octet 0) (octet 246) = 0 := rfl

end IPFSLogic.Tests.LexicalWeights

#print axioms IPFSLogic.Tests.LexicalWeights.first
#print axioms IPFSLogic.Tests.LexicalWeights.final
#print axioms IPFSLogic.Tests.LexicalWeights.exact_gate
#print axioms IPFSLogic.Tests.LexicalWeights.inverse
#print axioms IPFSLogic.Tests.LexicalWeights.mismatch_tail
#print axioms IPFSLogic.Tests.LexicalWeights.empty
#print axioms IPFSLogic.Tests.LexicalWeights.single
#print axioms IPFSLogic.Tests.LexicalWeights.all_changed
#print axioms IPFSLogic.Tests.LexicalWeights.size
#print axioms IPFSLogic.Tests.LexicalWeights.shall
#print axioms IPFSLogic.Tests.LexicalWeights.case_sensitive
#print axioms IPFSLogic.Tests.LexicalWeights.ties
#print axioms IPFSLogic.Tests.LexicalWeights.room
#print axioms IPFSLogic.Tests.LexicalWeights.transfer
#print axioms IPFSLogic.Tests.LexicalWeights.shift
#print axioms IPFSLogic.Tests.LexicalWeights.distinct
end VerifyLexicalWeights

section VerifyClauseDecoder

/- Small synthetic fixtures. No claim about the contents of an article. -/
set_option autoImplicit false
namespace IPFSLogic.Tests.ClauseDecoder
open Constitution.ClauseDecoder

def alpha : Reading :=
  ⟨.article 1,[97],[⟨"a",[.top],.purpose,[.top]⟩]⟩
def beta : Reading :=
  ⟨.amendment 1,[97],[⟨"a",[.top],.constitutive,[.top]⟩]⟩
def gamma : Reading :=
  ⟨.article 2,[98],alpha.statement⟩
def delta : Reading :=
  ⟨.article 1,[97],beta.statement⟩

theorem empty : toProgram .division [] alpha = none := rfl
theorem no_order_bias : toProgram .none [alpha,beta] alpha = none := rfl
theorem permutation : toProgram .none [beta,alpha] alpha = none := rfl
theorem scope_separates : toProgram .division [alpha,beta] alpha = some alpha.statement := rfl
theorem different_mood : toProgram .division [alpha,beta] beta = some beta.statement := rfl
theorem still_conflicts : toProgram .division [alpha,delta] alpha = none := rfl
theorem inverse_ambiguous : toText .none [alpha,gamma] gamma = none := rfl
theorem inverse_scoped : toText .division [alpha,gamma] gamma = some [98] := rfl
theorem unknown_program : toText .none [alpha] beta = none := rfl
theorem unknown_text : toProgram .none [alpha] gamma = none := rfl
theorem repeated_safe : toProgram .none [alpha,alpha] alpha = some alpha.statement := rfl
theorem reads_both : (recover (alpha.statement ++ beta.statement)).map List.length = some 2 := rfl
theorem damaged_body : recover (alpha.statement ++ [⟨"x",[.top],.purpose,[.deny]⟩]) = none := rfl
theorem damaged_guard : recover (⟨"x",[.conjoin],.purpose,[.top]⟩ :: beta.statement) = none := rfl

end IPFSLogic.Tests.ClauseDecoder

#print axioms IPFSLogic.Tests.ClauseDecoder.empty
#print axioms IPFSLogic.Tests.ClauseDecoder.no_order_bias
#print axioms IPFSLogic.Tests.ClauseDecoder.permutation
#print axioms IPFSLogic.Tests.ClauseDecoder.scope_separates
#print axioms IPFSLogic.Tests.ClauseDecoder.different_mood
#print axioms IPFSLogic.Tests.ClauseDecoder.still_conflicts
#print axioms IPFSLogic.Tests.ClauseDecoder.inverse_ambiguous
#print axioms IPFSLogic.Tests.ClauseDecoder.inverse_scoped
#print axioms IPFSLogic.Tests.ClauseDecoder.unknown_program
#print axioms IPFSLogic.Tests.ClauseDecoder.unknown_text
#print axioms IPFSLogic.Tests.ClauseDecoder.repeated_safe
#print axioms IPFSLogic.Tests.ClauseDecoder.reads_both
#print axioms IPFSLogic.Tests.ClauseDecoder.damaged_body
#print axioms IPFSLogic.Tests.ClauseDecoder.damaged_guard
end VerifyClauseDecoder

section VerifyClausePolicy

/- Small arbitrary words. These do not describe a constitutional rule. -/
set_option autoImplicit false
namespace IPFSLogic.Tests.ClausePolicy
open USCode.Surface USCode.Feedback USCode.Choice USCode.CheckedPolicy
open Constitution.ClauseDecoder Constitution.ClausePolicy

def a : Reading :=
  ⟨.article 4,[97],[⟨"x",[.top],.purpose,[.item (.fact "A")]⟩]⟩
def b : Reading :=
  ⟨.amendment 4,[97],[⟨"x",[.top],.constitutive,[.item (.fact "A")]⟩]⟩
def c : Reading := ⟨.article 1,[98],a.statement⟩
def d : Reading := ⟨.article 1,[99],a.statement ++ b.statement⟩
def e : Reading := ⟨.article 1,[100],b.statement ++ a.statement⟩
def ref (x : Reading) : Reference := ⟨7,[40],[],x.wording,term x,[41]⟩
def offer (all : List Reading) (r : Reference) (p : Proposal) :=
  (teach (task all) r).map (fun lesson => realized lesson p)
def test (u v : Text) (f : Form) := offer [a,d,e] (ref d) ⟨u,v,f⟩

theorem purpose : modality .purpose = w "purpose" := rfl
theorem no_power : modality (.lacks .power) = w "no:power" := rfl
theorem power : modality (.position .power) = w "power" := rfl
theorem negation : opBytes .deny = w "!" := rfl
theorem disjunction : opBytes .choose = w "|" := rfl
theorem conjunction : opBytes .conjoin = w "&" := rfl
theorem floor : mode .atLeast = "ge" := rfl
theorem ceiling : mode .atMost = "le" := rfl
theorem no_shortcut : (task [a]).draft .toTerm [97] [11] = some [11] := rfl
theorem one : scope .none .preamble [a,b] = [a,b] := rfl

#guard term a == w "x\t1\tpurpose\tp:A"
#guard scope .division (.article 4) [a,b,c] == [a]
#guard test (term d) d.wording .direct == some 1024
#guard test (term d) d.wording .repeatedProof == some 1022
#guard test (term d) d.wording .repeatedClause == some (1023-(term d).length)
#guard test (term d) d.wording .missingProof == some 0
#guard test (term d) d.wording .omitted == some 0
#guard test (term d) d.wording .otherPosition == some 0
#guard test (term a) d.wording .direct == some 0
#guard test (term e) d.wording .direct == some 0
#guard test (term d) e.wording .direct == some 0
#guard test (term d) [] .direct == some 0
#guard test ((term d).dropLast) d.wording .direct == some 0
#guard test (term d ++ [32]) d.wording .direct == some 0
#guard offer [a,b] (ref a) ⟨term a,a.wording,.direct⟩ == none
#guard offer [a,c] (ref a) ⟨term a,a.wording,.direct⟩ == none
#guard offer [a] {(ref a) with evidence := []} ⟨term a,a.wording,.direct⟩ == none
#guard offer (scope .division a.division [a,b,c]) (ref a) ⟨term a,a.wording,.direct⟩ == some 1024

end IPFSLogic.Tests.ClausePolicy

#print axioms IPFSLogic.Tests.ClausePolicy.purpose
#print axioms IPFSLogic.Tests.ClausePolicy.no_power
#print axioms IPFSLogic.Tests.ClausePolicy.power
#print axioms IPFSLogic.Tests.ClausePolicy.negation
#print axioms IPFSLogic.Tests.ClausePolicy.disjunction
#print axioms IPFSLogic.Tests.ClausePolicy.conjunction
#print axioms IPFSLogic.Tests.ClausePolicy.floor
#print axioms IPFSLogic.Tests.ClausePolicy.ceiling
#print axioms IPFSLogic.Tests.ClausePolicy.no_shortcut
#print axioms IPFSLogic.Tests.ClausePolicy.one
end VerifyClausePolicy

section VerifyPresentment

set_option autoImplicit false
namespace IPFSLogic.Tests.Presentment
open Norms Constitution.Presentment

def quiet : Journal := fun _ => .yes
def atOffset (k : Nat) (v : Observation) : Journal := fun i => if i = k then v else .yes

theorem rest_of_day : unreturned (atOffset 0 .no) 11 = .no := by decide
theorem first_is_sunday : day .sat 1 = .sun ∧ elapsed .sat 1 = 0 := by decide
theorem not_ten_calendar :
    elapsed .wed 10 = 9 ∧ day .wed 11 = .sun ∧ elapsed .wed 11 = 9 ∧
    elapsed .thu 10 = 8 ∧ day .thu 10 = .sun := by decide
theorem still_pending : atTime .wed quiet .no 11 = (.unknown,.no) := by decide
theorem unblocked : atTime .wed quiet .no 12 = (.yes,.no) := by decide
theorem blocked : atTime .wed quiet .yes 12 = (.no,.yes) := by decide
theorem last_return : atTime .wed (atOffset 12 .no) .no 12 = (.no,.no) := by decide
theorem gap : atTime .wed (atOffset 11 .unknown) .no 12 = (.unknown,.no) := by decide
theorem no_guess : atTime .wed quiet .unknown 12 = (.unknown,.unknown) := by decide
theorem later_return : atTime .tue (atOffset 12 .no) .no 12 = (.yes,.no) := by decide
theorem saturday_counts : day .tue 11 = .sat ∧ elapsed .tue 11 = 10 := by decide
theorem observation_gap : atTime .tue (atOffset 5 .unknown) .yes 11 = (.no,.unknown) := by decide

theorem stutter (d : Weekday) : TLA.spec (clock d) (fun _ => 0) 0 ∧
    ¬∃ i, (fun _ : Nat => 0) i = boundary d := by
  constructor
  · exact ⟨rfl,fun _ _ => .inr rfl⟩
  · rintro ⟨_,h⟩
    cases d <;> contradiction

end IPFSLogic.Tests.Presentment

#print axioms IPFSLogic.Tests.Presentment.rest_of_day
#print axioms IPFSLogic.Tests.Presentment.first_is_sunday
#print axioms IPFSLogic.Tests.Presentment.not_ten_calendar
#print axioms IPFSLogic.Tests.Presentment.still_pending
#print axioms IPFSLogic.Tests.Presentment.unblocked
#print axioms IPFSLogic.Tests.Presentment.blocked
#print axioms IPFSLogic.Tests.Presentment.last_return
#print axioms IPFSLogic.Tests.Presentment.gap
#print axioms IPFSLogic.Tests.Presentment.no_guess
#print axioms IPFSLogic.Tests.Presentment.later_return
#print axioms IPFSLogic.Tests.Presentment.saturday_counts
#print axioms IPFSLogic.Tests.Presentment.observation_gap
#print axioms IPFSLogic.Tests.Presentment.stutter
end VerifyPresentment

section VerifyInability

/- Synthetic declarations and vote counts. The two congressional clock
   origins are deliberately tested with equal numerical day counts. -/
set_option autoImplicit false
namespace IPFSLogic.Tests.Inability
open Constitution.Inability Norms

def vp : Notice := ⟨.yes,⟨6,11⟩,.unknown,⟨0,0⟩⟩
def council : Notice := ⟨.yes,⟨0,0⟩,.yes,⟨6,11⟩⟩
def tally : Decision := ⟨.yes,⟨6,9⟩,⟨8,12⟩⟩
def contested := status vp .yes (.witnessed .contrary 4 council)

theorem executive : authorization vp = .yes := rfl
theorem legislative : authorization council = .yes := rfl
theorem no_tie : authorization ⟨.yes,⟨6,12⟩,.no,⟨9,10⟩⟩ = .no := rfl
theorem law_needed : authorization {council with createdByLaw := .unknown} = .unknown := rfl
theorem service : authorization {vp with delivered := .unknown} = .unknown := rfl
theorem contrary_needed :
    status vp .unknown (.closedNegative .contrary 4) .yes .pending = .openReview := rfl
theorem still_open :
    status vp .yes (.closedNegative .contrary 3) .yes .pending = .openReview := rfl
theorem no_challenge :
    status vp .yes (.closedNegative .contrary 4) .unknown .pending = .resumeNoChallenge := rfl
theorem late_declaration :
    status vp .yes (.witnessed .contrary 5 council) .no .pending = .openReview := rfl
theorem exact_two_thirds : finding tally = .yes := rfl
theorem no_pooling : finding {tally with house := ⟨5,9⟩, senate := ⟨12,12⟩} = .no := rfl
theorem malformed : finding {tally with senate := ⟨13,12⟩} = .unknown := rfl
theorem empty : finding {tally with senate := ⟨0,0⟩} = .unknown := rfl
theorem both_by_day : contested .yes (.witnessed .receipt 21 tally) = .continueActing := rfl
theorem different_origin : contested .no (.witnessed .receipt 21 tally) = .openReview := rfl
theorem unknown_origin : contested .unknown (.witnessed .receipt 20 tally) = .openReview := rfl
theorem required_date :
    contested .no (.witnessed .requiredAssembly 21 tally) = .continueActing := rfl
theorem actual_date : contested .no (.witnessed .actualAssembly 20 tally) = .openReview := rfl
theorem late_vote : contested .no (.witnessed .requiredAssembly 22 tally) = .openReview := rfl
theorem negative_after_cutoff :
    contested .no (.closedNegative .requiredAssembly 21) = .resumeAfterCongress := rfl
theorem premature :
    contested .yes (.closedNegative .receipt 20) = .openReview := rfl
theorem assembly_on_hour : assemblyEvidence (some 48) = .yes := rfl
theorem assembly_late : assemblyEvidence (some 49) = .no := rfl
theorem assembly_missing : assemblyEvidence none = .unknown := rfl

end IPFSLogic.Tests.Inability

#print axioms IPFSLogic.Tests.Inability.executive
#print axioms IPFSLogic.Tests.Inability.legislative
#print axioms IPFSLogic.Tests.Inability.no_tie
#print axioms IPFSLogic.Tests.Inability.law_needed
#print axioms IPFSLogic.Tests.Inability.service
#print axioms IPFSLogic.Tests.Inability.contrary_needed
#print axioms IPFSLogic.Tests.Inability.still_open
#print axioms IPFSLogic.Tests.Inability.no_challenge
#print axioms IPFSLogic.Tests.Inability.late_declaration
#print axioms IPFSLogic.Tests.Inability.exact_two_thirds
#print axioms IPFSLogic.Tests.Inability.no_pooling
#print axioms IPFSLogic.Tests.Inability.malformed
#print axioms IPFSLogic.Tests.Inability.empty
#print axioms IPFSLogic.Tests.Inability.both_by_day
#print axioms IPFSLogic.Tests.Inability.different_origin
#print axioms IPFSLogic.Tests.Inability.unknown_origin
#print axioms IPFSLogic.Tests.Inability.required_date
#print axioms IPFSLogic.Tests.Inability.actual_date
#print axioms IPFSLogic.Tests.Inability.late_vote
#print axioms IPFSLogic.Tests.Inability.negative_after_cutoff
#print axioms IPFSLogic.Tests.Inability.premature
#print axioms IPFSLogic.Tests.Inability.assembly_on_hour
#print axioms IPFSLogic.Tests.Inability.assembly_late
#print axioms IPFSLogic.Tests.Inability.assembly_missing
end VerifyInability

section VerifySeparatorWeights

set_option autoImplicit false
set_option maxRecDepth 8192
set_option maxHeartbeats 3600000
namespace IPFSLogic.Tests.SeparatorWeights
open USCode.Surface USCode.SeparatorWeights

def exampleText := w "A may act and must pay."
def mapped := w "MC1\t\tA\tmay\tact and\tmust\tpay"
theorem plain : plan .toTerm exampleText = [2,1,1,0,1,1] := by decide
theorem reverseSteps : plan .toWords mapped = [4,1,1,1,1] := by decide
theorem absentHeader : plan .toTerm (w "may act and must pay.") = [3,1,0,1,1] := by decide
theorem heading : plan .toTerm (w "This title\nshall not apply but must settle.") =
    [0,0,3,0,1,0,1,1] := by decide
theorem negative : plan .toTerm (w "A may not, outside court, act and shall wait.") =
    [2,1,0,1,0,0,0,1,1] := by decide
theorem qualified : plan .toTerm (w "B is required to wait but is allowed to act.") =
    [2,1,0,0,1,0,1,0,0,1] := by decide
theorem commaEnds : plan .toTerm (w "X shall, not later, pay and may, then, act.") =
    [2,1,1,0,0,0,1,1,0] := by decide
theorem noHeadingReverse : plan .toWords (w "MC1\t\t\tshall\tact and\tmay\tpay") =
    [4,4,1,1,1] := by decide
theorem direct : decode .toTerm exampleText = some mapped := by decide
theorem inverse : decode .toWords mapped = some exampleText := by decide
theorem broken : decode .toWords (mapped ++ [9]) = none := by decide
theorem otherGrammar : decode .toTerm (w "He may depart.") = none := by decide
theorem protectedForm : decode .toTerm (w "A shall act as the case may be.") = none := by decide

def roundtrips (s : String) : Bool := Id.run do
  let some y := decode .toTerm (w s) | return false
  return decode .toWords y == some (w s)

#guard roundtrips "No officer may, in this case, proceed but shall wait."
#guard roundtrips "Parts\nContacts and timing\nX must not leave and is permitted to stay."
#guard roundtrips "B must wait and is required to, on request, depart."
#guard roundtrips "shall act and shall pay."
#guard roundtrips "Title\nshall not go until B may pay."
#guard !roundtrips "A shall act and MAY pay."
#guard !roundtrips "A shall act and may not."
#guard !roundtrips "A shall act and may pay"
#guard !roundtrips "A  shall act and may pay."
end IPFSLogic.Tests.SeparatorWeights

#print axioms IPFSLogic.Tests.SeparatorWeights.plain
#print axioms IPFSLogic.Tests.SeparatorWeights.reverseSteps
#print axioms IPFSLogic.Tests.SeparatorWeights.absentHeader
#print axioms IPFSLogic.Tests.SeparatorWeights.heading
#print axioms IPFSLogic.Tests.SeparatorWeights.negative
#print axioms IPFSLogic.Tests.SeparatorWeights.qualified
#print axioms IPFSLogic.Tests.SeparatorWeights.commaEnds
#print axioms IPFSLogic.Tests.SeparatorWeights.noHeadingReverse
#print axioms IPFSLogic.Tests.SeparatorWeights.direct
#print axioms IPFSLogic.Tests.SeparatorWeights.inverse
#print axioms IPFSLogic.Tests.SeparatorWeights.broken
#print axioms IPFSLogic.Tests.SeparatorWeights.otherGrammar
#print axioms IPFSLogic.Tests.SeparatorWeights.protectedForm
end VerifySeparatorWeights

section VerifyCoordination

set_option autoImplicit false
set_option maxRecDepth 10000
set_option maxHeartbeats 1000000
namespace IPFSLogic.Tests.Coordination
open USCode USCode.Surface USCode.Coordination

def exampleLeft : Modal.Packet :=
  ⟨[],[],.named,w "The clerk",.shall,false,false,w "file"⟩
def exampleRight : Modal.Packet := {exampleLeft with op := .may, payload := w "copy"}
def together : Pair := ⟨exampleLeft,.bare,.additive,false,exampleRight⟩
def repeated : Pair := {together with overt := true}
def choice : Pair := {together with link := .alternative}
def change : Pair :=
  ⟨exampleLeft,.comma,.contrast,true,{exampleRight with actor := w "the court",negative := true}⟩

theorem stated_render : render repeated = w "The clerk shall file and The clerk may copy." := by rfl
theorem shared_render : render together = w "The clerk shall file and may copy." := by rfl
theorem resume_render : render change = w "The clerk shall file, but the court may not copy." := by rfl

theorem shared_fragment : pieces (w "file and") = some (w "file",.bare,.additive,[]) := by rfl
theorem contrast_fragment :
    pieces (w "file, but the court") = some (w "file",.comma,.contrast,w "the court") := by rfl

theorem choice_fragment :
    pieces (w "inspect and file; or") =
    some (w "inspect and file",.semicolon,.alternative,[]) := by rfl

theorem distinct_text : render choice ≠ render together := by decide
theorem distinct_subject : render repeated ≠ render together := by decide

theorem both_cues : Modal.hypotheses together.left = [.obligation] ∧
    Modal.hypotheses together.right = [.permission] := ⟨rfl,rfl⟩

theorem qualified : Modal.hypotheses change.right =
    [.prohibition,.noPermission,.permitOmission] := rfl

def paired (s : String) : Bool :=
  match forward (w s) with
  | none => false
  | some p => inverse (encode p) == some (w s)

#guard forward (render together) == some together
#guard forward (render repeated) == some repeated
#guard forward (render change) == some change
#guard forward (render choice) == some choice
#guard paired "If active, each board shall issue permits, and must collect fees."
#guard paired "Unit\nThe unit shall issue permits; but may not prorate fees."
#guard paired "Any board may inspect or may audit."
#guard paired "The unit shall file, and each agency must send notices."
#guard !paired "No officer shall issue permits and must collect fees."
#guard !paired "The officer shall file unless the court may object."
#guard !paired "The officer shall file, but may amend and must copy."
#guard !paired "The committee may inspect what the agency shall issue."
#guard !paired "The officer shall file and may."
#guard !paired "The officer shall not inspect and must not not copy."
#guard (inverse (encode {together with right := {exampleRight with actor := w "The court"}})).isNone
#guard (inverse (encode {together with right := {exampleRight with preceding := w "Orphan\n"}})).isNone
#guard (inverse (encode {together with right := {exampleRight with condition := w "If active, "}})).isNone
#guard (inverse (encode together ++ w " extra" ++ [28])).isNone

end IPFSLogic.Tests.Coordination

#print axioms IPFSLogic.Tests.Coordination.stated_render
#print axioms IPFSLogic.Tests.Coordination.shared_render
#print axioms IPFSLogic.Tests.Coordination.resume_render
#print axioms IPFSLogic.Tests.Coordination.shared_fragment
#print axioms IPFSLogic.Tests.Coordination.contrast_fragment
#print axioms IPFSLogic.Tests.Coordination.choice_fragment
#print axioms IPFSLogic.Tests.Coordination.distinct_text
#print axioms IPFSLogic.Tests.Coordination.distinct_subject
#print axioms IPFSLogic.Tests.Coordination.both_cues
#print axioms IPFSLogic.Tests.Coordination.qualified
end VerifyCoordination

section VerifyCoordinationMeaning

/- A deliberately small synthetic interpretation. Both recorded actions
   use the same visible bit transition. No observed action is inferred. -/
set_option autoImplicit false
set_option maxRecDepth 10000
set_option maxHeartbeats 1700000
namespace IPFSLogic.Tests.CoordinationMeaning
open USCode USCode.Coordination USCode.CoordinationMeaning USCode.Surface
open USCode.RuleWitness
open USCode.Correspondence (Fact)

def fileAndCopy : Pair :=
  ⟨⟨[],[],.each true,w "unit",.must,false,false,w "file"⟩,.comma,.additive,false,
   ⟨[],[],.each true,w "unit",.may,false,false,w "copy"⟩⟩
def candidate : Interpretation :=
  ⟨fileAndCopy,.obligation,.permission,.head _,.head _⟩
def eitherOne : Interpretation :=
  ⟨{fileAndCopy with link := .alternative},.obligation,.permission,.head _,.head _⟩
def challenge : Pair :=
  {fileAndCopy with left := {fileAndCopy.left with negative := true}, right := {fileAndCopy.right with negative := true}}

theorem six_choices : (alternatives challenge).length = 6 := rfl
theorem six_documents : (documents challenge).length = 6 := (cardinality challenge).trans six_choices
theorem selected : alternatives fileAndCopy = [(.obligation,.permission)] := rfl
theorem exact_text : render fileAndCopy = w "Each unit must file, and may copy." := by rfl

theorem left_holds :
    TDFOL.holds (Status.model reading) TDFOL.empty candidate.first.formula observed 0 := by
  unfold Modal.Proposal.formula
  rw [Modal.toSorted]
  intro _ _ _ v allowed
  have eq : v = filed := allowed
  cases eq
  exact seenChange

theorem right_holds :
    TDFOL.holds (Status.model reading) TDFOL.empty candidate.second.formula observed 0 := by
  unfold Modal.Proposal.formula
  rw [Modal.toSorted]
  exact fun _ _ _ => ⟨filed,rfl,seenChange⟩

theorem joint_holds :
    TDFOL.holds (Status.model reading) TDFOL.empty candidate.formula observed 0 := by
  rw [jointly candidate reading (by decide)]
  exact ⟨left_holds,right_holds⟩

theorem either_holds :
    TDFOL.holds (Status.model reading) TDFOL.empty eitherOne.formula observed 0 := by
  rw [separately eitherOne reading rfl]
  exact Or.inl left_holds

theorem reproject :
    DCEC.project (DCEC.embed candidate.formula) = some candidate.formula :=
  DCEC.recover _

theorem sample : Review reading candidate observed 0 := by
  refine ⟨⟨render fileAndCopy,?_⟩,True,True,[.selected,.scoped,.nonexempt],?_,?_,fun _ _ => rfl⟩
  · exact (USCode.Partial.characterizes grammar _ _).mpr ⟨rfl,rfl,rfl⟩
  · intro atom h
    cases h with
    | head => exact joint_holds
    | tail _ m =>
      cases m with
      | head => exact trivial
      | tail _ m' =>
        cases m' with
        | head => exact trivial
        | tail _ bad => cases bad
  · exact .apply (r := (⟨.usable,[.selected,.scoped,.nonexempt]⟩ : Datalog.Rule Fact))
      (.head _) (fun _ f => .fact f)

theorem same_transition :
    ∃ u, reading.ideal observed 0 u ∧ file (u 0) (u 1) ∧ file (u 0) (u 1) ∧ u 1 ≠ u 0 :=
  common_transition sample (membership candidate.first rfl) (membership candidate.second rfl)
    (mapping candidate.first) (mapping candidate.second) (by decide) rfl rfl file file id
    (fun _ => Iff.rfl) (fun _ => Iff.rfl)

theorem stuttering_observation : ¬ TLA.occurs change observed 0 :=
  fun action => action.2 rfl

end IPFSLogic.Tests.CoordinationMeaning

#print axioms IPFSLogic.Tests.CoordinationMeaning.six_choices
#print axioms IPFSLogic.Tests.CoordinationMeaning.six_documents
#print axioms IPFSLogic.Tests.CoordinationMeaning.selected
#print axioms IPFSLogic.Tests.CoordinationMeaning.exact_text
#print axioms IPFSLogic.Tests.CoordinationMeaning.left_holds
#print axioms IPFSLogic.Tests.CoordinationMeaning.right_holds
#print axioms IPFSLogic.Tests.CoordinationMeaning.joint_holds
#print axioms IPFSLogic.Tests.CoordinationMeaning.either_holds
#print axioms IPFSLogic.Tests.CoordinationMeaning.reproject
#print axioms IPFSLogic.Tests.CoordinationMeaning.sample
#print axioms IPFSLogic.Tests.CoordinationMeaning.same_transition
#print axioms IPFSLogic.Tests.CoordinationMeaning.stuttering_observation
end VerifyCoordinationMeaning

section VerifyReference

/- Synthetic members and editions. Membership is by full literal key. -/
set_option autoImplicit false
namespace IPFSLogic.Tests.Reference
open USCode.Reference

def fromFile : Place := ⟨1,25⟩
def firstTarget : Place := ⟨1,63⟩
def second : Place := ⟨2,63⟩
def fragment : Place := ⟨1,41⟩
def mention : Query := ⟨"A",fromFile,some "/us/usc/t1/s7",none⟩
def citation : Query := ⟨"A",fromFile,none,some "foot"⟩

def idx : Index := fun k =>
  if k.edition = "A" then
    match k.scope with
    | .identifier =>
      if k.value = "/us/usc/t1/s7" then [second]
      else if k.value = "/us/usc/t1/s7/a" then [firstTarget,second] else []
    | .document m =>
      if k.value = "foot" then
        if m = 1 then [fragment] else if m = 2 then [second] else []
      else []
  else []

theorem literal_match : resolve idx mention = .single second := rfl
theorem two : resolve idx {mention with href := some "/us/usc/t1/s7/a"} =
    .multiple firstTarget second [] := rfl
theorem no_ancestor :
    resolve idx {mention with href := some "/us/usc/t1/s7/b"} = .absent := rfl
theorem no_space_trim :
    resolve idx {mention with href := some "/us/usc/t1/s7 "} = .absent := rfl
theorem no_case_fold :
    resolve idx {mention with href := some "/us/usc/t1/S7"} = .absent := rfl
theorem no_fuzzy :
    resolve idx {mention with href := some "/us/usc/t1/s07"} = .absent := rfl
theorem no_other_edition : resolve idx {mention with edition := "B"} = .absent := rfl
theorem local_one : resolve idx citation = .single fragment := rfl
theorem local_two : resolve idx {citation with origin := second} = .single second := rfl
theorem no_member_fallback : resolve idx {citation with origin := ⟨3,25⟩} = .absent := rfl
theorem no_namespace_fallback : resolve idx {mention with href := some "foot"} = .absent := rfl
theorem dual : resolve idx {mention with idref := some "foot"} = .unsupported := rfl
theorem neither : resolve idx {mention with href := none} = .unsupported := rfl
theorem blank : resolve idx {mention with href := some ""} = .unsupported := rfl
theorem keep_repeat : (gather [second,second]).scalar = none := rfl
theorem preserve_order :
    (gather [fragment,second,fromFile]).destinations = [fragment,second,fromFile] :=
  gather_lossless _
theorem exactly_one :
    FrameLogic.denotes (frame idx mention) (.scalar fromFile "destination" second) :=
  (scalar_scope idx mention second).mpr rfl
theorem none_of_two :
    ¬FrameLogic.denotes (frame idx {mention with href := some "/us/usc/t1/s7/a"})
      (.scalar fromFile "destination" second) := by
  intro evidence
  have h := (scalar_scope _ _ _).mp evidence
  change [firstTarget,second] = [second] at h
  have rest := (List.cons.inj h).2
  cases rest

end IPFSLogic.Tests.Reference

#print axioms IPFSLogic.Tests.Reference.literal_match
#print axioms IPFSLogic.Tests.Reference.two
#print axioms IPFSLogic.Tests.Reference.no_ancestor
#print axioms IPFSLogic.Tests.Reference.no_space_trim
#print axioms IPFSLogic.Tests.Reference.no_case_fold
#print axioms IPFSLogic.Tests.Reference.no_fuzzy
#print axioms IPFSLogic.Tests.Reference.no_other_edition
#print axioms IPFSLogic.Tests.Reference.local_one
#print axioms IPFSLogic.Tests.Reference.local_two
#print axioms IPFSLogic.Tests.Reference.no_member_fallback
#print axioms IPFSLogic.Tests.Reference.no_namespace_fallback
#print axioms IPFSLogic.Tests.Reference.dual
#print axioms IPFSLogic.Tests.Reference.neither
#print axioms IPFSLogic.Tests.Reference.blank
#print axioms IPFSLogic.Tests.Reference.keep_repeat
#print axioms IPFSLogic.Tests.Reference.preserve_order
#print axioms IPFSLogic.Tests.Reference.exactly_one
#print axioms IPFSLogic.Tests.Reference.none_of_two

namespace IPFSLogic.Tests.PrintedLabel
open USCode USCode.Surface USCode.ReferenceLabel

def trial (txt : String) (title : Option Text) (dest : Option Text) : Bool :=
  match parse (w txt) with
  | none => false
  | some z => address title z == dest && inverse (encode z) == some (w txt)

#guard trial "42 U.S.C. 290aa–0b" none (some (w "/us/usc/t42/s290aa–0b"))
#guard trial "section 290aa–0(e) of this title" (some (w "42")) (some (w "/us/usc/t42/s290aa–0/e"))
#guard trial "section 133 of this title" none none
#guard trial "Section 52(d)(3)(A) of Title 4" (some (w "8")) (some (w "/us/usc/t4/s52/d/3/A"))
#guard (parse (w "05 U.S.C. 55")).isNone
#guard (parse (w "5 U.S.C. 0")).isNone
#guard (parse (w "5 U.S.C. 1–00")).isNone
#guard (parse (w "5 U.S.C. 1-0")).isNone
#guard (parse (w "section 1 of title 4 of this title")).isNone
#guard (parse (w "section 1")).isNone
#guard (inverse (w "Ref1\t52\tsection\tTitle\t4\t3\t")).isNone

def mention : ReferenceTape.Mark :=
  ⟨7,⟨"A",⟨1,25⟩,some "/us/usc/t4/s52/d/3/A",none⟩,"section 52(d)(3)(A) of this title".toList⟩
def term := w "Ref1\t52\tsection\tcurrent\td\t3\tA"
def title := some (w "4")
def item : Topic.Row := ⟨"A","/us/usc/t4/s52/d/3/A",⟨4,9⟩⟩
def claims (rows : List Topic.Row) (m := mention) (s := term) :=
  inspect (Topic.directory rows) title m s

#guard claims [item] == .single item.place
#guard claims [item,item] == .multiple item.place item.place []
#guard claims [{item with edition := "B"}] == .absent
#guard claims [{item with locator := "/us/usc/t4/s52/d/A/3"}] == .absent
#guard claims [item] {mention with ref := {mention.ref with idref := some "dual"}} == .unsupported
#guard claims [item] {mention with ref := {mention.ref with edition := ""}} == .unsupported
#guard claims [item] {mention with label := "4 U.S.C. 52(d)(3)(A)".toList} == .unsupported
#guard claims [item] mention (w "Ref1\t52\tsection\tcurrent\td\tA\t3") == .unsupported
#guard inspect (Topic.directory [item]) none mention term == .unsupported
#guard inspect (Topic.directory [item]) (some (w "7")) mention term == .unsupported


-- A repeated label after a two-byte initial character. Character
-- offsets are 7 and 45. Byte offsets are 8 and 46.
def repeated := "é See: section 52(d)(3)(A) of this title and section 52(d)(3)(A) of this title."
def early : Span := ⟨8,41,term⟩
def late : Span := ⟨46,79,term⟩
def verifyAt (x : Span) (m := mention) :=
  checkSpan (Topic.directory [item]) title repeated.toList m x

#guard locate repeated == [early,late]
#guard locate "" == []
#guard verifyAt early == .single item.place
#guard verifyAt late == .unsupported
#guard verifyAt late {mention with offset := 45} == .single item.place
#guard verifyAt early {mention with offset := 45} == .unsupported
#guard verifyAt {early with start := 7} == .unsupported
#guard verifyAt {early with stop := 40} == .unsupported
#guard verifyAt {early with term := w "Ref1\t52\tsection\tcurrent\td\tA\t3"} == .unsupported
#guard verifyAt early {mention with ref := {mention.ref with edition := "B"}} == .absent
#guard ((locate "See (4 U.S.C. 2(d)), then Section 3 of Title 18.").map
    (fun x => inverse x.term)) == [some (w "4 U.S.C. 2(d)"), some (w "Section 3 of Title 18")]
#guard (locate "“Section 81 of this title”").length == 1
#guard (locate "42 U.S.C. 290aa–0b").length == 1
#guard (locate "subsection 43 of title 4").isEmpty
#guard (locate "section 5 of title 20x").isEmpty
#guard (locate "section 8 of this titleholder").isEmpty
#guard (locate "42 U.S.C. 4(1)(2").isEmpty
#guard (locate "42 U.S.C. 4-12").isEmpty
#guard (locate "123 U.S.C. 8(a)").isEmpty
#guard (locate "42 U.S.C. 4.3").isEmpty
#guard (locate "42 U.S.C. 1(a)(b)(c)(d)(e)(f)(g)(h)(i)").isEmpty

theorem words {db : USCode.Reference.Index} {o : Option Text} {m : ReferenceTape.Mark}
    {s : Text} {d : USCode.Reference.Place} (h : inspect db o m s = .single d) :
    inverse s = some (w (String.ofList m.label)) :=
  (spelled_out (consulted h).1).1

end IPFSLogic.Tests.PrintedLabel

#print axioms IPFSLogic.Tests.PrintedLabel.words
end VerifyReference

section VerifyReferencePaths

/- A synthetic three-node chain with a self-reference at the terminal.
   The converse hazard for split assignment is deliberately tested. -/
set_option autoImplicit false
namespace IPFSLogic.Tests.ReferencePaths
open USCode.ReferencePaths

def a : Link := ⟨9,0,1⟩
def b : Link := ⟨26,1,2⟩
def c : Link := ⟨35,2,2⟩
def es := [a,b,c]

theorem edgeA : step es 0 1 := ⟨a,.head _,rfl,rfl⟩
theorem edgeB : step es 1 2 := ⟨b,.tail _ (.head _),rfl,rfl⟩

theorem direct : impact es [2] 1 := because edgeB (seeded (.head _))
theorem indirect : impact es [2] 0 := because edgeA direct
theorem affected : Datalog.Derives [2] (rules es) 0 := datalog_complete indirect
theorem self_loop_insufficient : ¬Datalog.Derives [] (rules es) 2 :=
  fun h => no_seed (datalog_sound h)

theorem no_reverse : ¬Datalog.Derives [0] (rules es) 2 := by
  intro h
  have start : Datalog.All (fun x => x = 0) [0] := by
    intro x p
    cases p with
    | head => rfl
    | tail _ e => cases e
  have stable : Datalog.Closed (rules es) (fun x => x = 0) := by
    intro r p truth
    change r ∈ [rule a,rule b,rule c] at p
    cases p with
    | head => rfl
    | tail _ q =>
      cases q with
      | head => have fail : 2 = 0 := truth 2 (.head _); cases fail
      | tail _ r =>
        cases r with
        | head => have fail : 2 = 0 := truth 2 (.head _); cases fail
        | tail _ empty => cases empty
  have fail : 2 = 0 := Datalog.least start stable h
  cases fail

theorem one_component : connected es 2 0 :=
  backwards (concat (across (.inl edgeA)) (across (.inl edgeB)))

theorem cannot_separate : ¬Isolated es (fun i => i=0) 2 :=
  fun split => split _ rfl one_component

theorem valid_forward : descent a 0 ⟨1,1⟩ 1 ⟨1,0⟩ = true := rfl
theorem valid_reverse : descent b 2 ⟨0,2⟩ 1 ⟨0,1⟩ = true := rfl
theorem guard_endpoints : descent c 2 ⟨0,2⟩ 1 ⟨0,1⟩ = false := rfl
theorem guard_root : descent b 2 ⟨0,2⟩ 1 ⟨1,1⟩ = false := rfl
theorem reject_cycle : descent c 2 ⟨0,1⟩ 2 ⟨0,1⟩ = false := rfl
theorem reject_crossing : horizontal ⟨0,1⟩ ⟨1,0⟩ = false := rfl

end IPFSLogic.Tests.ReferencePaths

#print axioms IPFSLogic.Tests.ReferencePaths.edgeA
#print axioms IPFSLogic.Tests.ReferencePaths.edgeB
#print axioms IPFSLogic.Tests.ReferencePaths.direct
#print axioms IPFSLogic.Tests.ReferencePaths.indirect
#print axioms IPFSLogic.Tests.ReferencePaths.affected
#print axioms IPFSLogic.Tests.ReferencePaths.self_loop_insufficient
#print axioms IPFSLogic.Tests.ReferencePaths.no_reverse
#print axioms IPFSLogic.Tests.ReferencePaths.one_component
#print axioms IPFSLogic.Tests.ReferencePaths.cannot_separate
#print axioms IPFSLogic.Tests.ReferencePaths.valid_forward
#print axioms IPFSLogic.Tests.ReferencePaths.valid_reverse
#print axioms IPFSLogic.Tests.ReferencePaths.guard_endpoints
#print axioms IPFSLogic.Tests.ReferencePaths.guard_root
#print axioms IPFSLogic.Tests.ReferencePaths.reject_cycle
#print axioms IPFSLogic.Tests.ReferencePaths.reject_crossing
end VerifyReferencePaths

section VerifyProvision

set_option autoImplicit false
namespace IPFSLogic.Tests.Provision
open IPFSLogic.Provision TDFOL Conditions

/- A world-sensitive action, separated positions and case subjects.
   These valuations are synthetic, without an assigned jurisdiction. -/
def evaluateName (s : Symbol Nat) (actor matter : Bool) : Claim Bool :=
  match s with
  | .effective code => fun _ t => code = 6 ∧ 3 ≤ t
  | .bearer _ => fun _ _ => actor = matter
  | .condition _ => fun w _ => w = true
  | .standing op _ => fun _ _ => op = .power
  | .objective _ => fun _ _ => True
  | .interpretation _ => fun _ _ => False

def reading : DCEC.Scenario (language Nat) Bool where
  base := {
    domain := fun _ => Bool
    interpret := fun f => nomatch f
    extension := fun {args} pred =>
      match args,pred with
      | _,.context s => fun v => evaluateName s (v .agent .here) (v .object (.there .here))
    ideal := fun _ _ v => v = false }
  minds := {
    alternatives := fun _ _ w _ v => v = w
    ideal := fun a _ _ v => v = a
    position := fun op _ _ _ _ => op = .power }
  history := DCEC.probe.history
  clock := DCEC.probe.clock
  general := DCEC.probe.general

def rule (k : Force) : Rule := ⟨"body",.unconditional,k,positive "decision"⟩
def establishes (k : Force) (source : Nat := 6) : Prop :=
  holds reading.base empty (statement source (rule k)) false 0

theorem power : establishes (.position .power) 6 := fun _ _ _ _ _ => rfl
theorem purpose : establishes .purpose 6 := fun _ _ _ _ _ => True.intro

theorem noRealization : ¬ establishes .constitutive 6 := by
  intro law
  have h : false = true := law 3 (Nat.zero_le _) true true ⟨⟨rfl,Nat.le_refl _⟩,rfl,rfl⟩
  cases h

theorem noPermission : ¬ establishes (.norm .permission) 6 := by
  intro law
  have h : ∃ v : Bool, v = false ∧ v = true :=
    law 3 (Nat.zero_le _) true true ⟨⟨rfl,Nat.le_refl _⟩,rfl,rfl⟩
  obtain ⟨_,rfl,e⟩ := h
  cases e

theorem silent_elsewhere : establishes .constitutive 7 := by
  intro _ _ _ _ h
  have impossible : (7 : Nat) = 6 := h.1.1
  exact False.elim ((by decide : (7 : Nat) ≠ 6) impossible)

theorem distinct_ideals :
    ¬ Linked reading (atCase reading.base true true) (.norm .obligation) (positive "decision") := by
  intro link
  have e : true = false := (link false 0 true).mp rfl
  cases e

theorem competence :
    DCEC.denotes reading empty (relativeRule 6 (rule (.position .power))) false 0 :=
  (translation reading 6 (rule (.position .power)) (fun _ _ _ _ => Iff.rfl) false 0).mpr power

theorem different_case :
    ¬holds reading.base (atCase reading.base true false) (atom (.bearer "body")) false 3 := by
  intro h
  have e : true = false := h
  cases e

end IPFSLogic.Tests.Provision

namespace IPFSLogic.Tests.Provision
open IPFSLogic.Provision TDFOL Conditions Fragments

def denied := rule (.norm .forbidden)
def dutyToOmit := { rule (.norm .obligation) with content := .opposite denied.content }

theorem same_denotation :
    DCEC.Agree (DCEC.denotes reading empty (relativeRule 6 denied))
      (DCEC.denotes reading empty (relativeRule 6 dutyToOmit)) :=
  fun _ _ => Iff.rfl

theorem retain_force :
    agentFormula 6 denied 0 0 ≠ agentFormula 6 dutyToOmit 0 0 := by
  intro h
  have clash := congrArg Rule.force (no_collision h).2
  change Force.norm .forbidden = Force.norm .obligation at clash
  cases clash

#guard recoverRule (agentFormula 6 denied 0 0) == some (6,denied)
#guard recoverRule (agentFormula 7 dutyToOmit 0 0) == some (7,dutyToOmit)
#guard recoverRule (agentFormula 7 dutyToOmit 0 0) != some (6,dutyToOmit)
#guard !accepts .fol (DCEC.embed (atInstant 6 denied))
#guard accepts .dfol (DCEC.embed (atInstant 6 denied))
#guard accepts .fol (DCEC.embed (atInstant 6 (rule .constitutive)))
#guard accepts .tfol (DCEC.embed (statement 6 (rule .constitutive)))
#guard !accepts .tfol (DCEC.embed (statement 6 denied))
#guard accepts .tdfol (DCEC.embed (statement 6 denied))
#guard !accepts .dfol (DCEC.embed (statement 6 denied))
#guard (RelationalFO.fromDCEC (relativeRule 6 (rule (.lacks .power)))).isNone
#guard (RelationalFO.fromDCEC (agentRule 6 (rule (.lacks .power)))).isSome

/- Keep everything but the indicated binding intact. -/
def alter (edge : Scope Nat 1) (later : RelationalFO.Atom (language Nat) [] 1 2) :
    RelationalFO.Formula (language Nat) [] 1 1 :=
  .allTime (.imp (.atom later) (.all .object (.all .agent
    (.imp (RelationalFO.translate (premise 6 denied) 0 1)
      (.allWorld (.neg (.and edge (RelationalFO.translate (compile denied.content) 1 1))))))))

def personal : Scope Nat 1 := .atom (.idealFor who (.next .top) .top .top)
def sinceNow : RelationalFO.Atom (language Nat) [] 1 2 := .le (.next .top) .top

theorem anchors : alter personal sinceNow = agentFormula 6 denied 0 0 := rfl

#guard (recoverRule (alter personal (.le .top (.next .top)))).isNone
#guard (recoverRule (alter personal (.lt (.next .top) .top))).isNone
#guard (recoverRule (alter (.atom (.idealFor who .top .top (.next .top))) sinceNow)).isNone
#guard (recoverRule (alter (.atom (.idealFor who (.next .top) (.next .top) .top)) sinceNow)).isNone
#guard (recoverRule (alter (.atom (.ideal (.next .top) .top .top)) sinceNow)).isNone
#guard (readGate (R := Nat) (h := 0) (.atom (.equal whichCase whichCase))).isNone

open IPFSLogic.DCEC (probe probeLanguage probeValues principal deputy report event instant TestScope)

def knows := DCEC.Expression.cognitive .knowledge principal report
def believes := DCEC.Expression.cognitive .belief principal report
def assigned := DCEC.Expression.norm .obligation principal report
def givenTime := DCEC.Expression.atTime instant report
def firstEvent : RelationalFO.Open probeLanguage TestScope :=
  fun _ _ => .atom (.happens event .top .top)

#guard accepts .cec believes
#guard !accepts .tdfol believes
#guard !accepts .cec assigned
#guard accepts .dcec assigned
#guard !(RelationalFO.fromDCEC (DCEC.Expression.atTime instant
  (.binary .both report (.position .power (some principal) knows)))).isSome

theorem attitude :
    RelationalFO.evaluates (RelationalFO.reduct probe) probeValues
      (RelationalFO.perspective .belief principal firstEvent) false 1 ∧
    ¬ RelationalFO.evaluates (RelationalFO.reduct probe) probeValues
      (RelationalFO.perspective .knowledge principal firstEvent) false 1 :=
  ⟨(RelationalFO.at_pair (RelationalFO.event_exact probe probeValues believes rfl) false 1).mpr
      DCEC.attitude_change.1,
   fun h => DCEC.attitude_change.2.1
      ((RelationalFO.at_pair (RelationalFO.event_exact probe probeValues knows rfl) false 1).mp h)⟩

theorem change_bearer :
    RelationalFO.evaluates (RelationalFO.reduct probe) probeValues
      (RelationalFO.relative .obligation principal firstEvent) false 1 ∧
    ¬ RelationalFO.evaluates (RelationalFO.reduct probe) probeValues
      (RelationalFO.relative .obligation deputy firstEvent) false 1 :=
  ⟨(RelationalFO.at_pair (RelationalFO.event_exact probe probeValues assigned rfl) false 1).mpr
      DCEC.agent_change.1,
   fun h => DCEC.agent_change.2.1 ((RelationalFO.at_pair (RelationalFO.event_exact probe probeValues
     (.norm .obligation deputy report) rfl) false 1).mp h)⟩

theorem at_instant :
    RelationalFO.evaluates (RelationalFO.reduct probe) probeValues
      (RelationalFO.atClock instant firstEvent) true 0 ∧
    ¬ RelationalFO.evaluates (RelationalFO.reduct probe) probeValues firstEvent true 0 :=
  ⟨(RelationalFO.at_pair (RelationalFO.event_exact probe probeValues givenTime rfl) true 0).mpr
      DCEC.moment_change.1,
   fun h => DCEC.moment_change.2.1
      ((RelationalFO.at_pair (RelationalFO.event_exact probe probeValues report rfl) true 0).mp h)⟩

end IPFSLogic.Tests.Provision

#print axioms IPFSLogic.Tests.Provision.evaluateName
#print axioms IPFSLogic.Tests.Provision.reading
#print axioms IPFSLogic.Tests.Provision.rule
#print axioms IPFSLogic.Tests.Provision.establishes
#print axioms IPFSLogic.Tests.Provision.power
#print axioms IPFSLogic.Tests.Provision.purpose
#print axioms IPFSLogic.Tests.Provision.noRealization
#print axioms IPFSLogic.Tests.Provision.noPermission
#print axioms IPFSLogic.Tests.Provision.silent_elsewhere
#print axioms IPFSLogic.Tests.Provision.distinct_ideals
#print axioms IPFSLogic.Tests.Provision.competence
#print axioms IPFSLogic.Tests.Provision.different_case
#print axioms IPFSLogic.Tests.Provision.denied
#print axioms IPFSLogic.Tests.Provision.dutyToOmit
#print axioms IPFSLogic.Tests.Provision.same_denotation
#print axioms IPFSLogic.Tests.Provision.retain_force
#print axioms IPFSLogic.Tests.Provision.alter
#print axioms IPFSLogic.Tests.Provision.personal
#print axioms IPFSLogic.Tests.Provision.sinceNow
#print axioms IPFSLogic.Tests.Provision.anchors
#print axioms IPFSLogic.Tests.Provision.knows
#print axioms IPFSLogic.Tests.Provision.believes
#print axioms IPFSLogic.Tests.Provision.assigned
#print axioms IPFSLogic.Tests.Provision.givenTime
#print axioms IPFSLogic.Tests.Provision.firstEvent
#print axioms IPFSLogic.Tests.Provision.attitude
#print axioms IPFSLogic.Tests.Provision.change_bearer
#print axioms IPFSLogic.Tests.Provision.at_instant
end VerifyProvision

section VerifyConditions

set_option autoImplicit false
namespace IPFSLogic.Tests.Conditions
open IPFSLogic.Conditions

def record (voters votersPresent age : Option Nat) : Record :=
  ⟨fun _ => .unknown,fun k =>
    if k == "votes" then voters else if k == "present" then votersPresent
    else if k == "age" then age else none⟩

def fractionMet := share "votes" "present" .atLeast 2 3
def mature := quantity "age" .atLeast 25
def eligible := mature.except (positive "disqualified")

theorem equal : evaluate (inspect (record (some 4) (some 6) none)) fractionMet = .yes := rfl
theorem below : evaluate (inspect (record (some 3) (some 5) none)) fractionMet = .no := rfl
theorem enough : evaluate (inspect (record (some 4) (some 5) none)) fractionMet = .yes := rfl
theorem missing : evaluate (inspect (record (some 4) none none)) fractionMet = .unknown := rfl
theorem impossible : evaluate (inspect (record (some 7) (some 6) none)) fractionMet = .unknown := rfl
theorem invalidRate : fraction .below 0 1 1 0 = .unknown := rfl
theorem ageAlone : evaluate (inspect (record none none (some 25))) eligible = .unknown := rfl
theorem knownShortfall : evaluate (inspect (record none none (some 24))) eligible = .no := rfl
theorem openEither : evaluate (inspect (record (some 4) (some 6) (some 25))) (.either eligible fractionMet) = .yes := rfl
theorem strictMajority : fraction .above 3 6 1 2 = .no := rfl

end IPFSLogic.Tests.Conditions

#print axioms IPFSLogic.Tests.Conditions.equal
#print axioms IPFSLogic.Tests.Conditions.below
#print axioms IPFSLogic.Tests.Conditions.enough
#print axioms IPFSLogic.Tests.Conditions.missing
#print axioms IPFSLogic.Tests.Conditions.impossible
#print axioms IPFSLogic.Tests.Conditions.invalidRate
#print axioms IPFSLogic.Tests.Conditions.ageAlone
#print axioms IPFSLogic.Tests.Conditions.knownShortfall
#print axioms IPFSLogic.Tests.Conditions.openEither
#print axioms IPFSLogic.Tests.Conditions.strictMajority
end VerifyConditions

section VerifyClauses

set_option autoImplicit false
namespace IPFSLogic.Tests.Clauses
open IPFSLogic.Constitution.Clauses IPFSLogic.Constitution.Outline IPFSLogic.Conditions

def specimen : IPFSLogic.Provision.Rule :=
  ⟨"council", .unconditional, .position .power, positive "convene"⟩
def unitAt (n : Nat) : Slice := ⟨n,[.scope],specimen,[]⟩
def entry (n : Nat) : Paragraph :=
  ⟨⟨.article 1,some 1,1⟩, "digest",unitAt n,[unitAt 4]⟩
def exampleSource : Source := ⟨(entry 3).ref,"digest",[65,195,169,66]⟩

theorem splitAtBoundary : attach (entry 3) exampleSource =
    some [⟨0,unitAt 3,[65,195,169]⟩,⟨3,unitAt 4,[66]⟩] := by decide
theorem splitInside : attach (entry 2) exampleSource = none := by decide
theorem emptyFirst : attach (entry 0) exampleSource = none := by decide
theorem repeatedStop : attach (entry 4) exampleSource = none := by decide
theorem beyond : attach (entry 5) exampleSource = none := by decide
theorem suffix : attach (entry 3) {exampleSource with content := [65,195,169,66,67]} = none := by decide
theorem stale : attach (entry 3) {exampleSource with digest := "earlier"} = none := by decide
theorem another : attach (entry 3) {exampleSource with ref := ⟨.amendment 1,none,1⟩} = none := by decide
theorem reviewRequired :
    attach {(entry 3) with first := {(unitAt 3) with concerns := []}} exampleSource = none := by decide

end IPFSLogic.Tests.Clauses

#print axioms IPFSLogic.Tests.Clauses.splitAtBoundary
#print axioms IPFSLogic.Tests.Clauses.splitInside
#print axioms IPFSLogic.Tests.Clauses.emptyFirst
#print axioms IPFSLogic.Tests.Clauses.repeatedStop
#print axioms IPFSLogic.Tests.Clauses.beyond
#print axioms IPFSLogic.Tests.Clauses.suffix
#print axioms IPFSLogic.Tests.Clauses.stale
#print axioms IPFSLogic.Tests.Clauses.another
#print axioms IPFSLogic.Tests.Clauses.reviewRequired
end VerifyClauses

section VerifyMatched

set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 3500
namespace IPFSLogic.Tests.Matched
open Constitution.Archives Constitution.Matched Constitution.Clauses Constitution.Register

def tableAt (x : Effect) : Option Joined :=
  (recover x).bind fun item =>
    (USCode.Surface.single (entries.filter (fun p => p.ref == item.1))).bind fun p =>
      let s : Source := ⟨item.1,p.digest,item.2⟩
      (attach p s).map (fun intervals => ⟨p,s,intervals⟩)

def check (x : Effect) := (tableAt x).bind identify
theorem concurrent_read : check concurrent = some concurrent := by decide
theorem correct_target : check provisions = some provisions := by decide
theorem repeal_read : check repeal = some repeal := by decide
theorem wrong_target : check (direct 14) = none := by decide
theorem wrong_holder : check (direct 18) = none := by decide
theorem reversed : check (.repeal 18 21) = none := by decide
theorem reversed_scope : check (.repeal 21 13) = none := by decide
theorem differentSection : expansion (direct 13) ≠ expansion (direct 19) := by decide
theorem holder_count : (expansion concurrent).length = 3 := rfl

end IPFSLogic.Tests.Matched

#print axioms IPFSLogic.Tests.Matched.concurrent_read
#print axioms IPFSLogic.Tests.Matched.correct_target
#print axioms IPFSLogic.Tests.Matched.repeal_read
#print axioms IPFSLogic.Tests.Matched.wrong_target
#print axioms IPFSLogic.Tests.Matched.wrong_holder
#print axioms IPFSLogic.Tests.Matched.reversed
#print axioms IPFSLogic.Tests.Matched.reversed_scope
#print axioms IPFSLogic.Tests.Matched.differentSection
#print axioms IPFSLogic.Tests.Matched.holder_count
end VerifyMatched

section VerifyProvisionTape

set_option autoImplicit false
namespace IPFSLogic.Tests.ProvisionTape
open IPFSLogic.ProvisionTape IPFSLogic.Conditions

def adults := quantity "ageYears" .atLeast 18
def gate := (Gate.both adults (positive "citizen")).except (positive "exception")

theorem order : emit gate [] =
    [.item (.quantity "ageYears" .atLeast 18),.item (.fact "citizen"),.conjoin,
     .item (.fact "exception"),.deny,.conjoin] := rfl
theorem empty : one [] = none := rfl
theorem short : one [.top,.choose] = none := rfl
theorem missingOperand : one [.deny] = none := rfl
theorem extra : one [.top,.top] = none := rfl
theorem denial : one [.top,.deny,.deny] = some (.opposite (.opposite .unconditional)) := rfl
theorem preserved : one (emit gate []) = some gate := exact_one _
theorem distinct : emit gate [] ≠ emit adults [] := by decide

end IPFSLogic.Tests.ProvisionTape

#print axioms IPFSLogic.Tests.ProvisionTape.order
#print axioms IPFSLogic.Tests.ProvisionTape.empty
#print axioms IPFSLogic.Tests.ProvisionTape.short
#print axioms IPFSLogic.Tests.ProvisionTape.missingOperand
#print axioms IPFSLogic.Tests.ProvisionTape.extra
#print axioms IPFSLogic.Tests.ProvisionTape.denial
#print axioms IPFSLogic.Tests.ProvisionTape.preserved
#print axioms IPFSLogic.Tests.ProvisionTape.distinct
end VerifyProvisionTape

section VerifySeparator

set_option autoImplicit false
set_option maxRecDepth 8192
set_option maxHeartbeats 2400000
namespace IPFSLogic.Tests.Separator
open USCode.Surface USCode.Separator USCode.Choice USCode.Feedback

def prose := w "A may act and must pay."
def code := w "MC1\t\tA\tmay\tact and\tmust\tpay"
def packet : USCode.ModalChain.Packet :=
  ⟨[],w "A",⟨⟨.may,false⟩,w "act and"⟩,⟨⟨.must,false⟩,w "pay"⟩,[]⟩
def ref : Reference := ⟨9,w "fixture",[],prose,code,w "fixture evidence"⟩
def reads : Move := [2,1,1,0,1,1]
def writes : Move := [4,1,1,1,1]

theorem siteChoices : labels packet .toTerm = reads ∧ labels packet .toWords = writes :=
  ⟨rfl,rfl⟩
theorem editForward : draft .toTerm prose reads = some code := by decide
theorem editBack : draft .toWords code writes = some prose := by decide
theorem exactForward : run .toTerm prose reads = some code := by decide
theorem exactBack : run .toWords code writes = some prose := by decide
theorem lostBoundary : draft .toTerm prose reads.dropLast = none := by decide
theorem extraBoundary : draft .toWords code (writes ++ [1]) = none := by decide
theorem sameSpellingWrongColumns : run .toTerm prose [2,1,1,1,0,1] = none := by decide
theorem notationIsRequired : draft .toWords (code.drop 4) writes = none := by decide
theorem rawButNoReparse : draft .toWords code [4,1,1,4,1] ≠ none ∧
    run .toWords code [4,1,1,4,1] = none := by decide

def scripted : Policy := fun d _ => match d with
  | .toTerm => reads
  | .toWords => writes

theorem cycles : USCode.DefinitionRollout.pairedLoss prose code (observe scripted prose code) = 0 :=
  (both scripted prose code).mpr ⟨exactForward,exactBack⟩

theorem lossOnSwap :
    USCode.DefinitionRollout.pairedLoss prose (code ++ [32]) (observe scripted prose (code ++ [32])) ≠ 0 := by
  intro h
  have eq := ((both _ _ _).mp h).1
  exact (by decide : some code ≠ some (code ++ [32])) (exactForward.symm.trans eq)

#guard (teach ref).isSome
#guard (teach {ref with evidence := []}).isNone
#guard (teach {ref with wire := code ++ [32]}).isNone
#guard (teach {ref with sentence := w "A may act and may pay."}).isNone

def runs (s : String) : Bool := Id.run do
  let x := w s
  let some c := USCode.ModalChain.forward x | return false
  let y := USCode.ModalChain.encode c
  let some e := teach {ref with sentence := x, wire := y} | return false
  for d in [Direction.toTerm,Direction.toWords] do
    let m := labels e.packet d
    if realized e d m .direct != 1024 then return false
    if realized e d m .repeatedProof >= 1024 then return false
    if realized e d m .repeatedClause >= 1024 then return false
    if realized e d m .missingProof != 0 then return false
    if realized e d m .omitted != 0 then return false
    if realized e d m .otherPosition != 0 then return false
    if realized e d (m ++ [0]) .direct != 0 then return false
  return true

#guard runs "A may act and must pay."
#guard runs "The board shall act or may not act."
#guard runs "The board may, if eligible, act but must not object."
#guard runs "Notice\nThe board may act and shall pay."
#guard runs "Public notice\nTwo boards\nThe first may act and the other must wait."
#guard runs "A may act or must pay but shall report."
#guard runs "Café rules\nA bank is required to act and is permitted to waive."
#guard runs "shall act and shall pay."
#guard runs "Item\nshall act and shall pay."
#guard !runs "A bank shall file."
#guard !runs "A bank shall act as the case may be."
#guard !runs "A shall enter and may not."

end IPFSLogic.Tests.Separator

#print axioms IPFSLogic.Tests.Separator.siteChoices
#print axioms IPFSLogic.Tests.Separator.editForward
#print axioms IPFSLogic.Tests.Separator.editBack
#print axioms IPFSLogic.Tests.Separator.exactForward
#print axioms IPFSLogic.Tests.Separator.exactBack
#print axioms IPFSLogic.Tests.Separator.lostBoundary
#print axioms IPFSLogic.Tests.Separator.extraBoundary
#print axioms IPFSLogic.Tests.Separator.sameSpellingWrongColumns
#print axioms IPFSLogic.Tests.Separator.notationIsRequired
#print axioms IPFSLogic.Tests.Separator.rawButNoReparse
#print axioms IPFSLogic.Tests.Separator.cycles
#print axioms IPFSLogic.Tests.Separator.lossOnSwap
end VerifySeparator

section VerifyModalChain

set_option autoImplicit false
set_option maxRecDepth 8192
set_option maxHeartbeats 2000000
namespace IPFSLogic.Tests.ModalChain
open USCode.Surface USCode.ModalChain

def unitText := w "Notice\nThe board may file and shall not destroy the record."
def item : Packet := ⟨w "Notice\n",w "The board",⟨⟨.may,false⟩,w "file and"⟩,
  ⟨⟨.shallNot,false⟩,w "destroy the record"⟩,[]⟩

theorem found : forward unitText = some item := by decide

theorem recovered : inverse (encode item) = some unitText := (from_text found).2.2

theorem preserved :
    forward (w "A court may, on request, defer, but must not, without cause, refuse.") =
      some ⟨[],w "A court",⟨⟨.may,true⟩,w "on request, defer, but"⟩,
        ⟨⟨.mustNot,true⟩,w "without cause, refuse"⟩,[]⟩ := by decide

theorem extended :
    forward (w "An agency is required to file and is allowed to object or may not participate.") =
      some ⟨[],w "An agency",⟨⟨.required,false⟩,w "file and"⟩,
        ⟨⟨.allowed,false⟩,w "object or"⟩,[⟨⟨.mayNot,false⟩,w "participate"⟩]⟩ := by decide

theorem open_roles :
    forward (w "The agency shall report as the director may require.") =
      some ⟨[],w "The agency",⟨⟨.shall,false⟩,w "report as the director"⟩,
        ⟨⟨.may,false⟩,w "require"⟩,[]⟩ := by decide

theorem unicode_bytes : inverse (encode
    ⟨w "Règles\n",w "The café",⟨⟨.shall,false⟩,w "close and"⟩,
     ⟨⟨.may,false⟩,w "reopen"⟩,[]⟩) =
    some (w "Règles\nThe café shall close and may reopen.") := by decide

#guard forward (w "The agency shall act.") == none
#guard forward (w "The agency shall act and may.") == none
#guard forward (w "The agency shall may act.") == none
#guard forward (w "The agency shall act and may act") == none
#guard forward (w "The agency shall act and 'may' act.") == none
#guard forward (w "The agency shall act and “may” act.") == none
#guard forward (w "The agency shall act, as the case may be.") == none
#guard forward (w "The agency shall act.\nIt must file and may object.") == none
#guard forward (w "A may b may c may d may e may f may g may h may i may j.") == none
#guard readTerm (w "MC1\t\tThe board\tmay\tfile") == none
#guard readTerm (w "MC1\t\tThe board\tmay\tfile and\tshall\tnot act") == none
#guard readTerm (w "MC1\t\tThe board\tmay\tfile and\tshall\tact\t") == none
#guard readTerm (w "MC1\t\tThe board\tMay\tfile and\tshall\tact") == none

end IPFSLogic.Tests.ModalChain

#print axioms IPFSLogic.Tests.ModalChain.found
#print axioms IPFSLogic.Tests.ModalChain.recovered
#print axioms IPFSLogic.Tests.ModalChain.preserved
#print axioms IPFSLogic.Tests.ModalChain.extended
#print axioms IPFSLogic.Tests.ModalChain.open_roles
#print axioms IPFSLogic.Tests.ModalChain.unicode_bytes
end VerifyModalChain

section VerifyOutline

set_option autoImplicit false
set_option maxRecDepth 12000
set_option maxHeartbeats 3000000
namespace IPFSLogic.Tests.Outline
open Constitution Constitution.Outline USCode.Surface

def passage : Ref := ⟨.article 1,some 1,1⟩
def row : Position := ⟨.articles,8,⟨w "p",.text passage,none⟩⟩
def item : Block := ⟨.articles,8,w "p",w "Congress."⟩
def entry : Aligned := ⟨row,item⟩

theorem receives : align [row] [item] = some [entry] := by decide
theorem recovers : [entry].map Aligned.block = [item] := (exact_alignment receives).2.1

theorem deletion : align [row] [] ≠ some [entry] :=
  no_omission receives (by decide)

theorem same_shape_changed_text :
    align [row] [{item with content := w "Different."}] ≠ some [entry] :=
  no_omission receives (by decide)

theorem mismatched_page : align [row] [{item with page := .rights}] = none := by decide
theorem blank : align [row] [{item with content := w " "}] = none := by decide

def caption : Position := ⟨.rights,28,Outline.headSlot "h3" (w "Amendment I") (.amendment 1) none⟩
theorem stale_header :
    align [caption] [⟨.rights,28,w "h3",w "Amendment II"⟩] = none := by decide

#guard Outline.articles.length == 125
#guard Outline.rights.length == 52
#guard Outline.further.length == 127
#guard Outline.all.length == 304
#guard Outline.citations.length == 139
#guard Outline.citations.eraseDups.length == 139
#guard (Outline.citations.map Ref.division).eraseDups.length == 35
#guard Outline.citations.contains ⟨.article 1,some 8,18⟩
#guard !(Outline.citations.contains ⟨.article 1,some 8,19⟩)
#guard Outline.citations.contains ⟨.amendment 18,some 3,1⟩
#guard Outline.citations.contains ⟨.amendment 21,some 1,1⟩
#guard Outline.citations.contains ⟨.amendment 25,some 4,2⟩
#guard Outline.citations.contains ⟨.amendment 27,none,1⟩
#guard !fits row {item with ordinal := 9}
#guard !fits row {item with content := w "note\tblended"}
#guard !fits row {item with content := w "unread\x00trailing"}
#guard align [row] [item,item] == none

end IPFSLogic.Tests.Outline

#print axioms IPFSLogic.Tests.Outline.receives
#print axioms IPFSLogic.Tests.Outline.recovers
#print axioms IPFSLogic.Tests.Outline.deletion
#print axioms IPFSLogic.Tests.Outline.same_shape_changed_text
#print axioms IPFSLogic.Tests.Outline.mismatched_page
#print axioms IPFSLogic.Tests.Outline.blank
#print axioms IPFSLogic.Tests.Outline.stale_header
end VerifyOutline

section VerifyConcordance

set_option autoImplicit false
set_option maxHeartbeats 2000000
namespace IPFSLogic.Tests.Concordance
open USCode.Surface (w)
open Constitution.Outline Constitution.Concordance

def x : Section := ⟨.article 1,some 8⟩
def y : Section := ⟨.amendment 1,none⟩
def r : Witness := ⟨x,w "No power"⟩
def s : Witness := ⟨x,w "No\npower "⟩

theorem compared : checked r s = some ⟨r,s,.layout⟩ := by decide

theorem space : tokens r.content = tokens s.content :=
  preserve_wording compared (by decide)

theorem negation : Constitution.Concordance.compare (w "No power") (w "power") = .wording :=
  (different_words _ _).mpr (by decide)

theorem revision : checked r {s with part := y} = none := cross_reference (by decide)

theorem differs : Constitution.Concordance.compare (w "One") (w "one") = .wording := by decide

#guard Constitution.Concordance.compare (w "a") (w "a") == .same
#guard Constitution.Concordance.compare (w "a, b") (w "a b") == .wording
#guard Constitution.Concordance.compare (w "a-b") (w "a b") == .wording
#guard Constitution.Concordance.compare (w "a b") (w "a\tb\r\n") == .layout
#guard Constitution.Concordance.compare (w "a b") (w "a b") == .wording
#guard Constitution.Concordance.compare (w "except income") (w "income") == .wording
#guard parts.length == 74

end IPFSLogic.Tests.Concordance

#print axioms IPFSLogic.Tests.Concordance.compared
#print axioms IPFSLogic.Tests.Concordance.space
#print axioms IPFSLogic.Tests.Concordance.negation
#print axioms IPFSLogic.Tests.Concordance.revision
#print axioms IPFSLogic.Tests.Concordance.differs
end VerifyConcordance

section VerifyRatification

set_option autoImplicit false
set_option maxHeartbeats 1000000
namespace IPFSLogic.Tests.Ratification
open Constitution.Ratification

def lower : Vote := ⟨[1,2,3],[1,2]⟩
def upper : Vote := ⟨[4,5,6],[4,5]⟩
def file : Docket := ⟨[10,11,12,13],.congress lower upper,true,
  .legislatures,.legislatures,[10,11,12],1900,false,false,[],[]⟩

theorem congressional : check file = true := by decide
theorem threshold_exact : distinct file.ratifiers * 4 = distinct file.states * 3 := by decide

theorem state_route :
    check {file with
      origin := .convention [10,11,12] true
      designated := .conventions
      observed := .conventions} = true := by decide

theorem repeated_votes :
    check {file with ratifiers := [10,10,10,11]} = false := by decide

theorem off_roll : check {file with ratifiers := [10,11,25]} = false := by decide

theorem no_consent : check {file with losesEqualVote := [13]} = false := by decide

theorem with_consent :
    check {file with losesEqualVote := [13],consents := [13]} = true := by decide

theorem early : check {file with yearMade := 1807, affectsFirst := true} = false := by decide

theorem single_chamber :
    check {file with origin := .congress lower ⟨[3,4],[3]⟩} = false := by decide

#guard !fraction 2 3 ⟨[],[]⟩
#guard !fraction 0 0 lower
#guard !check {file with proposed := false}
#guard !check {file with yearMade := 1806, affectsFourth := true}
#guard check {file with yearMade := 1808, affectsFourth := true}
#guard !check {file with origin := .convention [10,11] true}
#guard !check {file with origin := .convention [10,11,12] false}
#guard !check {file with observed := .conventions}
#guard !check {file with states := [10,11,12,13,14]}
#guard !check {file with consents := [17]}
#guard !check {file with losesEqualVote := [17],consents := [17]}
#guard Constitution.Outline.citations.contains amendmentClause
#guard Constitution.Outline.citations.contains foundingClause
#guard earlyLimits.all Constitution.Outline.citations.contains

end IPFSLogic.Tests.Ratification

#print axioms IPFSLogic.Tests.Ratification.congressional
#print axioms IPFSLogic.Tests.Ratification.threshold_exact
#print axioms IPFSLogic.Tests.Ratification.state_route
#print axioms IPFSLogic.Tests.Ratification.repeated_votes
#print axioms IPFSLogic.Tests.Ratification.off_roll
#print axioms IPFSLogic.Tests.Ratification.no_consent
#print axioms IPFSLogic.Tests.Ratification.with_consent
#print axioms IPFSLogic.Tests.Ratification.early
#print axioms IPFSLogic.Tests.Ratification.single_chamber
end VerifyRatification

section VerifyRepeal

set_option autoImplicit false
set_option maxHeartbeats 1000000
namespace IPFSLogic.Tests.Repeal
open Constitution.Repeal Constitution.Ratification

/- Synthetic clocks and dockets. No historical certification. -/
def clock : Calendar := ⟨fun t => 1900+t,fun t => t+7,fun t => t+1,Nat.lt_succ_self⟩

def application (m : Method) (t : Nat) : Docket :=
  ⟨[1,2,3,4],.convention [1,2,3] true,true,m,m,[1,2,3],1900+t,false,false,[],[]⟩

def first : Filing := ⟨0,4,application .legislatures 4⟩
def last : Filing := ⟨9,16,application .conventions 16⟩
def timeline : Record := ⟨clock,first,last⟩

theorem legislature : timely clock first .legislatures := by decide
theorem wrong_body : ¬timely clock first .conventions := by decide

theorem boundary : timely clock last .conventions := by decide
theorem expired : ¬timely clock ⟨9,17,application .conventions 17⟩ .conventions := by decide

theorem replaced : replacement timeline 16 := ⟨boundary,Nat.le_refl _⟩
theorem lag : ¬earlierBan timeline 4 := delayed timeline
theorem no_restart : ¬earlierBan timeline 24 :=
  (no_revival replaced (by decide : 16 ≤ 24)).2

theorem old_applied : earlierBan timeline 5 :=
  ⟨⟨⟨legislature,by decide⟩,fun h => (by decide : ¬16 ≤ 5) h.2⟩,by decide⟩

def cargo (violation : Prop) : Circumstances :=
  ⟨.transport,True,False,True,False,False,True,True,False,violation⟩

theorem new_applies_to_case : applies timeline (cargo True) True 16 :=
  (later_rule replaced).mpr ⟨True.intro,.inl rfl,True.intro,True.intro,.inl True.intro,True.intro⟩

theorem absence_of_violation : ¬applies timeline (cargo False) True 16 :=
  no_local_violation replaced (fun h => h)

theorem no_prior_beverage_basis : ¬formerScope (cargo True) := fun h => h.2.1

theorem no_return : ¬Move .replaced .prohibiting := by intro h; cases h
theorem can_stutter : TLA.square system.step system.view .replaced .replaced := .inr rfl

#guard sources.length == 6
#guard sources.eraseDups.length == 6
#guard sources.all Constitution.Outline.citations.contains
#guard !(decide (timely clock {first with submitted := 6} .legislatures))
#guard !(decide (timely clock {first with vote := application .legislatures 5} .legislatures))

end IPFSLogic.Tests.Repeal

#print axioms IPFSLogic.Tests.Repeal.legislature
#print axioms IPFSLogic.Tests.Repeal.wrong_body
#print axioms IPFSLogic.Tests.Repeal.boundary
#print axioms IPFSLogic.Tests.Repeal.expired
#print axioms IPFSLogic.Tests.Repeal.replaced
#print axioms IPFSLogic.Tests.Repeal.lag
#print axioms IPFSLogic.Tests.Repeal.no_restart
#print axioms IPFSLogic.Tests.Repeal.old_applied
#print axioms IPFSLogic.Tests.Repeal.new_applies_to_case
#print axioms IPFSLogic.Tests.Repeal.absence_of_violation
#print axioms IPFSLogic.Tests.Repeal.no_prior_beverage_basis
#print axioms IPFSLogic.Tests.Repeal.no_return
#print axioms IPFSLogic.Tests.Repeal.can_stutter
end VerifyRepeal

section VerifyBilateral

set_option autoImplicit false
set_option maxRecDepth 8192
set_option maxHeartbeats 1800000
namespace IPFSLogic.Tests.Bilateral
open USCode.Surface USCode.Pointer USCode.Choice USCode.Bilateral

def permit := w "The board is authorized to act."
def negative := w "Some reports are not public."
def openText := w "The board is liable for fees."
def underSpecified := w "Details follow."

#guard (inspect surface .toTerm permit).left.isSome
#guard (inspect surface .toTerm permit).right.isNone
#guard (inspect surface .toTerm negative).left.isNone
#guard (inspect surface .toTerm negative).right.isSome
#guard (inspect surface .toTerm openText).left.isSome
#guard (inspect surface .toTerm openText).right.isSome
#guard (inspect surface .toTerm openText).single.isNone
#guard (inspect surface .toTerm underSpecified) == ⟨none,none⟩
#guard (closedCycle surface .toTerm permit).isSome
#guard (closedCycle surface .toTerm negative).isSome
#guard (closedCycle surface .toTerm openText).isNone
#guard (closedCycle surface .toTerm underSpecified).isNone
#guard (Menu.single ⟨some [8],some [8]⟩).isNone
#guard (Menu.single ⟨none,some []⟩) == some ⟨.right,[]⟩

def repeated : Pair := ⟨USCode.Feedback.passive,USCode.Feedback.passive⟩
#guard (inspect repeated .toTerm permit).single.isNone
#guard (closedCycle repeated .toTerm permit).isNone

def back := (inspect surface .toTerm openText).left.getD []
#guard (inspect surface .toWords back).single == some ⟨.left,openText⟩
#guard (closedCycle surface .toWords back).isNone

theorem both_ways (s : Text) (r : Reading)
    (h : closedCycle surface .toTerm s = some r) :
    (inspect surface .toWords r.output).single = some ⟨r.lane,s⟩ :=
  (closed_cycle h).2

theorem no_guess (m : Menu) (x : Text) (a : m.left = some x) (b : m.right = some x) :
    m.single = none := collision m a b

end IPFSLogic.Tests.Bilateral

#print axioms IPFSLogic.Tests.Bilateral.both_ways
#print axioms IPFSLogic.Tests.Bilateral.no_guess
end VerifyBilateral

section VerifyCollective

set_option autoImplicit false
namespace IPFSLogic.Tests.Collective
open IPFSLogic.Collective

def full : Group Bool := fun _ => True
def w : Bool × Bool := (true,true)
def both : Claim (Bool × Bool) := fun x _ => x = w

theorem distributed_only :
    distributed splitView full both w 7 ∧ ¬everyone splitView full both w 7 := by
  constructor
  · intro v r
    have h : true = v.1 := r true True.intro
    have k : true = v.2 := r false True.intro
    exact Prod.ext h.symm k.symm
  · intro h
    have impossible : (true,false) = w :=
      h (true,false) ⟨true,True.intro,rfl⟩
    exact Bool.noConfusion (congrArg Prod.snd impossible)

theorem one_observer :
    common splitView (fun a => a = true) anySignal w 0 := by
  apply introduce splitView (fun a => a = true)
    (p := fun x _ => x.1 = true) (fun _ _ h => Or.inl h)
  · rintro x _ e y ⟨a,rfl,h⟩
    have eq : x.1 = y.1 := h
    exact eq.symm.trans e
  · rfl

theorem adding_member :
    common splitView (fun a => a = true) anySignal w 0 ∧
    ¬common splitView full anySignal w 0 :=
  ⟨one_observer,everyone_is_weaker.2⟩

theorem no_observers :
    everyone splitView (fun _ => False) (neg anySignal) w 0 ∧
    ¬common splitView (fun _ => False) (neg anySignal) w 0 := by
  constructor
  · rintro _ ⟨_,h,_⟩
    exact h.elim
  · exact fun h => truth _ _ _ w 0 h (Or.inl rfl)

theorem witnesses :
    ¬ FixedPoint.AG
      (fun x y => edge (splitView.alternatives .knowledge) full x 0 y)
      (fun x => anySignal x 0) w :=
  fun h => everyone_is_weaker.2 ((path_fixed_point _ anySignal w 0).mpr h)

end IPFSLogic.Tests.Collective

#print axioms IPFSLogic.Tests.Collective.distributed_only
#print axioms IPFSLogic.Tests.Collective.one_observer
#print axioms IPFSLogic.Tests.Collective.adding_member
#print axioms IPFSLogic.Tests.Collective.no_observers
#print axioms IPFSLogic.Tests.Collective.witnesses
end VerifyCollective

section VerifyFeedback

/- Counterexamples and regression controls over synthetic clauses. -/
set_option autoImplicit false
set_option maxRecDepth 8192
set_option maxHeartbeats 800000
namespace IPFSLogic.Tests.FeedbackCases

open USCode USCode.Feedback USCode.Surface

def license : Status.Clause :=
  ⟨w "When active, ", w "the board", false, true, .affirmed, false,
    .authorizesDirects, w "record Δ under § 1"⟩

def sample : Reference :=
  ⟨8,w "edition/section/span",w "(a) ",Status.render license,Status.encode license,w "proof8"⟩

def lookupCase := confirm passive sample

def score (p : Attempt) : Nat := reward lookupCase p

#guard Status.forward (w "When active, the board is hereby authorized and directed to record Δ under § 1.") == some license
#guard Status.forward (w "The board is authorized to record but is required to wait.") == none
#guard Status.forward (w "No person is not required to report.") == none
#guard Status.forward (w "The board is not authorized and directed to report.") == none
#guard Status.forward (w "Whenever asked the board is required to report.") == none
#guard Status.forward (w "The board is required to.") == none
#guard Status.forward (w "There is required to be a hearing.") == none
#guard Status.forward (w "The board  is required to report.") == none
#guard Status.forward (w "The board is required to report.\n") == none
#guard Status.readTerm (sample.wire ++ [9]) == none
#guard Status.readTerm ((w "S9") ++ sample.wire.drop 2) == none
#guard ((Status.forward (w "No applicant is prohibited from filing.")).map Status.Clause.sign) == some (.noSubject true)
#guard ((Status.forward (w "The agent is not required to file.")).map Status.Clause.sign) == some .denied
#guard ((Status.forward (w "There are authorized to be appropriated, and are appropriated, sums.")).map Status.Clause.directFiscalCue) == some true
#guard ((Predication.forward (w "The filing is complete.")).map Predication.Packet.readingSet) == some .inPossible
#guard ((Predication.forward (w "Some reports are not public.")).map Predication.Packet.readingSet) == some .someOut
#guard ((Predication.forward (w "Every notice is a report.")).map Predication.Packet.readingSet) == some .allIn
#guard ((Predication.forward (w "No notice is a report.")).map Predication.Packet.readingSet) == some .allOut
#guard Predication.forward (w "No notice is not a report.") == none
#guard Predication.readTerm (w "statedAs bad fields") == none
#guard Predication.forward (w "The report is \"final\".") == none

#guard score ⟨sample,[],[]⟩ == 1024
#guard score ⟨{sample with position := 9},[],[]⟩ == 0
#guard score ⟨{sample with source := w "other edition"},[],[]⟩ == 0
#guard score ⟨{sample with before := []},[],[]⟩ == 0
#guard score ⟨{sample with sentence := sample.sentence.dropLast},[],[]⟩ == 0
#guard score ⟨{sample with wire := Status.encode {license with predicate := .authorizes}},[],[]⟩ == 0
#guard score ⟨{sample with evidence := []},[],[]⟩ == 0
#guard score ⟨sample,[sample.evidence],[]⟩ == 1017
#guard score ⟨sample,[sample.evidence,sample.evidence],[]⟩ == 1010
#guard score ⟨sample,[],[sample.wire]⟩ == 1024 - (sample.wire.length + 1)
#guard score ⟨sample,[w "other"],[]⟩ == 0
#guard score ⟨sample,[],[w "different statement"]⟩ == 0
#guard score ⟨sample,[],List.replicate 20 sample.wire⟩ == 1
#guard (confirm passive {sample with evidence := []}).isNone
#guard (confirm passive {sample with sentence := sample.sentence ++ [32]}).isNone
#guard (confirm predication sample).isNone

theorem correctBytes :
    sample.sentence = w "When active, the board is hereby authorized and directed to record Δ under § 1." := rfl

theorem emptyAsAbstention (p : Attempt) :
    reward (d := passive) none p = 0 := absent _ p

theorem maximalForExact (c : Checked predication) :
    reward (some c) ⟨c.row,[],[]⟩ = 1024 := ideal c

theorem completeIfRewarded {c : Checked passive} {p : Attempt}
    (h : 0 < reward (some c) p) :
    Status.inverse p.answer.wire = some p.answer.sentence :=
  (completeIfPaid h).2.2

theorem wrongContext {c : Checked predication} {p : Attempt}
    (h : p.answer.before ≠ c.row.before) :
    reward (some c) p = 0 := wrongOccurrence (.inr (.inr (.inl h)))

theorem cannotOmitText {c : Checked passive} {p : Attempt}
    (h : p.answer.sentence ≠ c.row.sentence) :
    reward (some c) p = 0 := wrongText (.inl h)

end IPFSLogic.Tests.FeedbackCases

#print axioms IPFSLogic.Tests.FeedbackCases.correctBytes
#print axioms IPFSLogic.Tests.FeedbackCases.emptyAsAbstention
#print axioms IPFSLogic.Tests.FeedbackCases.maximalForExact
#print axioms IPFSLogic.Tests.FeedbackCases.completeIfRewarded
#print axioms IPFSLogic.Tests.FeedbackCases.wrongContext
#print axioms IPFSLogic.Tests.FeedbackCases.cannotOmitText
end VerifyFeedback

section VerifyIntervention

set_option autoImplicit false
set_option maxRecDepth 8192
set_option maxHeartbeats 1200000
namespace IPFSLogic.Tests.Intervention
open USCode USCode.Pointer USCode.Choice USCode.Feedback USCode.Surface USCode.Intervention

def c := Predication.statedAs [] (w "Some ") (w "reports") (w " are ") (w "not ")
  [] (w "public") [46] .someOut
def r : Reference := ⟨24,w "synthetic",[],w "Some reports are not public.",
  Predication.encode c,w "test24"⟩
def s : Reference := {r with position := 25, evidence := w "test25"}

def direct : Bidirectional :=
  ⟨⟨⟨83,[0,5,12,17,21,21,27]⟩,.direct⟩,⟨⟨83,[]⟩,.direct⟩⟩
def noProof := {direct with decode := {direct.decode with form := .missingProof}}
def longProof := {direct with encode := {direct.encode with form := .repeatedProof}}
def longClause := {direct with encode := {direct.encode with form := .repeatedClause}}
def swapped := {direct with encode := {direct.encode with form := .otherPosition}}
def wrong := {direct with decode := ⟨⟨82,[]⟩,.direct⟩}
def gap := {direct with encode := ⟨⟨83,[0,5,12,17,21,21,26]⟩,.direct⟩}

def trial (ref : Reference) (x y : Bidirectional) : List Observation :=
  match classExample ref with
  | none => []
  | some e => [⟨predication,e,x,y⟩]

def effect (x y : Bidirectional) := (trial r x y).map Observation.effect
def repair := trial r gap direct
def valid := trial s direct direct

#guard effect gap direct == [.fixed]
#guard effect direct direct == [.retained]
#guard effect direct wrong == [.regressed]
#guard effect gap wrong == [.unresolved]
#guard effect direct noProof == [.regressed]
#guard effect direct swapped == [.regressed]
#guard effect direct longProof == [.regressed]
#guard effect direct longClause == [.regressed]
#guard !(accept [] [])
#guard accept [r] repair
#guard !(accept [s] repair)
#guard !(accept [r] (trial r direct gap))
#guard accept [r,s] (repair ++ valid)
#guard !(accept [s,r] (repair ++ valid))
#guard !(accept [r,s] (repair ++ repair))
#guard !(accept [r,s] repair)
#guard !(accept [r] (repair ++ valid))
#guard !(accept [r] (trial r direct noProof))
#guard !(accept [r] (trial r direct longProof))
#guard !(accept [r] (trial r direct longClause))
#guard !(accept [r] (trial r direct swapped))
#guard !(accept [r] (trial r direct wrong))

theorem every_accepted_position {xs : List Observation} {refs : List Reference}
    (ok : accept refs xs = true) (obs : Observation) (mem : obs ∈ xs) :
    validate .toWords obs.reference.checked.row.wire obs.after.decode.move =
      some obs.reference.checked.row.sentence :=
  (checks_both obs.reference ((exact_iff _ _).mpr ((no_omission ok).2.2 obs mem))).2.1

end IPFSLogic.Tests.Intervention

#print axioms IPFSLogic.Tests.Intervention.every_accepted_position
end VerifyIntervention

section VerifyModal

/- Synthetic controls. A scope judgment is still needed for all inputs. -/
set_option autoImplicit false
set_option maxRecDepth 8192
set_option maxHeartbeats 800000
namespace IPFSLogic.Tests.ModalCases
open USCode USCode.Surface USCode.Modal USCode.Modality

def cut : Packet :=
  ⟨[],[],.named,w "The board",.shall,true,true,w "without consent, disclose the data"⟩
def sample : Packet :=
  ⟨w "Records\n", w "(a) When open, ", .each false, w "agency", .may, false,
    false,w "file Δ under § 1"⟩

#guard forward (w "The board shall not, without consent, disclose the data.") == some cut
#guard cut.actionPhrase == w ", without consent, disclose the data"
#guard (hypotheses cut) == [.prohibition,.requiredOmission]
#guard forward (w "Records\n(a) When open, each agency may file Δ under § 1.") == some sample
#guard sample.binder.quantifies
#guard context sample == w "Records\n(a) When open, "
#guard (hypotheses sample) == [.permission]
#guard readTerm (encode sample) == some sample
#guard inverse (encode sample) == some (render sample)
#guard forward (w "Each worker may file the record.") == some RuleWitness.permit.packet
#guard forward (w "Each worker must file the record.") == some RuleWitness.duty.packet
#guard readTerm (w "M1" ++ (encode cut).drop 2) == none
#guard readTerm (encode cut ++ [9]) == none
#guard readTerm (encode {cut with payload := []}) == none
#guard readTerm (encode {cut with actor := w "Such other information as the Secretary"}) == none
#guard inverse (encode {cut with negative := false}) != some (render cut)
#guard inverse (encode {sample with binder := .named}) != some (render sample)
#guard inverse (encode {sample with condition := []}) != some (render sample)
#guard inverse (encode {sample with preceding := []}) != some (render sample)
#guard forward (w "Such other information as the Secretary may require.") == none
#guard forward (w "No worker shall not report.") == none
#guard forward (w "Any officer must NOT report.") == none
#guard forward (w "The agency may never provide it.") == none
#guard forward (w "The agency shall not not file.") == none
#guard forward (w "The agency shall not, under any condition file.") == none
#guard forward (w "The agency shall, without consent, not file.") == none
#guard forward (w "If the agency may file, it shall report.") == none
#guard forward (w "Each worker must file and may appeal.") == none
#guard forward (w "The board shall report.\nThe agency may file.") == none
#guard forward (w "Each worker may file  a report.") == none
#guard forward (w "Each worker may file.\n") == none
#guard forward (w "Each worker may file; each worker is present.") == none
#guard forward (w "The official may.") == none
#guard forward (w "The official shall act") == none
#guard forward (w "The official\tshall act.") == none
#guard forward (w "The official shall act.\x00") == none
#guard forward (w "The official may act on May 21.") == none
#guard (forward (w "No person may file.")).map hypotheses == some [.prohibition,.noPermission]
#guard (forward (w "No person shall file.")).map hypotheses == some [.prohibition,.requiredOmission,.noDuty]
#guard (forward (w "The agency may not file.")).map hypotheses == some [.prohibition,.noPermission,.permitOmission]
#guard (forward (w "No more workers shall file.")).map hypotheses == some []
#guard resolve (w "No member of staff") .may == .NMay
#guard resolve (w "No member of staff") .mayNot == .unresolved
#guard resolve (w "no member") .shall == .unresolved
#guard resolve (w "No member of") .shall == .unresolved
#guard resolve (w "No more") .may == .unresolved
#guard resolve (w "No one") .must == .unresolved
#guard resolve (w "Neither member") .must == .unresolved
#guard resolve (w "No pèrson") .must == .unresolved
#guard resolve (w "No staff") .required == .NRequired
#guard resolve (w "No staff") .permitted == .NPermitted
#guard resolve (w "No staff") .allowed == .NAllowed

theorem conditionRetained {s : Text} {p : Proposal} (h : forward s = some p.packet) :
    render p.packet = s ∧ p.sense ∈ p.packet.mode.readings := ⟨(fromText h).1,p.supported⟩

theorem observedIsNotIdeal :
    ¬ RuleWitness.data.mind.ideal () RuleWitness.observed 0 RuleWitness.observed :=
  fun h => RuleWitness.doesNotFollow.2.2.2 0 (RuleWitness.doesNotFollow.1 _ h)

end IPFSLogic.Tests.ModalCases

#print axioms IPFSLogic.Tests.ModalCases.conditionRetained
#print axioms IPFSLogic.Tests.ModalCases.observedIsNotIdeal

namespace IPFSLogic.Tests.ConditionCases
open USCode USCode.Surface USCode.TrailingCondition

def sample := w "Each worker may file if service ends."
def rule : Clause := ⟨⟨[],[],.each true,w "worker",.may,false,false,w "file"⟩,
  false,.ifTrue,w "service ends"⟩
def only : Clause := {rule with cue := .onlyIf}
def exceptWhen : Clause := {rule with cue := .unless, comma := true}
def linked : Clause := {rule with cue := .provided, test := w "the board concurs"}
def both := w "When active, each worker may file if service ends."

#guard forward sample == some rule
#guard forward (w "Each worker may file only if service ends.") == some only
#guard forward (w "Each worker may file, unless service ends.") == some exceptWhen
#guard forward (w "Each worker may file provided that the board concurs.") == some linked
#guard (forward both).map (fun c => Modal.context c.stem) == some (w "When active, ")
#guard (forward both).map (fun c => c.test) == some rule.test
#guard (forward both).map render == some both
#guard readTerm (encode rule) == some rule
#guard encode rule == w "TC1\tif\t0\tservice ends\tM2\tmay\t0\t0\tEach\t\t\tworker\tfile"
#guard inverse (encode only) != some sample
#guard inverse (encode {rule with comma := true}) != some sample
#guard inverse (encode {rule with test := w "service begins"}) != some sample
#guard inverse (encode {rule with stem := {rule.stem with actor := w "agency"}}) != some sample
#guard Modal.inverse (Modal.encode rule.original) == some sample
#guard readings rule == [.rule .permission, .act .permission]
#guard readings only == [.rule .permission, .prerequisite]
#guard (forward (w "The board may not file if service ends.")).map readings ==
  some [.rule .prohibition, .rule .noPermission, .rule .permitOmission,
        .act .prohibition, .act .noPermission, .act .permitOmission]
#guard (forward (w "No more workers shall file if service ends.")).map readings == some []
#guard readTerm (w "TC0" ++ (encode rule).drop 3) == none
#guard readTerm (encode rule ++ [9]) == none
#guard readTerm (w "TC1\tif\t2" ++ (encode rule).drop 8) == none
#guard readTerm (encode {rule with test := []}) == none
#guard readTerm (encode {rule with test := w "service ends unless extended"}) == none
#guard forward (w "Each worker may file even if service ends.") == none
#guard forward (w "Each worker may file as if service ends.") == none
#guard forward (w "Each worker may file only if qualified.") == none
#guard forward (w "Each worker may file unless service ends if eligible.") == none
#guard forward (w "Each worker may file, if any.") == none
#guard forward (w "Each worker may file if service ends; then leave.") == none
#guard forward (w "Each worker may file except if service ends.") == none
#guard forward (w "Each worker may file, if service ends, after notice.") == none
#guard forward (w "Each worker may file if the board must act.") == none
#guard (forward (w "The Secretary shall apply to the court if notice lapses.")).map readings ==
  some [.rule .obligation, .act .obligation]
#guard (forward (w "This section shall be applicable in any year if notice lapses.")).map readings ==
  some [.applicability]
#guard (forward (w "The provisions of this section shall apply with respect to appeals if notice lapses.")).map
  readings == some [.applicability]
#guard (forward (w "This section shall apply only if notice lapses.")).map readings == some [.applicability]

def projected : StatuteIndex.Source := ⟨"edition A","fixture",w "A " ++ sample ++ w " Z"⟩
def site : Passage.Place := ⟨"edition A","fixture",2,2 + sample.length⟩
def ledger := book projected site sample
def outer : Item := ⟨site,⟨rule,.rule .permission⟩⟩
def inner : Item := ⟨site,⟨rule,.act .permission⟩⟩

#guard ledger == [outer,inner]
#guard book projected {site with edition := "edition B"} sample == []
#guard book projected {site with source := "peer"} sample == []
#guard book projected {site with firstByte := 1} sample == []
#guard book projected {site with stopByte := 3 + sample.length} sample == []
#guard book projected site (w "Each worker may file if service ends!") == []
#guard ReadingIndex.select ledger [outer] outer
#guard ReadingIndex.select ledger [inner] inner
#guard !(ReadingIndex.select ledger [outer] inner)
#guard !(ReadingIndex.select ledger [] outer)
#guard !(ReadingIndex.select ledger [{outer with source := {site with edition := "edition B"}}] outer)
#guard !(ReadingIndex.select ledger [⟨site,⟨exceptWhen,.rule .permission⟩⟩] outer)

theorem no_shift : ReadingIndex.select ledger [inner] outer ≠ true :=
  refusal (by decide +kernel)

theorem precondition : ¬ Fires (fun (_ : Unit) _ => True) () 0 .onlyIf :=
  insufficient

theorem opening : forward sample = some rule := by decide +kernel

theorem lossless : inverse (encode rule) = some sample := (fromText opening).2.2

def ban : Clause :=
  {rule with stem := {rule.stem with op := .shall, negative := true}}

#guard forward (w "Each worker shall not file if service ends.") == some ban
#guard (readings ban).map (fun v => readView (forgetWords (sortRule ban v))) ==
  [some (.rule .prohibition),some (.rule .requiredOmission),
   some (.act .prohibition),some (.act .requiredOmission)]
#guard readView (forgetWords (sortRule only .prerequisite)) == some .prerequisite
#guard readView (forgetWords (sortRule exceptWhen (.act .permission))) == some (.act .permission)
#guard readView (forgetWords (sortRule linked (.rule .permission))) == some (.rule .permission)
#guard readView (.imp .applies (.witness (.meet .edge .action))) == none
#guard readView (.imp .applies (.imp .test (.witness (.meet .action .edge)))) == none
#guard readView (.imp .applies (.each (.imp .test (.witness (.meet .edge .action))))) == none
#guard (forward (w "This section shall not apply if service ends.")).map
  (fun c => (readings c).map (fun v =>
    (readView (forgetWords (sortRule c v)),Fragments.accepts .fol (DCEC.embed (statement c v))))) ==
    some [(some .applicability,true)]

theorem disjoint_actions :
    sortRule ban (.act .prohibition) ≠ sortRule ban (.act .requiredOmission) := by
  intro same
  cases distinct_views same

theorem disjoint_readings :
    sortRule ban (.rule .prohibition) ≠ sortRule ban (.rule .requiredOmission) := by
  intro same
  cases distinct_views same

theorem disjoint_scope :
    sortRule rule (.rule .permission) ≠ sortRule rule (.act .permission) := by
  intro same
  cases distinct_views same

end IPFSLogic.Tests.ConditionCases

#print axioms IPFSLogic.Tests.ConditionCases.sample
#print axioms IPFSLogic.Tests.ConditionCases.rule
#print axioms IPFSLogic.Tests.ConditionCases.only
#print axioms IPFSLogic.Tests.ConditionCases.exceptWhen
#print axioms IPFSLogic.Tests.ConditionCases.linked
#print axioms IPFSLogic.Tests.ConditionCases.both
#print axioms IPFSLogic.Tests.ConditionCases.projected
#print axioms IPFSLogic.Tests.ConditionCases.site
#print axioms IPFSLogic.Tests.ConditionCases.ledger
#print axioms IPFSLogic.Tests.ConditionCases.outer
#print axioms IPFSLogic.Tests.ConditionCases.inner
#print axioms IPFSLogic.Tests.ConditionCases.no_shift
#print axioms IPFSLogic.Tests.ConditionCases.precondition
#print axioms IPFSLogic.Tests.ConditionCases.opening
#print axioms IPFSLogic.Tests.ConditionCases.lossless
#print axioms IPFSLogic.Tests.ConditionCases.ban
#print axioms IPFSLogic.Tests.ConditionCases.disjoint_actions
#print axioms IPFSLogic.Tests.ConditionCases.disjoint_readings
#print axioms IPFSLogic.Tests.ConditionCases.disjoint_scope

/- Retained House 119-102 wordings. These are controlled readings of two
   complete text blocks, without resolution of the surrounding provisions.
   See the source coordinate guide for the member and block numbers. -/
namespace IPFSLogic.Tests.ControlledCases
open USCode USCode.Surface USCode.TrailingCondition
open USCode.TrailingCondition.Controlled USCode.TrailingCondition.Controlled.Terms
open USCode.TrailingCondition.Controlled.Exercise

def wordingA := w "Each report under this subsection may be in classified form if the Secretary of Defense determines it necessary."

def proposedA := answer wordingA (leave condition " report under this subsection "
  " be in classified form " " the Secretary of Defense determines it necessary ")
  (certify (by decide))

def wordingB := w "Each member of the council shall attend each council meeting unless excused by the chief judge of the circuit."

def proposedB := answer wordingB (duty exception " member of the council "
  " attend each council meeting " " excused by the chief judge of the circuit ")
  (certify (by decide))

theorem recoverA : text (project (sentence proposedA.val)) = some wordingA :=
  proposedA.property.wording

theorem recoverB : text (project (sentence proposedB.val)) = some wordingB :=
  proposedB.property.wording

#guard reference wordingA == some proposedA.val
#guard reference wordingB == some proposedB.val
#guard reverseTerm (printTerm .simple proposedB.val) == some wordingB
#guard reverseTerm (printTerm .explicit proposedA.val) == some wordingA

def obligatory := { proposedA.val with head := Head.duty }
def otherExcuse := { proposedB.val with test := w "excused by the clerk" }

theorem forceChanged :
    ∃ p, Controlled.Tests.witness proposedA.val obligatory = some p ∧
      Serial (Controlled.Tests.realize p).law.ideal ∧ ∀ i t,
        ¬(trueAt (Controlled.Tests.realize p) (sentence proposedA.val) i t ↔
          trueAt (Controlled.Tests.realize p) (sentence obligatory) i t) :=
  refuted (by decide)

theorem excuseChanged :
    ∃ p, Controlled.Tests.witness proposedB.val otherExcuse = some p ∧
      Serial (Controlled.Tests.realize p).law.ideal ∧ ∀ i t,
        ¬(trueAt (Controlled.Tests.realize p) (sentence proposedB.val) i t ↔
          trueAt (Controlled.Tests.realize p) (sentence otherExcuse) i t) :=
  refuted (by decide)

-- Even truth agreement in every scenario does not identify the source.
def can := leave exception " pilot " " land " " the gate closes "
def cannot := ban necessary " pilot " " land " " the gate closes "
def exampleText := w "Each pilot may land unless the gate closes."

theorem dualDoesNotRestore :
    ¬ Correct exampleText cannot ∧ ∀ p i t,
      trueAt (Controlled.Tests.realize p) (sentence can) i t ↔
      trueAt (Controlled.Tests.realize p) (sentence cannot) i t :=
  rejected (certify (by decide)) (by decide)

#guard (pay ⟨false,1,wordingA,proposedA.val⟩
    (expected ⟨false,1,wordingA,proposedA.val⟩)).isNone


/- Sealed compact decoder outputs for these two prior diagnostic
   wordings. Replay the English and code tokens independently. The
   proof concerns the proposals above, including their opaque names. -/
def inputA := w "Each _report_under_this_subsection may _be_in_classified_form if _the_Secretary_of_Defense_determines_it_necessary ."
def outputA := w "answer source ( leave condition \" _report_under_this_subsection \" \" _be_in_classified_form \" \" _the_Secretary_of_Defense_determines_it_necessary \" ) ( certify ( by decide ) )"

theorem emittedA :
    Names.check wordingA inputA outputA = some ⟨proposedA.val,.simple,false⟩ := by
  decide

theorem readingA {W : Type} (e : Interpretation W) (i : W) (t : Nat) :
    trueAt e (sentence proposedA.val) i t ↔
      meaning e (clause proposedA.val) (selected proposedA.val) i t :=
  Names.same_meaning emittedA e i t

#guard Names.unpack .prose inputA == some wordingA
#guard ((Names.unpack .program outputA).bind inverseCode) == some wordingA

def inputB := w "Each _member_of_the_council shall _attend_each_council_meeting unless _excused_by_the_chief_judge_of_the_circuit ."
def outputB := w "answer source ( duty exception \" _member_of_the_council \" \" _attend_each_council_meeting \" \" _excused_by_the_chief_judge_of_the_circuit \" ) ( certify ( by decide ) )"

theorem emittedB :
    Names.check wordingB inputB outputB = some ⟨proposedB.val,.simple,false⟩ := by
  decide

theorem readingB {W : Type} (e : Interpretation W) (i : W) (t : Nat) :
    trueAt e (sentence proposedB.val) i t ↔
      meaning e (clause proposedB.val) (selected proposedB.val) i t :=
  Names.same_meaning emittedB e i t

#guard Names.unpack .prose inputB == some wordingB
#guard ((Names.unpack .program outputB).bind inverseCode) == some wordingB

#guard (Names.check wordingA inputA outputB).isNone
#guard (Names.check wordingB inputA outputB).isNone
#guard (Names.check wordingB inputB outputA).isNone


/- A saved fictional model output. The short forward answer certified a duty.
   Its return imposed the opposite rule. -/
def clerk : Example := ⟨true,8,
  w "Each maritime records clerk shall notify the port records clerk if the records clerk signs the log.",
  duty condition " maritime records clerk " " notify the port records clerk " " the records clerk signs the log "⟩

def clerkReturns : List Text :=
  [clerk.source,
   w "Each maritime records clerk may notify the port records clerk if the records clerk signs the log.",
   w "Each maritime records clerk shall not notify the port records clerk if the records clerk signs the log.",
   w "Each maritime records clerk shall notify the port records clerk unless the records clerk signs the log.",
   w "Each maritime records clerk shall notify the port records clerk only if the records clerk signs the log."]

#guard reverseMenu clerk.chosen == some clerkReturns
#guard completeReturn clerk.chosen clerk.source
#guard !(completeReturn clerk.chosen clerkReturns[2]!)
#guard (cyclePrices clerk (expected clerk) clerkReturns.reverse).isNone
#guard (cyclePrices clerk (expected clerk) (clerkReturns.take 4)).isNone
#guard (cyclePrices clerk (expected clerk) (clerkReturns ++ [clerk.source])).isNone
#guard (cyclePrices clerk (expected clerk) (clerkReturns.set 1 clerkReturns[2]!)).isNone
#guard (cyclePrices clerk (expected clerk) (clerkReturns.set 0 clerkReturns[2]!)).isNone
#guard (cyclePrices clerk (expected clerk) (clerkReturns.set 3 (w "Unresolved."))).isNone
#guard (cyclePrices clerk (expected {clerk with number := 9}) clerkReturns).isNone
#guard (cyclePrices clerk {expected clerk with responses := (expected clerk).responses.reverse}
  clerkReturns).isNone
#guard (cyclePrices {clerk with train := false} (expected {clerk with train := false}) clerkReturns).isNone

def oppositeClerk := changeHead (changeHead clerk.chosen)

#guard reference clerkReturns[2]! == some oppositeClerk
#guard (cyclePrices clerk (expected clerk) clerkReturns).bind List.head? ==
  some [score clerk.chosen .simple false,⟨0,1⟩,⟨0,1⟩,⟨0,1⟩,⟨0,1⟩]

theorem clerkReversal :
    ∃ p, Controlled.Tests.witness clerk.chosen oppositeClerk = some p ∧
      Serial (Controlled.Tests.realize p).law.ideal ∧ ∀ i t,
        ¬ (trueAt (Controlled.Tests.realize p) (sentence clerk.chosen) i t ↔
          trueAt (Controlled.Tests.realize p) (sentence oppositeClerk) i t) :=
  refuted (by decide)

/- Generated role-exchange example from the crossing panel. Compare the
   independent proposed wording only after the program has been shortened. -/
def diver : Rule := ban necessary " diver " " call the warden " " rain stops "
def diving := w "Each diver shall not call the warden only if rain stops."
def explicitDiver := code ⟨diver,.explicit,false⟩
def compactDiver := code (shortest diver)

#guard compactCode explicitDiver == some compactDiver
#guard compactCode compactDiver == some compactDiver
#guard compactCode (code ⟨diver,.simple,true⟩) == some compactDiver
#guard compactCode (code ⟨diver,.explicit,true⟩) == some compactDiver
#guard (compactCode (explicitDiver ++ w " ")).isNone
#guard (compactCode (compactDiver.dropLast)).isNone
#guard (compactCode (List.replicate 385 65)).isNone
#guard observedCycle diving explicitDiver compactDiver diving
#guard !(observedCycle diving explicitDiver explicitDiver diving)
#guard !(observedCycle diving explicitDiver compactDiver
  (w "Each diver shall call the warden only if rain stops."))
#guard !(observedCycle diving explicitDiver compactDiver
  (w "Each warden shall not call the diver only if rain stops."))
#guard !(observedCycle diving explicitDiver compactDiver
  (w "Each diver shall not call the warden if rain stops."))
#guard !(observedCycle diving explicitDiver (code (shortest clerk.chosen)) clerk.source)
#guard !(observedCycle clerk.source explicitDiver compactDiver diving)
#guard !(observedCycle clerk.source (code (shortest clerk.chosen))
  (code (shortest clerk.chosen)) clerkReturns[2]!)
#guard !(observedCycle clerk.source (code (shortest oppositeClerk))
  (code (shortest oppositeClerk)) clerkReturns[2]!)
#guard observedCycle clerk.source (code ⟨clerk.chosen,.explicit,true⟩)
  (code (shortest clerk.chosen)) clerk.source

theorem diverMeaning :
    ∀ {W : Type} (e : Interpretation W) (i : W) (t : Nat),
      trueAt e (sentence diver) i t ↔ meaning e (clause diver) (selected diver) i t := by
  have accepted : observedCycle diving explicitDiver compactDiver diving = true := by decide +kernel
  obtain ⟨_,p,parse,_,valid,_,_,_⟩ := observedMeaning accepted
  have read : readCode explicitDiver = some ⟨diver,.explicit,false⟩ := by decide +kernel
  cases Option.some.inj (parse.symm.trans read)
  intro W e i t
  exact valid.semantics e i t

end IPFSLogic.Tests.ControlledCases

#print axioms IPFSLogic.Tests.ControlledCases.diver
#print axioms IPFSLogic.Tests.ControlledCases.diving
#print axioms IPFSLogic.Tests.ControlledCases.explicitDiver
#print axioms IPFSLogic.Tests.ControlledCases.compactDiver
#print axioms IPFSLogic.Tests.ControlledCases.diverMeaning
#print axioms IPFSLogic.Tests.ControlledCases.clerk
#print axioms IPFSLogic.Tests.ControlledCases.clerkReturns
#print axioms IPFSLogic.Tests.ControlledCases.oppositeClerk
#print axioms IPFSLogic.Tests.ControlledCases.clerkReversal
#print axioms IPFSLogic.Tests.ControlledCases.wordingA
#print axioms IPFSLogic.Tests.ControlledCases.proposedA
#print axioms IPFSLogic.Tests.ControlledCases.wordingB
#print axioms IPFSLogic.Tests.ControlledCases.proposedB
#print axioms IPFSLogic.Tests.ControlledCases.recoverA
#print axioms IPFSLogic.Tests.ControlledCases.recoverB
#print axioms IPFSLogic.Tests.ControlledCases.obligatory
#print axioms IPFSLogic.Tests.ControlledCases.otherExcuse
#print axioms IPFSLogic.Tests.ControlledCases.forceChanged
#print axioms IPFSLogic.Tests.ControlledCases.excuseChanged
#print axioms IPFSLogic.Tests.ControlledCases.can
#print axioms IPFSLogic.Tests.ControlledCases.cannot
#print axioms IPFSLogic.Tests.ControlledCases.exampleText
#print axioms IPFSLogic.Tests.ControlledCases.dualDoesNotRestore
#print axioms IPFSLogic.Tests.ControlledCases.inputA
#print axioms IPFSLogic.Tests.ControlledCases.outputA
#print axioms IPFSLogic.Tests.ControlledCases.emittedA
#print axioms IPFSLogic.Tests.ControlledCases.readingA
#print axioms IPFSLogic.Tests.ControlledCases.inputB
#print axioms IPFSLogic.Tests.ControlledCases.outputB
#print axioms IPFSLogic.Tests.ControlledCases.emittedB
#print axioms IPFSLogic.Tests.ControlledCases.readingB

namespace IPFSLogic.Tests.RecoveryCases
open USCode USCode.Surface USCode.TrailingCondition
open USCode.TrailingCondition.Recovery

#guard forward (w "The clerk must report if it rains.") == some (notice .must)
#guard forward (w "The clerk shall report if it rains.") == some (notice .shall)
#guard style (notice .must) != style (notice .shall)
#guard profile (notice .must) (.rule .obligation) == profile (notice .shall) (.rule .obligation)
#guard canonical (profile (notice .must) (.rule .obligation)) == some (notice .shall)
#guard forward (w "This subsection shall apply, if a permit issues.") == some (application true)
#guard readings (application true) == [.applicability]
#guard canonical (profile (application true) .applicability) == some (application false)
#guard decodeStyle 216 == none
#guard code (style (notice .must)) == 8
#guard decodeStyle 8 == some (style (notice .must))
#guard ((withStyle (project (sortRule (notice .must) (.act .obligation))) 8).map Prod.fst)
  == some (w "The clerk must report if it rains.")
#guard ((withStyle (project (sortRule (notice .must) (.act .obligation))) 16).isNone)
#guard ((withStyle (project (sortRule (application true) .applicability)) 2).map Prod.fst)
  == some (w "This subsection shall apply, if a permit issues.")
#guard (decodeFields (.rule .permission) .necessary false
  [.context [],.action (.named (w "A")) (w "go"),.test (.named (w "B")) (w "asked")]).isNone
#guard (decodeFields (.act .obligation) .condition false
  [.context [],.member (w "A"),.test (.named (w "A")) (w "asked"),.action .bound (w "go")]).isNone
#guard (decodeFields .prerequisite .necessary false
  [.context [],.member (w "A"),.test .bound (w "asked"),.action .bound (w "go")]).isNone
#guard (decodeFields .prerequisite .necessary false
  [.context [],.member (w "A"),.action .bound (w "go"),.test .bound (w "asked")])
  == some ⟨.prerequisite,.necessary,false,[],true,w "A",w "go",w "asked"⟩

theorem textAndFormula {s : Text} {c : Clause} {v : View} (h : forward s = some c)
    (m : v ∈ readings c) :
    withStyle (project (sortRule c v)) (code (style c)) = some (s,sortRule c v) :=
  (complete h m).2

/-- A shared first reading hides a different analysis of negation. -/
def negativeSubject : Clause :=
  ⟨⟨[],[],.no true,w "warden",.may,false,false,w "signal"⟩,false,.ifTrue,w "night falls"⟩

def negativeVerb (op : Modal.Operator) : Clause :=
  {negativeSubject with stem :=
    {negativeSubject.stem with binder := .each true, op := op, negative := true}}

#guard forward (w "No warden may signal if night falls.") == some negativeSubject
#guard (profiles negativeSubject).length == 4
#guard (profiles (negativeVerb .may)).length == 6
#guard (profiles negativeSubject).head? == (profiles (negativeVerb .shall)).head?
#guard canonical (profile negativeSubject (.rule .prohibition)) == some (negativeVerb .shall)
#guard canonical (profile negativeSubject (.rule .noPermission)) == some (negativeVerb .may)
#guard profiles negativeSubject != profiles (negativeVerb .shall)
#guard canonicalAll (profiles negativeSubject) == some negativeSubject
#guard canonicalAll (profiles (negativeVerb .may)) == some (negativeVerb .may)
#guard canonicalAll (profiles (notice .must)) == some (notice .shall)
#guard canonicalAll (profiles (application true)) == some (application false)
#guard (canonicalAll []).isNone
#guard checkAll (render negativeSubject) (profiles negativeSubject) == some negativeSubject
#guard (checkAll (render negativeSubject) (profiles (negativeVerb .shall))).isNone
#guard (checkAll (render negativeSubject) (profiles (negativeVerb .may))).isNone
#guard (checkAll (render negativeSubject) (profiles negativeSubject).reverse).isNone
#guard (checkAll (render negativeSubject) ((profiles negativeSubject).drop 1)).isNone
#guard (checkAll (render negativeSubject) (profiles negativeSubject ++ profiles negativeSubject)).isNone
#guard (checkAll (render negativeSubject) []).isNone
#guard (checkAll (render negativeSubject)
  ((profiles negativeSubject).map fun p => {p with who := w "chief"})).isNone
#guard (checkAll (w "This subsection shall not apply, if a permit issues.")
  (profiles (application true))).isNone
#guard (restoreAll (profiles negativeSubject) (style (negativeVerb .shall))).isNone
#guard (decodeAll (profiles negativeSubject) 216).isNone
#guard decodeAll (profiles negativeSubject) (code (style negativeSubject)) == some negativeSubject

theorem allReadings {s : Text} {c : Clause} (h : forward s = some c)
    (m : readings c ≠ []) :
    (collect (formulas c) >>= fun ps => decodeAll ps (code (style c))).map
      (fun d => (render d,formulas d)) = some (s,formulas c) :=
  completeAll h m

end IPFSLogic.Tests.RecoveryCases

#print axioms IPFSLogic.Tests.RecoveryCases.textAndFormula
#print axioms IPFSLogic.Tests.RecoveryCases.negativeSubject
#print axioms IPFSLogic.Tests.RecoveryCases.negativeVerb
#print axioms IPFSLogic.Tests.RecoveryCases.allReadings

namespace IPFSLogic.Tests.CitationCases
open USCode USCode.Surface USCode.TrailingCondition
open USCode.TrailingCondition.Cited USCode.TrailingCondition.Cited.ReferenceUse

private def source := w "Each clerk shall act under section 9(b)(2) of this title if rain falls."
private def other := w "The agent may act if section 9(b)(2) of this title applies."
private def idText := "/us/usc/t3/s9/b/2"
private def addr : Address := ⟨w "section",w "9",[w "b",w "2"]⟩
private def label := w "section 9(b)(2) of this title"
private def ref : Topic.Mark := .printed 27 56 label (w idText)
private def dst : Reference.Place := ⟨2,5⟩
private def entry : Topic.Row := ⟨"rev",idText,dst⟩

#guard (forward source).isNone
#guard (Cited.parse source).map sites == some [⟨.action,2,addr⟩]
#guard (Cited.parse other).map sites == some [⟨.test,0,addr⟩]
#guard (Cited.parse source >>= fun c => Cited.inverse (write c)) == some source
#guard (Cited.parse other >>= fun c => Cited.inverse (write c)) == some other
#guard (Cited.parse source >>= fun c => Cited.inverse (encode c)).isNone
#guard (Cited.parse source >>= fun c => TrailingCondition.inverse (write c)).isNone
#guard (Cited.parse (w "The clerk must file under subsection (d) unless paragraph (2) applies.")).map
  sites == some [⟨.action,2,⟨w "subsection",[],[w "d"]⟩⟩,⟨.test,0,⟨w "paragraph",[],[w "2"]⟩⟩]
#guard (Cited.parse (w "The clerk shall file if eligible.")).isNone
#guard (Cited.parse (w "The clerk shall file (later) if eligible.")).isNone
#guard (Cited.parse (w "The clerk shall file under section (a) if eligible.")).isNone
#guard (Cited.parse (w "The clerk shall file under section 9(a) (2) if eligible.")).isNone
#guard (Cited.parse (w "The clerk shall file under paragraph (a) if section 9(b) or (c) applies.")).isNone
#guard (address (w "paragraph") (w "9(a)")).isNone
#guard (address (w "paragraph") (w "(iI)")).isNone
#guard (address (w "paragraph") (w "()")).isNone
#guard (address (w "paragraph") (w "(a)(")).isNone
#guard (address (w "paragraph") (w "(1)(2)(3)(4)(5)(6)(7)(8)(9)")).isNone
#guard (address (w "section") (w "901(b)(2)(A)(i)")).isSome

private def answer (annotations : List Topic.Mark) (directory : List Topic.Row)
    (site : Site := ⟨.action,2,addr⟩) (title : Text := w "3") (s : Text := source) :
    Reference.Result :=
  match Cited.parse s with
  | none => .unsupported
  | some c =>
    let block : Block := ⟨"rev",⟨2,10⟩,w "3",s,annotations⟩
    lookup (Topic.directory directory) ⟨block,c,site,.sameTitle,title,idText⟩

#guard answer [ref] [entry] == .single dst
#guard answer [ref] [] == .absent
#guard answer [ref] [entry,entry] == .multiple dst dst []
#guard answer [ref] [{entry with edition := "after"}] == .absent
#guard answer [ref] [{entry with locator := "/us/usc/t3/s9/b"}] == .absent
#guard answer [ref] [entry] (title := w "4") == .unsupported
#guard answer [] [entry] == .unsupported
#guard answer [ref,ref] [entry] == .unsupported
#guard answer [.uncertain,ref] [entry] == .unsupported
#guard answer [.printed 28 56 label (w idText)] [entry] == .unsupported
#guard answer [ref,.printed 27 31 (w "sect") (w "other")] [entry] == .unsupported
#guard answer [ref] [entry] ⟨.test,2,addr⟩ == .unsupported
#guard answer [ref] [entry] ⟨.action,3,addr⟩ == .unsupported
#guard answer [ref] [entry] ⟨.action,2,{addr with steps := [w "b", w "1"]}⟩ == .unsupported
#guard answer [.printed 21 50 label (w idText)] [entry] ⟨.test,0,addr⟩ (s := other) == .single dst

theorem textSitesAndFormula {s : Text} {c : Clause} {v : View} (h : Cited.parse s = some c)
    (m : v ∈ readings c) :
    reconstruct (Recovery.project (sortRule c v)) (Recovery.code (Recovery.style c)) =
      some (s,sites c,sortRule c v) := (complete h m).2

end IPFSLogic.Tests.CitationCases

#print axioms IPFSLogic.Tests.CitationCases.textSitesAndFormula

namespace IPFSLogic.Tests.RelativeConditions
open USCode USCode.Surface USCode.TrailingCondition USCode.TrailingCondition.Cited
open USCode.TrailingCondition.Cited.LocalUse
open USCode.Sanction.Breach.Directory (Book Node Passage)

private def sec : Node := ⟨⟨7,12⟩,12,9,"section","42–1","/us/usc/t7/s42–1",true⟩
private def sub : Node := ⟨⟨7,16⟩,12,12,"subsection","c","/us/usc/t7/s42–1/c",true⟩
private def first : Node := ⟨⟨7,17⟩,12,16,"paragraph","1","/us/usc/t7/s42–1/c/1",true⟩
private def upper : Node := ⟨⟨7,18⟩,12,17,"subparagraph","A","/us/usc/t7/s42–1/c/1/A",true⟩
private def last : Node := ⟨⟨7,19⟩,12,16,"paragraph","2","/us/usc/t7/s42–1/c/2",true⟩
private def nodes := [sec,sub,first,upper,last]
private def wordsA := "Each clerk shall act under paragraph (1)(A) of this subsection if rain falls."
private def wordsB := "Each clerk shall act under paragraph (1)(A) if rain falls."
private def wordsC := "Each clerk shall act if paragraph (1)(A) of this subsection applies."
private def block : Passage := ⟨⟨⟨7,100⟩,"7",[12,16,19],.plain⟩,wordsA⟩
private def point : Site := ⟨.action,2,⟨w "paragraph",[],[w "1",w "A"]⟩⟩
private def expected : Target := ⟨.printed,sub,upper⟩

private def ask (mode : Policy) (text := wordsA) (table := nodes)
    (s := point) (leaf := 19) (v := "ed") (marks : List Topic.Mark := [])
    (extra : List Passage := []) (again : Option Record := none) : Option Record := do
  let page := {block with text}
  let book : Book := ⟨"ed",table,page :: extra⟩
  let input : ReferenceUse.Block := ⟨v,page.site.source,w "7",w text,marks⟩
  let a : Use := ⟨input,page,12,leaf,true,← Cited.parse input.source,s⟩
  let k ← match again with
    | some r => recheck book a mode r
    | none => LocalUse.lookup book a mode
  return a.record k

#guard (ask .explicit).map Record.result == some expected
#guard (ask .explicit wordsB).isNone
#guard (ask .explore wordsB).map Record.result == some {expected with basis := .hypothesis}
#guard (ask .explicit wordsC (s := {point with side := .test, index := 0})).map
  Record.result == some expected
#guard (ask .explore "Each clerk shall act under paragraph (1)(A) of such subsection if rain falls.").isNone
#guard (ask .explore "Each clerk shall act under paragraph (1)(A) of this section if rain falls.").isNone
#guard (ask .explicit (s := {point with index := 0})).isNone
#guard (ask .explicit (s := {point with value := {point.value with steps := [w "1"]}})).isNone
#guard (ask .explicit (v := "older")).isNone
#guard (ask .explicit (leaf := 17)).isNone
#guard (ask .explicit (extra := [block])).isNone
#guard (ask .explicit (table := upper :: nodes)).isNone
#guard (ask .explicit (table := {first with unflagged := false} :: nodes)).isNone
#guard (ask .explicit (table := [sec,sub,upper,last])).isNone
#guard (ask .explicit (table := [sec,sub,first,{upper with parent := 16},last])).isNone
#guard (ask .explicit (table := [sec,sub,first,upper,{last with parent := 17}])).isNone
#guard (ask .explicit (marks := [.uncertain])).isNone
#guard (ask .explicit (marks := [.printed 27 36 (w "paragraph") (w first.label)])).isNone
#guard (ask .explicit (marks := [.printed 0 4 (w "Each") (w sec.label)])).isSome
#guard (ask .explicit (again := ask .explicit)) == ask .explicit
#guard (ask .explore wordsB (again := ask .explicit)).isNone
#guard (ask .explicit (again := ask .explore wordsB)).isNone
#guard (ask .explicit (again := (ask .explicit).map (fun r => {r with edition := "old"}))).isNone

/-- Only the strict route contributes this edge to the diagnostic. -/
private def impacts (text : String) (seed : Nat) : Option Bool :=
  let edges := (ask .explicit text).toList.map fun r =>
    ReferencePaths.Link.mk 1 r.passage.site.source.ordinal r.result.target.place.ordinal
  Datalog.query (ReferencePaths.rules edges) [seed] 1 100

#guard impacts wordsA 18 == some true
#guard impacts wordsA 17 == some false
#guard impacts wordsB 18 == some false

theorem origin {b : Book} {a : Use} {k : Target} (h : LocalUse.lookup b a .explicit = some k) :
    k.basis = .printed ∧ Cited.inverse (Cited.write a.clause) = some a.block.source :=
  ⟨(explicit_scope h).1,(location h).2.2.1⟩

end IPFSLogic.Tests.RelativeConditions

#print axioms IPFSLogic.Tests.RelativeConditions.origin

namespace IPFSLogic.Tests.ConditionalFamily
open USCode USCode.Surface
open USCode.TrailingCondition (readings)
open USCode.TrailingCondition.Controlled.Names.Family

def question := w "The clerk may serve a notice only if the file is complete."
private def fields := w "_ bare _The_clerk may positive _serve_a_notice joined only_if _the_file_is_complete"
def argument := " ruleallowed_prerequisite necessary bare may positive joined _ _The_clerk _serve_a_notice _the_file_is_complete "
private def answer := application (w argument)
private def agreement := check question fields answer fields

#guard (family argument >>= invert) == some question
#guard agreement.isSome
#guard (agreement.map readings) == some [.rule .permission,.prerequisite]

theorem guardDirection : (family argument >>= invert) = some question := by
  exact (exact_term (c := ⟨⟨[],[],.named,w "The clerk",.may,false,false,
    w "serve a notice"⟩,false,.onlyIf,w "the file is complete"⟩)
    (arg := argument) (s := question) (x := fields) (z := fields) (by decide)).2

private def preserves (s : String) (n : Nat) : Bool :=
  let text := w s
  match lexical text, target text with
  | some x, some y => expand x == some text && inverse y == some text &&
    ((check text x y x).map fun c => (readings c).length) == some n
  | _, _ => false

#guard preserves "Each guard shall record all reports if the depot is open." 2
#guard preserves "Any steward may not keep a key unless the lock is open." 6
#guard preserves "The clerk may not keep a key only if the lock is open." 3
#guard preserves "No clerk shall publish a notice if the office opens." 6
#guard preserves "No clerk must retain a docket if the office closes." 4
#guard preserves "No clerk may register a notice unless the office closes." 4
#guard preserves "This section shall not apply if the file is missing." 1
#guard preserves "Under subsection (2), every clerk must record an entry, provided that the office opens." 2
#guard preserves "The Z–8 custodian must record the 47 reports if the office opens." 2

-- Even internally reversible alternative spellings, qualifiers and subjects
-- cannot replace the independent original or its reconstituted English.
private def substitute (s : String) :=
  match lexical (w s), target (w s) with
  | some x, some y =>
    inverse y == some (w s) && (check question fields y fields).isNone &&
    (check question x answer fields).isNone && (check question fields answer x).isNone
  | _, _ => false
#guard substitute "The clerk may serve a notice if the file is complete."
#guard substitute "The clerk may serve a notice, only if the file is complete."
#guard substitute "The clerk may serve a notice only if the file is incomplete."
#guard substitute "The clerk may not serve a notice only if the file is complete."
#guard substitute "Each clerk may serve a notice only if the file is complete."
#guard substitute "If authorized, the clerk may serve a notice only if the file is complete."
#guard substitute "The clerk may serve a report only if the file is complete."

#guard (analyze (w "family \" ruleallowed_prerequisite_prerequisite necessary bare may positive joined _ _The_clerk _serve_a_notice _the_file_is_complete \"")).isNone
#guard (analyze (w "family \" ruleallowed_prerequisite necessary bare may positive joined _ _The_clerk _serve_a_notice _the_file_is_complete \" junk")).isNone
#guard (analyze (w "family \" ruleallowed_prerequisite necessary bare may positive joined _ _The_clerk _serve_a_notice _the_file_is_complete \"\n#check main")).isNone


-- Citation sites belong to a facet. Neither changing a path component nor
-- moving the same address between action and test is a harmless edit.
private def actionSite := "The clerk shall file under subsection (a) if the seal breaks."
private def testSite := "The clerk shall file if the seal breaks under subsection (a)."
private def otherSite := "The clerk shall file under subsection (b) if the seal breaks."
#guard preserves actionSite 2
#guard preserves testSite 2
#guard preserves otherSite 2
#guard preserves "This section shall not apply if an order under paragraph (2) issues." 1
#guard preserves "Each clerk may file under section 81(a)(2) only if clause (ii) applies." 2
#guard preserves "No clerk may disclose under paragraph (1) unless a permit under subsection (b) exists." 4

private def crossed (a b : String) : Bool :=
  let s := w a
  let t := w b
  match lexical s, lexical t, target s, target t with
  | some x, some u, some y, some v =>
    inverse y == some s && inverse v == some t &&
    (check s x v x).isNone && (check s x y u).isNone && (check s u y x).isNone &&
    Ranking.select s x [⟨v,u⟩,⟨y,u⟩,⟨y,x⟩] == some 2
  | _, _, _, _ => false
#guard crossed actionSite testSite
#guard crossed actionSite otherSite
#guard crossed actionSite "The clerk shall file under paragraph (a) if the seal breaks."

private def noSlots (s : String) : Bool :=
  (lexical (w s)).isNone && (target (w s)).isNone
#guard noSlots "The clerk shall file under subsection (a)( if the seal breaks."
#guard noSlots "The clerk shall file under subsection (a) (b) if the seal breaks."
#guard noSlots "The clerk shall file under section (a) if the seal breaks."
#guard noSlots "The clerk shall file under paragraph (0) if the seal breaks."
#guard noSlots "The clerk shall file under subsection (a) if the seal breaks unless notice arrives."
#guard noSlots "The clerk shall file under subsection (a) if the seal breaks (usually)."

end IPFSLogic.Tests.ConditionalFamily

#print axioms IPFSLogic.Tests.ConditionalFamily.guardDirection

namespace IPFSLogic.Tests.NegativeBoundaries
open USCode USCode.Surface
open USCode.TrailingCondition.Controlled.Names.Family.Subject

def question := w "No inspector in the borough may issue a permit unless the clerk consents."
def boundary := w "No inspector in the borough"
def arg := " ruleforbidden_rulenoPermission_actforbidden_actnoPermission exception No may positive joined _ _inspector_in_the_borough _issue_a_permit _the_clerk_consents "
def code := application (w arg)
def expected : TrailingCondition.Clause :=
  ⟨⟨[],[],.no true,w "inspector in the borough",.may,false,false,
    w "issue a permit"⟩,false,.unless,w "the clerk consents"⟩

theorem recoverBound :
    ((assumingSubject arg >>= recover).map
      (fun c => (TrailingCondition.render c,span c,TrailingCondition.Cited.sites c))) =
    some (question,boundary,TrailingCondition.Cited.sites expected) :=
  (exact_term (c := expected) (arg := arg) (s := question) (boundary := boundary) (by decide +kernel)).2

#guard target question boundary == some code
#guard (check question boundary code).isSome
#guard (check question (w "No inspector") code).isNone
#guard (check (w "No inspector in the county may issue a permit unless the clerk consents.")
  (w "No inspector in the county") code).isNone
#guard (check (w "No inspector in the borough may issue a permit if the clerk consents.")
  boundary code).isNone
#guard (check (w "No inspector in the borough shall issue a permit unless the clerk consents.")
  boundary code).isNone
#guard (inverse (application (w " ruleforbidden_rulenoPermission exception No may positive joined _ _inspector_in_the_borough _issue_a_permit _the_clerk_consents "))).isNone
#guard (inverse (application (w " actforbidden_actnoPermission_ruleforbidden_rulenoPermission exception No may positive joined _ _inspector_in_the_borough _issue_a_permit _the_clerk_consents "))).isNone
#guard (inverse (application (w " rulenoDuty_rulenoPermission_actforbidden_actnoPermission exception No may positive joined _ _inspector_in_the_borough _issue_a_permit _the_clerk_consents "))).isNone
#guard (target (w "No buyer under subsection (a) shall receive a permit under paragraph (3) if notice arrives.")
  (w "No buyer under subsection (a)") >>= inverse) ==
    some (w "No buyer under subsection (a) shall receive a permit under paragraph (3) if notice arrives.")
end IPFSLogic.Tests.NegativeBoundaries

#print axioms IPFSLogic.Tests.NegativeBoundaries.recoverBound

namespace IPFSLogic.Tests.PrintedSubjects
open USCode USCode.Surface
open USCode.TrailingCondition.Controlled.Names.Family.Subject.Raised

#guard Script.valid (w "é 1 + 1") [⟨.sup,2,3,3,4,[49]⟩,⟨.htmlSub,6,7,7,8,[49]⟩]
#guard !(Script.valid (w "é 1 + 1") [⟨.sup,2,3,7,8,[49]⟩])
#guard !(Script.valid (w "é 1 + 1") [⟨.sup,6,7,7,8,[49]⟩,⟨.htmlSub,2,3,3,4,[49]⟩])
#guard Script.valid (w "é") [⟨.sub,1,1,2,2,[]⟩]
#guard !(Script.valid (w "é") [⟨.sub,1,1,1,1,[]⟩])
#guard !(Script.valid [192,129] [⟨.sub,0,1,0,2,[192,129]⟩])
#guard !(Script.valid (w "abc") [⟨.sub,0,2,0,2,w "ab"⟩,⟨.sup,1,2,1,2,[98]⟩])
#guard !(Script.valid (w "abc") [⟨.sup,3,4,3,4,[100]⟩])

def question := w "No inspector in the borough 12 may issue a permit unless the clerk consents."
def boundary := w "No inspector in the borough 12"
def raised : Script.Site := ⟨.sup,28,30,28,30,w "12"⟩
def arg := " ruleforbidden_rulenoPermission_actforbidden_actnoPermission exception No may positive joined _ _inspector_in_the_borough_12 _issue_a_permit _the_clerk_consents "
def code := application (w arg)
def expected : TrailingCondition.Clause :=
  ⟨⟨[],[],.no true,w "inspector in the borough 12",.may,false,false,
    w "issue a permit"⟩,false,.unless,w "the clerk consents"⟩

theorem recoverMarked :
    ((assumingSuperscript arg >>= recover).map
      (fun c => (TrailingCondition.render c,TrailingCondition.Controlled.Names.Family.Subject.span c,
        site c,TrailingCondition.Cited.sites c))) =
    some (question,boundary,raised,TrailingCondition.Cited.sites expected) :=
  (exact_term (c := expected) (arg := arg) (s := question) (boundary := boundary)
    (mark := raised) (by decide +kernel)).2

#guard target question boundary raised == some code
#guard (check question boundary raised code).isSome
#guard inverse code == some (question,raised)
#guard (check question boundary {raised with tag := .htmlSup} code).isNone
#guard (check question boundary {raised with tag := .sub} code).isNone
#guard (check question boundary {raised with byteEnd := 29} code).isNone
#guard (check question boundary {raised with charStart := 27} code).isNone
#guard (check question boundary {raised with label := w "21"} code).isNone
#guard (check question (w "No inspector in the borough") raised code).isNone
#guard (target (w "No inspector in the borough 01 may issue a permit unless the clerk consents.")
  (w "No inspector in the borough 01") {raised with label := w "01"}).isNone
#guard (target (w "No inspector in the borough 12 may not issue a permit unless notice arrives.")
  boundary raised).isNone
#guard (target (w "No inspector in the borough 12 may issue a permit only if notice arrives.")
  boundary raised).isNone
#guard (TrailingCondition.Controlled.Names.Family.Subject.target question boundary).isNone
#guard (TrailingCondition.Controlled.Names.Family.Subject.inverse code).isNone
#guard (inverse NegativeBoundaries.code).isNone
end IPFSLogic.Tests.PrintedSubjects

#print axioms IPFSLogic.Tests.PrintedSubjects.recoverMarked

namespace IPFSLogic.Tests.TemporalEnd
open USCode USCode.Surface USCode.TrailingCondition.Until
def duty := w "Each clerk shall not file until the board acts."
def funds := w "Such sums shall remain available until expended."
def cited := w "The clerk may retain notice under section 9(b), until paragraph (2) expires."
def stop : Period := ⟨⟨[],[],.each true,w "clerk",.shall,true,false,w "file"⟩,
  false,w "the board acts"⟩
def cash : Period := ⟨⟨[],[],.named,w "Such sums",.shall,false,false,w "remain available"⟩,
  false,w "expended"⟩
def ref : Period := ⟨⟨[],[],.named,w "The clerk",.may,false,false,
  w "retain notice under section 9(b)"⟩,true,w "paragraph (2) expires"⟩

#guard parse duty == some stop
#guard parse funds == some cash
#guard parse cited == some ref
#guard (readings stop).length == 16
#guard (readings cash).length == 12
#guard (readings ref).length == 8
#guard (sites ref) ==
  [⟨.action,3,⟨w "section",w "9",[w "b"]⟩⟩,⟨.test,0,⟨w "paragraph",[],[w "2"]⟩⟩]
#guard inverse (write ref) == some cited
#guard inverse (write cash) == some funds
#guard check duty (write stop) == some stop
#guard check funds (write cash) == some cash
#guard (check duty (write {stop with endpoint := w "the clerk acts"})).isNone
#guard (check duty (write {stop with stem := {stop.stem with negative := false}})).isNone
#guard (check duty (write {stop with stem := {stop.stem with actor := w "chair"}})).isNone
#guard (check duty (write {stop with stem := {stop.stem with binder := .named}})).isNone
#guard (check cited (write {ref with comma := false})).isNone
#guard (check cited (write {ref with endpoint := w "paragraph (3) expires"})).isNone
#guard (read (w "TU1\tconduct.allowed.requiredEnd.before\t0\texpended\t" ++
  Modal.encode cash.stem)).isNone
#guard (read (write cash ++ [9])).isNone
#guard (read (Modal.encode cash.original)).isNone
#guard (TrailingCondition.forward duty).isNone
#guard (TrailingCondition.Cited.parse cited).isNone
#guard (parse (w "Each clerk shall not file until.")).isNone
#guard (parse (w "Each clerk shall not until the board acts.")).isNone
#guard (parse (w "Each clerk shall wait until the board acts until all agree.")).isNone
#guard (parse (w "Each clerk shall wait until notice unless the board acts.")).isNone
#guard (parse (w "Each clerk shall not file if open until the board acts.")).isNone
#guard (parse (w "Not until morning, each clerk shall wait until the board acts.")).isNone
#guard (parse (w "Each clerk shall not file until the board and.")).isNone
#guard (parse (w "Each clerk shall not file until paragraph (0) expires.")).isNone
#guard (parse (w "Each clerk shall not file until the board acts (late).")).isNone
#guard (parse (w "Each clerk may wait only until the board acts.")).isNone
#guard (parse (w "Each clerk may wait until not all agree.")).isNone

open ReadingIndex
def doc : StatuteIndex.Source := ⟨"fixture","local",duty ++ [32] ++ duty⟩
def place : Passage.Place := ⟨doc.edition,doc.physical,0,duty.length⟩
def other : Passage.Place := ⟨doc.edition,doc.physical,duty.length+1,doc.material.length⟩
def chosen : Entry := ⟨place,⟨stop,⟨⟨.optional,.before⟩,.rule .prohibition⟩⟩⟩
def records := book doc place duty (write stop)
#guard records.length == 16
#guard select records [chosen] chosen
#guard !select records [] chosen
#guard !select records [{chosen with source := other}] chosen
#guard !select records [⟨place,⟨stop,⟨⟨.optional,.through⟩,.rule .prohibition⟩⟩⟩] chosen
#guard !select records [⟨place,⟨stop,⟨⟨.required,.before⟩,.rule .prohibition⟩⟩⟩] chosen
#guard !select records [⟨place,⟨stop,⟨⟨.optional,.before⟩,.conduct .prohibition⟩⟩⟩] chosen
#guard (book doc other duty (write stop)).length == 16
#guard (book doc {place with firstByte := 1} duty (write stop)).isEmpty
#guard (book doc {place with edition := "old"} duty (write stop)).isEmpty
#guard (book doc place duty (write cash)).isEmpty
end IPFSLogic.Tests.TemporalEnd

/- Same source, same permission and first action. Only the placement of
   'until' changes. The stopping event is at 1 or 2 in each history. -/
namespace IPFSLogic.Tests.TemporalEnd
open USCode USCode.TrailingCondition.Until TDFOL

def exampleLaw : Status.Reading Bool where
  domain := fun _ => Unit
  referent := fun _ => ()
  applicable := fun _ _ _ => True
  inClass := fun _ _ _ _ => True
  statusOf := fun _ _ _ _ _ => False
  acts := fun _ _ _ n => n = 0
  fiscalWording := fun _ _ _ _ => False
  ideal := fun _ _ w => w = true

def clock (quick : Bool) : Evaluation Bool where
  law := exampleLaw
  reaches := fun _ _ w n => if w == quick then n = 1 else n = 2
  available := fun _ _ _ _ => False

def asRule : Reading := ⟨⟨.required,.before⟩,.rule .permission⟩
def asConduct : Reading := ⟨⟨.required,.before⟩,.conduct .permission⟩

theorem bothReadings : parse cited = some ref ∧ asRule ∈ readings ref ∧
    asConduct ∈ readings ref :=
  ⟨by decide +kernel,.tail _ (.tail _ (.head _)),
    .tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.tail _ (.head _))))))⟩

theorem onlyRule :
    holds (model (clock false)) empty (statement ref asRule) false 0 ∧
    ¬ holds (model (clock false)) empty (statement ref asConduct) false 0 := by
  constructor
  · apply (toSorted _ _ _ _ _).mpr
    intro _
    exact ⟨1, Nat.zero_le 1, rfl, fun l _ lt => ⟨true,rfl,Nat.eq_zero_of_le_zero
      (Nat.le_of_lt_succ lt)⟩⟩
  · intro h
    obtain ⟨w,ideal,n,_,endAt,steps⟩ := (toSorted _ _ _ _ _).mp h trivial
    have eq : w = true := ideal
    subst w
    have two : n = 2 := endAt
    subst n
    have bad : 1 = 0 := steps 1 (Nat.zero_le 1) (Nat.lt_succ_self 1)
    cases bad

theorem onlyConduct :
    holds (model (clock true)) empty (statement ref asConduct) false 0 ∧
    ¬ holds (model (clock true)) empty (statement ref asRule) false 0 := by
  constructor
  · apply (toSorted _ _ _ _ _).mpr
    intro _
    exact ⟨true,rfl,1,Nat.zero_le 1,rfl,fun _ _ lt =>
      Nat.eq_zero_of_le_zero (Nat.le_of_lt_succ lt)⟩
  · intro h
    obtain ⟨n,_,endAt,steps⟩ := (toSorted _ _ _ _ _).mp h trivial
    have two : n = 2 := endAt
    subst n
    obtain ⟨_,_,act⟩ := steps 1 (Nat.zero_le 1) (Nat.lt_succ_self 1)
    have bad : 1 = 0 := act
    cases bad
end IPFSLogic.Tests.TemporalEnd

#print axioms IPFSLogic.Tests.TemporalEnd.bothReadings
#print axioms IPFSLogic.Tests.TemporalEnd.onlyRule
#print axioms IPFSLogic.Tests.TemporalEnd.onlyConduct

namespace IPFSLogic.Tests.TemporalEnd
open USCode USCode.Surface USCode.TrailingCondition.Until

def follow (p : Period) : Bool :=
  (readings p).all fun v =>
    let f := statement p v
    reconstruct (project f) (spelling p) == some p &&
      compareStatement f (spelling p) == some p

def sustained : Reading := ⟨⟨.required,.through⟩,.conduct .prohibition⟩
def absent : Reading := ⟨sustained.interval,.conduct .requiredOmission⟩
def halt := project (statement stop sustained)
def late : Period := {stop with endpoint := w "the clerk acts"}
def deny : Period := {stop with stem := {stop.stem with op := .may}}
def alteredCash := {cash with stem := {cash.stem with op := .must}}
def state : Reading := ⟨⟨.optional,.before⟩,.availability⟩

#guard follow cash && follow ref && follow stop
#guard parse (render deny) == some deny
#guard halt == project (statement stop absent)
#guard alternatives stop halt == [sustained,absent]
#guard alternatives deny halt == [sustained]
#guard (project (statement stop ⟨sustained.interval,.rule .prohibition⟩)) !=
  project (statement stop ⟨sustained.interval,.rule .requiredOmission⟩)
#guard project (statement late sustained) != halt
#guard (reconstruct halt 256).isNone
#guard (reconstruct halt (spelling stop + 1)).isNone
#guard (reconstruct .other (spelling stop)).isNone
#guard project (statement cash state) == project (statement alteredCash state)
#guard reconstruct (project (statement alteredCash state)) (spelling cash) == some cash
#guard (compareStatement (statement alteredCash state) (spelling cash)).isNone
#guard ((normalize (projections stop)).map projections) == some (projections stop)
#guard ((normalize (projections ref)).map projections) == some (projections ref)
#guard ((normalize (projections cash)).map projections) == some (projections cash)
#guard (replay (projections stop).reverse (spelling stop)).isNone
#guard (replay ((projections stop).dropLast ++ [(projections stop).headD .other]) (spelling stop)).isNone
#guard (replay (projections cash).dropLast (spelling cash)).isNone
#guard (normalize []).isNone

end IPFSLogic.Tests.TemporalEnd

namespace IPFSLogic.Tests.TemporalEnd
open USCode USCode.Surface USCode.TrailingCondition.Until TDFOL

def straight : Period := { ref with comma := false }
def punctuated : Period := { cash with comma := true }
def atStart : Reading := ⟨⟨.required,.before⟩,.availability⟩

/-- Countermodels keep every ordinary predicate fixed. Just the
    key used to look up the end or the state changes. -/
def endByKey : Evaluation Bool where
  law := exampleLaw
  reaches := fun p _ _ n => if p.comma then n = 1 else n = 2
  available := fun _ _ _ _ => False

def stateByKey : Evaluation Bool where
  law := exampleLaw
  reaches := fun _ _ _ n => n = 1
  available := fun p _ _ _ => p.comma = false

theorem endContrast :
    parse (render straight) = some straight ∧
    projections ref = projections straight ∧
    holds (model endByKey) empty (statement ref asRule) false 0 ∧
    ¬holds (model endByKey) empty (statement straight asRule) false 0 := by
  refine ⟨by decide +kernel,rfl,?_,?_⟩
  · apply (toSorted _ _ _ _ _).mpr
    intro _
    exact ⟨1,Nat.zero_le 1,rfl,fun j _ lt =>
      ⟨true,rfl,Nat.eq_zero_of_le_zero (Nat.le_of_lt_succ lt)⟩⟩
  · intro ok
    obtain ⟨n,_,ends,steps⟩ := (toSorted _ _ _ _ _).mp ok trivial
    have eq : n = 2 := ends
    subst n
    obtain ⟨_,_,bad⟩ := steps 1 (Nat.zero_le 1) (Nat.lt_succ_self 1)
    exact Nat.noConfusion (show 1 = 0 from bad)

theorem stateContrast :
    parse (render punctuated) = some punctuated ∧
    projections cash = projections punctuated ∧
    holds (model stateByKey) empty (statement cash atStart) false 0 ∧
    ¬holds (model stateByKey) empty (statement punctuated atStart) false 0 := by
  refine ⟨by decide +kernel,rfl,?_,?_⟩
  · apply (toSorted _ _ _ _ _).mpr
    intro _
    exact ⟨1,Nat.zero_le 1,rfl,fun _ _ _ => rfl⟩
  · intro ok
    obtain ⟨n,_,ends,steps⟩ := (toSorted _ _ _ _ _).mp ok trivial
    have eq : n = 1 := ends
    subst n
    have bad : true = false := steps 0 (Nat.zero_le _) (Nat.lt_succ_self 0)
    cases bad


theorem endRestored :
    holds (model (reconnect endByKey ref straight)) empty (statement straight asRule) false 0 :=
  (reconnected_projection (p := ref) (q := straight) (v := asRule) (u := asRule) endByKey rfl false 0).mp
    endContrast.2.2.1

theorem stateRestored :
    ¬holds (model (reconnect stateByKey punctuated cash)) empty (statement cash atStart) false 0 :=
  fun ok => stateContrast.2.2.2
    ((reconnected_projection (p := punctuated) (q := cash) (v := atStart) (u := atStart)
      stateByKey rfl false 0).mpr ok)

#guard render ref != render straight
#guard render cash != render punctuated
#guard parse (render ref) == some ref && parse (render cash) == some cash
#guard (readings ref)[2]? == some asRule && (readings straight)[2]? == some asRule
#guard (readings cash)[10]? == some atStart && (readings punctuated)[10]? == some atStart
#guard normalize (projections ref) == some straight
#guard normalize (projections punctuated) == some cash

end IPFSLogic.Tests.TemporalEnd

#print axioms IPFSLogic.Tests.TemporalEnd.endContrast
#print axioms IPFSLogic.Tests.TemporalEnd.stateContrast

#print axioms IPFSLogic.Tests.TemporalEnd.endRestored
#print axioms IPFSLogic.Tests.TemporalEnd.stateRestored

namespace IPFSLogic.Tests.TemporalEnd
open USCode USCode.Surface USCode.TrailingCondition.Until
open USCode.TrailingCondition.Controlled.Names.Family

private def four := "optionalBefore_optionalThrough_requiredBefore_requiredThrough"
private def full := "rulerequired_conductrequired_stateavailable"
private def spell := " bare shall positive joined _ _Such_sums _remain_available _expended "
private def wordsIn := w "_ bare _Such_sums shall positive _remain_available joined until _expended"
private def arg (a b : String) := " " ++ a ++ " " ++ b ++ spell
private def attempt (a b : String) := Stop.application (w (arg a b))

#guard Stop.slots cash == wordsIn
#guard Stop.term cash == attempt full four
#guard Stop.lexical funds == some wordsIn
#guard Stop.expand wordsIn == some funds
#guard Stop.target funds == some (attempt full four)
#guard Stop.inverse (attempt full four) == some funds
#guard ((stopping (arg full four)).map fun r => r.1.length) == some 12
#guard (stopping (arg full four) >>= Stop.invert) == some funds
#guard (stopping (arg "rulerequired_conductrequired" four)).isNone
#guard (stopping (arg full "optionalBefore_optionalThrough_requiredBefore")).isNone
#guard (stopping (arg full "optionalBefore_optionalThrough_requiredThrough_requiredBefore")).isNone
#guard (stopping (arg (full ++ "_stateavailable") four)).isNone
#guard (stopping (arg full four ++ " ")).isNone
#guard (Stop.analyze (Stop.term cash ++ w " junk")).isNone
#guard (Stop.readSlots (wordsIn ++ [32])).isNone
#guard (Stop.readSlots (w "_ bare _Such_sums shall positive _remain_available joined unless _expended")).isNone
#guard (Stop.inverse (write cash)).isNone
#guard (Stop.readSlots (Stop.term cash)).isNone
#guard (Stop.lexical (w "Each clerk shall wait if the board acts.")).isNone
#guard (Stop.target (w "Each clerk shall wait until notice unless the board acts.")).isNone
#guard (Stop.inverse (Stop.term ref)) == some cited
#guard (Stop.inverse (Stop.term stop)) == some duty
#guard (Stop.check duty (Stop.slots stop) (Stop.term stop) (Stop.slots stop)) == some stop
#guard (Stop.check funds wordsIn (attempt full four) wordsIn) == some cash
#guard (Stop.check cited (Stop.slots ref) (Stop.term ref) (Stop.slots ref)) == some ref
#guard (Stop.check cited (Stop.slots ref) (Stop.term {ref with comma := false}) (Stop.slots ref)).isNone
#guard (Stop.check cited (Stop.slots ref) (Stop.term ref)
  (Stop.slots {ref with endpoint := w "paragraph (3) expires"})).isNone
#guard (Stop.check duty (Stop.slots {stop with stem := {stop.stem with negative := false}})
  (Stop.term stop) (Stop.slots stop)).isNone

-- Authored training fixture for the length objective, with a fictitious binding.
private def paidRow : Feedback.Cycle :=
  ⟨w "probe", funds, wordsIn, attempt full four, wordsIn, Feedback.Reduction.kernel.helper⟩

private def quotes (row : Feedback.Cycle) := Feedback.Reduction.kernel.spellings row.program

private def missingScope : Feedback.Cycle :=
  { paidRow with program := attempt "rulerequired_conductrequired" four }

#guard Stop.award true paidRow paidRow none (quotes paidRow) ==
  some (Feedback.Reduction.kernel.prices false paidRow.program)
#guard Stop.award true paidRow paidRow (some paidRow) (quotes paidRow) ==
  some (Feedback.Reduction.kernel.prices true paidRow.program)
#guard (Stop.award false paidRow paidRow none (quotes paidRow)).isNone
#guard (Stop.award true paidRow paidRow (some { paidRow with binding := w "other" }) (quotes paidRow)).isNone
#guard (Stop.award true paidRow { paidRow with returned := Stop.slots ref } none (quotes paidRow)).isNone
#guard (Stop.award true paidRow paidRow none (quotes paidRow).reverse).isNone
#guard (Stop.award true missingScope missingScope (some missingScope) (quotes missingScope)).isNone
#guard (Feedback.Reduction.kernel.award true paidRow paidRow none (quotes paidRow)).isNone

private def cashTerms := (Stop.translation cash).1
private def changedKey := (Stop.translation {cash with comma := true}).1
#guard (Stop.recover (cashTerms.drop 1, spelling cash)).isNone
#guard (Stop.recover (cashTerms.reverse, spelling cash)).isNone
#guard (Stop.recover (cashTerms ++ cashTerms, spelling cash)).isNone
#guard (Stop.recover (cashTerms, 256)).isNone
#guard (cashTerms.map project) == (changedKey.map project)
#guard (Stop.recover (cashTerms.take 11 ++ changedKey.drop 11, spelling cash)).isNone
#guard (Stop.recover (changedKey, spelling cash)).isNone
end IPFSLogic.Tests.TemporalEnd
end VerifyModal

section VerifyPointer
/- Synthetic local controls. No corpus, model, files or plugins. -/
set_option autoImplicit false
set_option maxRecDepth 8192
set_option maxHeartbeats 800000
namespace IPFSLogic.Tests.PointerCases
open USCode USCode.Pointer USCode.Surface USCode.Feedback USCode.Choice

def permission : Status.Clause :=
  ⟨w "When active, ", w "the board", false, true, .affirmed, false,
    .authorizesDirects, w "record Δ under § 1"⟩

def src := w "When active, the board is hereby authorized and directed to record Δ under § 1."
def header : Reference := ⟨8,w "test",w "(a) ",src,Status.encode permission,w "proof8"⟩
def a : Move := ⟨12,[13,22,59]⟩

#guard passiveMove .toTerm permission == a
#guard draft .toTerm src a == some header.wire
#guard validate .toTerm src a == some header.wire
#guard validate .toWords header.wire ⟨12,[]⟩ == some src
#guard (draft .toWords header.wire ⟨13,[]⟩).isSome
#guard validate .toWords header.wire ⟨13,[]⟩ == none
#guard validate .toWords header.wire ⟨12,[0]⟩ == none
#guard validate .toTerm src ⟨12,[13,22]⟩ == none
#guard validate .toTerm src ⟨12,[13,22,59,59]⟩ == none
#guard validate .toTerm src ⟨12,[13,22,60]⟩ == none
#guard validate .toTerm src ⟨12,[12,22,59]⟩ == none
#guard validate .toTerm src ⟨12,[14,22,59]⟩ == none
#guard validate .toTerm src ⟨12,[13,21,59]⟩ == none
#guard validate .toTerm src ⟨12,[13,22,5000]⟩ == none
#guard validate .toTerm src ⟨80,a.cuts⟩ == none
#guard validate .toTerm src ⟨13,a.cuts⟩ == none
#guard validate .toTerm src.dropLast a == none
#guard validate .toTerm (src ++ [32]) a == none
#guard validate .toTerm (List.replicate 4225 97) a == none
-- The last field contains the untrimmed complement. Appending a space
-- changes the sentence before its final period and breaks this exact pair.
#guard validate .toWords (header.wire ++ [32]) ⟨12,[]⟩ == some (src.dropLast ++ [32,46])
#guard (statusExample {header with wire := header.wire ++ [32]}).isNone
#guard validate .toWords (header.wire ++ [9]) ⟨12,[]⟩ == none

def denial := w "No applicant is prohibited from filing."
#guard (validate .toTerm denial ⟨54,[0,12,31]⟩).isSome
#guard validate .toTerm denial ⟨52,[0,12,31]⟩ == none
#guard validate .toTerm denial ⟨55,[0,12,31]⟩ == none

def c := Predication.statedAs [] (w "Some ") (w "reports") (w " are ") (w "not ")
  [] (w "public") [46] .someOut
def o := w "Some reports are not public."
def j : Move := ⟨83,[0,5,12,17,21,21,27]⟩
def b : Reference := ⟨17,w "example",[],o,Predication.encode c,w "proof17"⟩

#guard classMove .toTerm c == j
#guard classMove .toWords c == (⟨83,[]⟩ : Move)
#guard validate .toTerm o j == some b.wire
#guard validate .toWords b.wire ⟨83,[]⟩ == some o
#guard validate .toWords b.wire ⟨82,[]⟩ == none
#guard validate .toWords b.wire ⟨94,[]⟩ == none
#guard validate .toTerm o ⟨86,j.cuts⟩ == none
#guard (draft .toTerm o ⟨82,j.cuts⟩).isSome
#guard validate .toTerm o ⟨82,j.cuts⟩ == none
#guard validate .toTerm o ⟨83,[0,5,12,17,21,27]⟩ == none
#guard validate .toTerm o ⟨83,[0,5,12,17,21,20,27]⟩ == none
#guard validate .toTerm o ⟨83,[0,4,12,17,21,21,27]⟩ == none
#guard validate .toTerm o ⟨83,[0,5,12,17,21,21,99]⟩ == none
#guard (validate .toTerm (w "The filing is complete.") ⟨84,[0,4,10,14,14,14,22]⟩).isSome

def exampleScore (dir : Direction) (m : Move) (fmt : Form) :=
  (statusExample header).map (fun t => realized t dir m fmt)

#guard (statusExample header).isSome
#guard (statusExample {header with wire := b.wire}).isNone
#guard (statusExample {header with evidence := []}).isNone
#guard (classExample b).isSome
#guard (classExample {b with source := []}).isNone
#guard (classExample header).isNone
#guard (statusExample b).isNone
#guard exampleScore .toTerm a .direct == some 1024
#guard exampleScore .toWords ⟨12,[]⟩ .direct == some 1024
#guard exampleScore .toTerm a .missingProof == some 0
#guard exampleScore .toTerm a .omitted == some 0
#guard exampleScore .toTerm a .otherPosition == some 0
#guard exampleScore .toTerm ⟨12,[13,22,60]⟩ .direct == some 0
#guard exampleScore .toTerm ⟨13,a.cuts⟩ .direct == some 0
#guard exampleScore .toTerm a .repeatedProof == some 1017
#guard exampleScore .toTerm a .repeatedClause == some (1024-(header.wire.length+1))

theorem paidWhole {d : Codec} {t : Exercise d} {dir : Direction} {m : Move} {f : Form}
    (h : 0 < realized t dir m f) :
    m = t.label dir ∧ (attempt t.checked.row f).answer = t.checked.row := by
  rw [factored] at h
  exact ⟨mustMatch h,paidProvenance h⟩

end IPFSLogic.Tests.PointerCases

#print axioms IPFSLogic.Tests.PointerCases.paidWhole
end VerifyPointer

section VerifyTemporalNorm

set_option autoImplicit false
namespace IPFSLogic.Tests.TemporalNorm
open IPFSLogic.TemporalNorm

def identity : Access Bool := fun w _ v => v = w
def answer : Claim Bool := fun v t => (if v then 7 else 3) ≤ t

theorem persists : Entails answer (nextAt answer) :=
  fun _ _ p => Nat.le.step p

theorem all_by_seven : duty openFrame answer false 7 := by
  apply by_deadline (t := 0) (Nat.zero_le _) distinct_times.2.1 persists
  intro v _
  cases v with
  | false => exact ⟨3,Nat.zero_le _,by decide,Nat.le_refl 3⟩
  | true => exact ⟨7,Nat.zero_le _,Nat.le_refl 7,Nat.le_refl 7⟩

theorem too_early : ¬duty openFrame answer false 6 := by
  intro h
  exact Nat.lt_irrefl 7 (Nat.lt_of_le_of_lt (h true True.intro) (Nat.lt_succ_self 6))

theorem same_history (p : Claim Bool) :
    Entails (duty identity (eventually p)) (eventually (duty identity p)) :=
  eventually_obligatory (r := identity) (fun w _ => ⟨w,rfl⟩)
    (fun _ _ _ _ x y => Eq.trans x (Eq.symm y)) (fun _ _ _ _ _ e => e) p

theorem changing_defeats_both : ¬contracts rotating ∧ ¬expands rotating :=
  ⟨fun h => changing_ideals.2.2.2.1
      (standing h _ false 0 changing_ideals.2.2.1),
   fun h => changing_ideals.2.2.2.2.2
      (permission_stays h _ false 0 changing_ideals.2.2.2.2.1)⟩

theorem shared_time_missing : ¬agreed openFrame punctual false 0 :=
  fun h => distinct_times.2.2.2.2.2 (agreed_sufficient distinct_times.2.1 punctual false 0 h)

end IPFSLogic.Tests.TemporalNorm

#print axioms IPFSLogic.Tests.TemporalNorm.persists
#print axioms IPFSLogic.Tests.TemporalNorm.all_by_seven
#print axioms IPFSLogic.Tests.TemporalNorm.too_early
#print axioms IPFSLogic.Tests.TemporalNorm.same_history
#print axioms IPFSLogic.Tests.TemporalNorm.changing_defeats_both
#print axioms IPFSLogic.Tests.TemporalNorm.shared_time_missing
end VerifyTemporalNorm

section VerifyMotivation

/- Countermodels exercise the differences between local and uniform
   implication, commitment and necessity, update and replacement. -/
set_option autoImplicit false
namespace IPFSLogic.Tests.Motivation
open DCEC IPFSLogic.Motivation

def both : Access Bool := fun _ _ _ => True

def choices : Mind Bool Unit := { misleading with alternatives := fun _ _ => both }

def choice (a : Bool) : Claim Bool := fun w _ => w = a

def finish := disj (choice false) (choice true)

theorem common_frame : Attitudes.S5 both :=
  ⟨⟨fun _ _ => True.intro,fun _ _ _ _ _ _ => True.intro⟩,
    fun _ _ _ _ => True.intro⟩

theorem either_means :
    intends choices () finish false 0 ∧
    ∀ a, believes choices () (impl (choice a) finish) false 0 ∧
      diamond both (choice a) false 0 ∧ ¬intends choices () (choice a) false 0 := by
  have total : Valid finish := by
    intro v _
    cases v
    · exact Or.inl rfl
    · exact Or.inr rfl
  refine ⟨fun v _ => total v 0, fun a =>
    ⟨fun v _ _ => total v 0,⟨a,True.intro,rfl⟩,?_⟩⟩
  intro h
  exact Bool.false_ne_true ((h false True.intro).trans (h true True.intro).symm)

theorem local_is_insufficient :
    let act : Claim Bool := fun _ _ => True
    knows choices () act true 0 ∧ impl act (choice true) true 0 ∧
      ¬knows choices () (choice true) true 0 :=
  ⟨fun _ _ => True.intro,fun _ => rfl, fun h => Bool.false_ne_true (h false True.intro)⟩

theorem old : believes misleading () (choice true) false 0 := fun _ h => h

theorem no_survivor :
    believes (Attitudes.observe misleading (neg (choice true))) () (fun _ _ => False) false 0 :=
  (empty_update old).2 _

def corrected := revise misleading () 0 both (neg (choice true))

theorem revision_changes_only_target :
    believes corrected () (neg (choice true)) false 0 ∧
      ¬believes corrected () (choice true) false 0 ∧
    believes corrected () (choice true) false 1 ∧
    knows corrected () (choice false) false 0 := by
  have c := consistent_revision (incoming := both) old ⟨false,True.intro,Bool.false_ne_true⟩
  refine ⟨c.1,c.2.1,?_,fun _ h => h⟩
  intro v e
  change (revise misleading () 0 both (neg (choice true))).alternatives .belief () false 1 v at e
  rw [revision_elsewhere _ _ (fun h => Nat.noConfusion h.2)] at e
  exact e

def distinct : Mind Bool Bool where
  alternatives := fun _ a _ _ v => v = a
  ideal := fun a _ _ v => v = a
  position := fun _ _ _ _ _ => False

theorem no_splicing :
    believes distinct false (choice false) true 0 ∧
    believes distinct true (choice true) true 0 ∧
    ¬believes distinct false (conj (choice false) (choice true)) true 0 :=
  ⟨fun _ e => e,fun _ e => e,fun h => Bool.false_ne_true (h false rfl).2⟩

end IPFSLogic.Tests.Motivation

#print axioms IPFSLogic.Tests.Motivation.common_frame
#print axioms IPFSLogic.Tests.Motivation.either_means
#print axioms IPFSLogic.Tests.Motivation.local_is_insufficient
#print axioms IPFSLogic.Tests.Motivation.old
#print axioms IPFSLogic.Tests.Motivation.no_survivor
#print axioms IPFSLogic.Tests.Motivation.revision_changes_only_target
#print axioms IPFSLogic.Tests.Motivation.no_splicing
end VerifyMotivation

section VerifyTemporalRules

set_option autoImplicit false
namespace IPFSLogic.Tests.TemporalRules
open IPFSLogic.TemporalRules

def good (i : Nat) := i ≠ 4 ∧ i ≠ 7

instance : DecidablePred good :=
  fun i => inferInstanceAs (Decidable (i ≠ 4 ∧ i ≠ 7))

theorem first_only :
    firstFailure (scan good 2 8) = some 4 ∧ firstFailure (scan good 5 4) = some 7 ∧
    firstFailure (scan good 5 1) = none ∧ firstFailure (scan good 4 0) = some 4 :=
  ⟨rfl,rfl,rfl,rfl⟩

theorem missing_is_not_infinite :
    firstFailure (scan good 0 3) = none ∧ ¬Covers good 0 3 := by
  refine ⟨rfl,?_⟩
  intro all
  have wrong := all (fun i _ hi =>
    ⟨Nat.ne_of_lt (Nat.lt_succ_of_le hi), Nat.ne_of_lt (Nat.lt_of_le_of_lt hi
      (by decide : 3 < 7))⟩) 4 (Nat.zero_le 4)
  exact wrong.1 rfl

theorem finite_counterexample :
    eventually (neg (fun (_ : Unit) => good)) () 2 := by
  have h : Covers good 2 6 := by
    apply stable_tail
    intro i start _
    exact ⟨Nat.ne_of_gt (Nat.lt_succ_of_le (Nat.le_trans (by decide : 4 ≤ 8) start)),
      Nat.ne_of_gt (Nat.lt_succ_of_le (Nat.le_trans (by decide : 7 ≤ 8) start))⟩
  exact temporal_negation (fun (_ : Unit) => good) (n := 6) h
    (fun all => (all 4 (by decide : 2 ≤ 4)).1 rfl)

theorem once_excludes_future :
    let past : Claim Unit := fun _ t => t = 1
    once past () 2 ∧ ¬past () 2 ∧ ¬eventually past () 2 := by
  refine ⟨⟨1,by decide,rfl⟩,by decide,?_⟩
  rintro ⟨i,le,hit⟩
  exact (by decide : ¬(2 ≤ 1)) (Eq.subst (motive := fun n => 2 ≤ n) (show i = 1 from hit) le)

theorem eventually_not_together :
    let a : Claim Unit := fun _ i => i = 0
    let b : Claim Unit := fun _ i => i = 1
    eventually a () 0 ∧ eventually b () 0 ∧ ¬eventually (conj a b) () 0 :=
  ⟨⟨0,Nat.le_refl _,rfl⟩,⟨1,Nat.zero_le _,rfl⟩,fun ⟨_,_,eq⟩ =>
    Nat.noConfusion (show 0 = 1 from eq.1.symm.trans eq.2)⟩

end IPFSLogic.Tests.TemporalRules

#print axioms IPFSLogic.Tests.TemporalRules.first_only
#print axioms IPFSLogic.Tests.TemporalRules.missing_is_not_infinite
#print axioms IPFSLogic.Tests.TemporalRules.finite_counterexample
#print axioms IPFSLogic.Tests.TemporalRules.once_excludes_future
#print axioms IPFSLogic.Tests.TemporalRules.eventually_not_together
end VerifyTemporalRules

section VerifyModalRules

set_option autoImplicit false
namespace IPFSLogic.Tests.ModalRules
open IPFSLogic.ModalRules DCEC

def action : Claim Bool := fun v _ => v = true
def every : Access Bool := fun _ _ _ => True
def required : Access Bool := fun _ _ v => v = true

def accessible : Alternatives every false 0 where
  worlds := [false,true]
  sound := fun _ _ => True.intro
  complete := by
    intro v _
    cases v
    · exact .head _
    · exact .tail _ (.head _)

instance : DecidablePred (fun v => action v 0) :=
  fun v => inferInstanceAs (Decidable (v = true))

theorem returns_history :
    witness (determine accessible action) = some true ∧
    ¬action false 0 :=
  ⟨rfl,Bool.false_ne_true⟩

def never : Claim Bool := fun _ _ => False

instance : DecidablePred (fun v => never v 0) := fun _ => .isFalse id

theorem exhaustive_miss : box every (neg never) false 0 :=
  (absent_iff (determine accessible never)).mp rfl

theorem incomplete_slice_refused :
    ¬(∀ v, every false 0 v → v ∈ [false]) := by
  intro complete
  have bad := complete true True.intro
  cases bad with
  | tail _ h => cases h

theorem unboxing_fails :
    let p : Claim Bool := fun _ _ => True
    Serial required ∧ box required p false 0 ∧ box required (impl p action) false 0 ∧
    box required action false 0 ∧ ¬action false 0 :=
  ⟨fun _ _ => ⟨true,rfl⟩,fun _ _ => True.intro, fun _ e _ => e,
    fun _ e => e,Bool.false_ne_true⟩

theorem unboxed_conditional_fails :
    let p : Claim Bool := fun _ _ => True
    let model : Mind Bool Unit := { misleading with ideal := fun _ => every }
    owes model () p true 0 ∧ impl p action true 0 ∧ ¬owes model () action true 0 :=
  ⟨fun _ _ => True.intro, fun _ => rfl, fun h => Bool.false_ne_true (h false True.intro)⟩

theorem two_permissions :
    diamond every action false 0 ∧ diamond every (neg action) false 0 ∧
    ¬diamond every (conj action (neg action)) false 0 :=
  ⟨⟨true,True.intro,rfl⟩, ⟨false,True.intro,Bool.false_ne_true⟩, fun ⟨_,_,h⟩ => h.2 h.1⟩

theorem dead_end :
    let dead : Mind Bool Unit := { misleading with ideal := fun _ _ _ _ => False }
    owes dead () action false 0 ∧ owes dead () (neg action) false 0 ∧
    ¬may dead () action false 0 :=
  ⟨fun _ e => e.elim,fun _ e => e.elim,fun ⟨_,h,_⟩ => h⟩

end IPFSLogic.Tests.ModalRules

#print axioms IPFSLogic.Tests.ModalRules.returns_history
#print axioms IPFSLogic.Tests.ModalRules.exhaustive_miss
#print axioms IPFSLogic.Tests.ModalRules.incomplete_slice_refused
#print axioms IPFSLogic.Tests.ModalRules.unboxing_fails
#print axioms IPFSLogic.Tests.ModalRules.unboxed_conditional_fails
#print axioms IPFSLogic.Tests.ModalRules.two_permissions
#print axioms IPFSLogic.Tests.ModalRules.dead_end
end VerifyModalRules

section VerifyFairness

/- A background counter can advance forever without serving the
   continuously enabled foreground request. -/
set_option autoImplicit false
namespace IPFSLogic.Tests.Fairness
open TLA IPFSLogic.Fairness

abbrev State := Nat × Bool

def serve : Action State := fun s u => s.2 = false ∧ u.2 = true
def tick : Action State := fun s u => u = (s.1 + 1,s.2)
def anyStep : Action State := fun s u => serve s u ∨ tick s u
def scheduler : System State State := ⟨fun s => s = (0,false),anyStep,id⟩
def stall : Behavior State := fun i => (i,false)
def pending (s : State) : Prop := s.2 = false
def done (s : State) : Prop := s.2 = true

theorem enabled_service {s : State} (h : pending s) : enabled (angle serve id) s :=
  ⟨(s.1,true),⟨h,rfl⟩,fun eq => Bool.noConfusion
    (show true = false from (congrArg Prod.snd eq).trans h)⟩

theorem background_advances :
    spec scheduler stall 0 ∧ strong anyStep id stall 0 :=
  ⟨⟨rfl,fun _ _ => .inl (.inr rfl)⟩,
    .inr (fun i _ => ⟨i,Nat.le_refl _,.inr rfl,
      fun same => Nat.ne_of_gt (Nat.lt_succ_self i) (congrArg Prod.fst same)⟩)⟩

theorem unfair_schedule :
    ¬weakFair serve id stall 0 ∧ ¬eventually (lift done) stall 0 := by
  refine ⟨?_,fun ⟨_,_,h⟩ => Bool.false_ne_true h⟩
  intro fair
  obtain ⟨_,_,e⟩ := fair
    ⟨0,Nat.le_refl _,fun i _ => enabled_service (s := stall i) rfl⟩ 0 (Nat.le_refl _)
  exact Bool.false_ne_true e.1.2

theorem no_global_shortcut :
    strongFair anyStep id stall 0 ∧ ¬weak serve id stall 0 :=
  ⟨strong_fair _ _ _ _ background_advances.2,
    fun fair => unfair_schedule.1 (weak_fair _ _ _ _ fair)⟩

theorem premise : Progress scheduler serve pending done := by
  constructor
  · intro _ u _ _
    change u.2 = false ∨ u.2 = true
    cases u.2
    · exact .inl rfl
    · exact .inr rfl
  · exact fun _ _ _ _ step => step.1.2
  · exact fun _ h => enabled_service h

theorem local_guarantee {b : Behavior State}
    (run : spec scheduler b 0) (action : weak serve id b 0) :
    eventually (lift done) b 0 := by
  have start : pending (b 0) := congrArg Prod.snd (show b 0 = (0,false) from run.1)
  exact progress premise b 0 ⟨run,action⟩ 0 (Nat.le_refl _) start

def attended : Behavior State
  | 0 => (0,false)
  | _ + 1 => (0,true)

theorem satisfiable :
    spec scheduler attended 0 ∧ weak serve id attended 0 := by
  refine ⟨⟨rfl,?_⟩,?_⟩
  · intro j _
    cases j with
    | zero => exact .inl (.inl ⟨rfl,rfl⟩)
    | succ _ => exact .inr rfl
  · intro i _
    refine ⟨i+1,Nat.le_succ _,.inl ?_⟩
    rintro ⟨_,h⟩
    exact Bool.false_ne_true (Eq.symm h.1.1)

end IPFSLogic.Tests.Fairness

#print axioms IPFSLogic.Tests.Fairness.enabled_service
#print axioms IPFSLogic.Tests.Fairness.background_advances
#print axioms IPFSLogic.Tests.Fairness.unfair_schedule
#print axioms IPFSLogic.Tests.Fairness.no_global_shortcut
#print axioms IPFSLogic.Tests.Fairness.premise
#print axioms IPFSLogic.Tests.Fairness.local_guarantee
#print axioms IPFSLogic.Tests.Fairness.satisfiable
end VerifyFairness

section VerifyFairWorkflow

/- A stipulated record. No connection to a real spending decision. -/
set_option autoImplicit false
namespace IPFSLogic.Tests.FairWorkflow
open TLA USCode.Workflow USCode.FairWorkflow USCode.Reading

def sample : File :=
  ⟨⟨17,⟨false,false,none,.absent,1250,true,2024,.through,2026⟩⟩,
    ⟨17,2025,1250⟩,True,True⟩

theorem fits : Fits sample.passage sample.query := by decide

def path : Behavior Stage
  | 0 => .new
  | 1 => .read
  | 2 => .funded
  | _ + 3 => .paid

theorem follows : spec (protocol sample) path 0 := by
  refine ⟨rfl,?_⟩
  intro i _
  match i with
  | 0 => exact .inl (.notice fits)
  | 1 => exact .inl (.confirm True.intro)
  | 2 => exact .inl (.settle True.intro)
  | _ + 3 => exact .inr rfl

theorem fair : moves sample path 0 := by
  intro i _
  refine ⟨i+3,Nat.le_add_right _ _,.inl ?_⟩
  rintro ⟨_,e,_⟩
  change Advance sample .paid _ at e
  cases e

theorem complete : eventually (atStage .paid) path 0 ∧
    always (atStage .paid) path 3 :=
  ⟨(completion follows fair).mpr ⟨fits,True.intro,True.intro⟩,paid_stays follows rfl⟩

theorem joined :
    (∃ j, j < 3 ∧ DCEC.Starts history () path j) ∧
    frameQuery (frame sample.passage) sample.query ∧
    Datalog.Derives (facts sample.passage sample.query) logic .reading ∧
    TDFOL.holds (model alternatives sample.passage) (assign sample.query) (ask .wording) false 0 ∧
    ¬TDFOL.holds (model alternatives sample.passage) (assign sample.query) (ask .paid) false 0 := by
  obtain ⟨i,e,d,_⟩ := USCode.FairWorkflow.trace (i := 3) follows rfl
  have accepted := (sorted_trace alternatives false 0 follows fair).mp complete.1
  exact ⟨i,e,d,accepted.1,(same_reading_opposite_funding fits 0).2.2.2.2.1⟩

theorem misses_fairness : ¬moves sample waiting 0 :=
  fun live => (reading_may_stall sample fits).2
    ((completion (reading_may_stall sample fits).1 live).mpr ⟨fits,True.intro,True.intro⟩)

theorem closed_if_no_evidence :
    let f := { sample with appropriationEvidence := False }
    ∀ b, spec (protocol f) b 0 → always (neg (atStage .paid)) b 0 :=
  fun _ run => missing_confirm run (fun h => h)

end IPFSLogic.Tests.FairWorkflow

#print axioms IPFSLogic.Tests.FairWorkflow.fits
#print axioms IPFSLogic.Tests.FairWorkflow.follows
#print axioms IPFSLogic.Tests.FairWorkflow.fair
#print axioms IPFSLogic.Tests.FairWorkflow.complete
#print axioms IPFSLogic.Tests.FairWorkflow.joined
#print axioms IPFSLogic.Tests.FairWorkflow.misses_fairness
#print axioms IPFSLogic.Tests.FairWorkflow.closed_if_no_evidence
end VerifyFairWorkflow

section VerifyFrameProgram

set_option autoImplicit false
namespace IPFSLogic.Tests.FrameProgram
open FrameLogic IPFSLogic.FrameProgram

def universeOfObjects := [false,true]

theorem finite : Complete universeOfObjects := by
  intro x
  cases x
  · exact .head _
  · exact .tail _ (.head _)

def table (method : Atom Bool) : List (Atom Bool) :=
  [.member false false,.subclass false true,.signature true "file" false,method]

def single := table (.scalar false "file" true)
def multiple := table (.field false "file" true)
def mismatched := table (.field false "other" true)
def check := ask universeOfObjects finite

theorem inherited_range :
    check single 0 (.member true false) = none ∧
    check single 1 (.member true false) = none ∧
    check single 2 (.member true false) = some true ∧
    check single 3 (.member true true) = some true :=
  ⟨rfl,rfl,rfl,rfl⟩

theorem field_range :
    check multiple 2 (.member true false) = some true ∧
    check mismatched 2 (.member true false) = some false :=
  ⟨rfl,rfl⟩

theorem separates_slots :
    check multiple 3 (.scalar false "file" true) = some false ∧
    check single 3 (.field false "file" true) = some false :=
  ⟨rfl,rfl⟩

theorem answers :
    proved single (.member true false) ∧ proved multiple (.member true false) ∧
    ¬proved mismatched (.member true false) :=
  ⟨yes inherited_range.2.2.1,yes field_range.1,no field_range.2⟩

theorem disagreeing_scalar_rejected {m : Model Bool}
    (classes : Hierarchy m) (facts : Datalog.All (denotes m) single) :
    ¬denotes m (.scalar false "file" false) := by
  intro collision
  have online : denotes m (.scalar false "file" true) :=
    semantic (objects := universeOfObjects) classes facts
      (.fact (.tail _ (.tail _ (.tail _ (.head _)))))
  exact reject_collision Bool.false_ne_true collision online

theorem partial_miss :
    Datalog.query (program [] single) single 0 (.member true false) = some false ∧
    proved single (.member true false) ∧ ¬Complete ([] : List Bool) :=
  ⟨rfl,answers.1,fun h => by cases h false⟩

end IPFSLogic.Tests.FrameProgram

#print axioms IPFSLogic.Tests.FrameProgram.finite
#print axioms IPFSLogic.Tests.FrameProgram.inherited_range
#print axioms IPFSLogic.Tests.FrameProgram.field_range
#print axioms IPFSLogic.Tests.FrameProgram.separates_slots
#print axioms IPFSLogic.Tests.FrameProgram.answers
#print axioms IPFSLogic.Tests.FrameProgram.disagreeing_scalar_rejected
#print axioms IPFSLogic.Tests.FrameProgram.partial_miss
end VerifyFrameProgram

section VerifyStrata

set_option autoImplicit false
namespace IPFSLogic.Tests.Strata
open Defaults IPFSLogic.Strata

def positive : Program Nat Nat where
  given := (· = 0)
  guard := fun _ => True
  head := Nat.succ
  body := fun n => [n]
  unlessPresent := fun _ => []

theorem ranked : Stratified positive id := by
  intro n
  constructor
  · intro x h
    change x ∈ [n] at h
    cases h with
    | head => exact Nat.le_succ n
    | tail _ rest => cases rest
  · intro _ h
    cases h

theorem flat : Stratified positive (fun _ => 0) :=
  fun _ => ⟨fun _ _ => Nat.le_refl _,fun _ h => nomatch h⟩

theorem unbounded (a : Nat) : Cautious positive a ∧ Possible positive a := by
  have h := exists_model ranked
  have mem : diagonal positive id a := by
    induction a with
    | zero => exact (h _).mpr (.fact rfl)
    | succ n ih =>
      refine (h _).mpr (.use n ⟨True.intro,fun _ e => nomatch e⟩ ?_)
      intro x em
      change x ∈ [n] at em
      cases em with
      | head => exact (h n).mp ih
      | tail _ rest => cases rest
  exact ⟨(cautious_iff ranked a).mpr mem,(possible_iff ranked a).mpr mem⟩

theorem rank_choice (a : Nat) : diagonal positive (fun _ => 0) a ↔ layer positive (a+1) a :=
  independent_ranking flat ranked a

def competing : Program Bool Bool where
  given := fun _ => False
  guard := fun _ => True
  head := id
  body := fun _ => []
  unlessPresent := fun i => [!i]

theorem alternative (chosen : Bool) : Stable competing (· = chosen) := by
  intro i
  constructor
  · intro eq
    refine .use i ⟨True.intro,?_⟩ (fun _ e => nomatch e)
    intro x m selected
    change x ∈ [!i] at m
    cases m with
    | head =>
      have bad : (!i) = i := selected.trans eq.symm
      cases i <;> cases bad
    | tail _ rest => cases rest
  · intro h
    cases h with
    | fact e => exact False.elim e
    | use i ok _ =>
      have no : (!i) ≠ chosen := ok.2 (!i) (.head _)
      change i = chosen
      cases i <;> cases chosen
      · rfl
      · exact False.elim (no rfl)
      · exact False.elim (no rfl)
      · rfl

theorem ambiguous :
    Possible competing false ∧ ¬Cautious competing false ∧
    ¬∃ r, Stratified competing r := by
  have yes : Possible competing false := ⟨_,alternative false,rfl⟩
  have no : ¬Cautious competing false :=
    fun h => Bool.false_ne_true (h.2 _ (alternative true))
  exact ⟨yes,no,fun ⟨_,ok⟩ => no ((decision ok false).mpr yes)⟩

end IPFSLogic.Tests.Strata

#print axioms IPFSLogic.Tests.Strata.ranked
#print axioms IPFSLogic.Tests.Strata.flat
#print axioms IPFSLogic.Tests.Strata.unbounded
#print axioms IPFSLogic.Tests.Strata.rank_choice
#print axioms IPFSLogic.Tests.Strata.alternative
#print axioms IPFSLogic.Tests.Strata.ambiguous
end VerifyStrata

section VerifyDefaultQuery

/- The numeric atoms represent a supplied record, an exception requiring
   two inference steps, a default and a fallback. Negation is evaluated
   inside this finite rule system only. -/
set_option autoImplicit false
namespace IPFSLogic.Tests.DefaultQuery
open IPFSLogic.DefaultQuery Defaults

def rows : List (Row Nat) :=
  [⟨⟨5,[]⟩,[4]⟩,⟨⟨4,[0]⟩,[3]⟩,⟨⟨3,[2]⟩,[]⟩,⟨⟨2,[1]⟩,[]⟩]

def rank : Nat → Nat
  | 4 => 1
  | 5 => 2
  | _ => 0

theorem rank_ok : Stratified (theory [0] rows) rank := (valid_iff _ _ _).mp rfl

theorem three_layers :
    ask [0] rows rank 3 4 = .answer true ∧
    ask [0] rows rank 3 5 = .answer false ∧
    ask [0,1] rows rank 3 4 = .answer false ∧
    ask [0,1] rows rank 3 5 = .answer true :=
  ⟨rfl,rfl,rfl,rfl⟩

theorem safe_failure :
    ask [0,1] rows rank 1 4 = .incomplete ∧
    ask [0,1] rows rank 1 5 = .incomplete ∧
    ask [0] rows (fun _ => 0) 4 4 = .invalidRank :=
  ⟨rfl,rfl,rfl⟩

theorem negation_loop :
    ask [] [⟨⟨1,[]⟩,[2]⟩,⟨⟨2,[]⟩,[1]⟩] id 4 (1 : Nat) = .invalidRank ∧
    ask [] [⟨⟨1,[]⟩,[1]⟩] id 4 (1 : Nat) = .invalidRank :=
  ⟨rfl,rfl⟩

theorem negative_answer :
    ¬Possible (theory [0,1] rows) 4 :=
  fun h => Bool.false_ne_true ((answered three_layers.2.2.1).2.mpr h)

theorem nonmonotone :
    Cautious (theory [0] rows) 4 ∧ ¬Cautious (theory [0,1] rows) 4 :=
  ⟨(answered three_layers.1).1.mp rfl,fun h => negative_answer (no_empty_approval _ _ h)⟩

theorem order_invariant_example :
    ask [0,1] rows.reverse rank 4 5 = .answer true ∧
    ask [0,1] rows.reverse rank 4 4 = .answer false :=
  ⟨rfl,rfl⟩

end IPFSLogic.Tests.DefaultQuery

#print axioms IPFSLogic.Tests.DefaultQuery.rank_ok
#print axioms IPFSLogic.Tests.DefaultQuery.three_layers
#print axioms IPFSLogic.Tests.DefaultQuery.safe_failure
#print axioms IPFSLogic.Tests.DefaultQuery.negation_loop
#print axioms IPFSLogic.Tests.DefaultQuery.negative_answer
#print axioms IPFSLogic.Tests.DefaultQuery.nonmonotone
#print axioms IPFSLogic.Tests.DefaultQuery.order_invariant_example
end VerifyDefaultQuery

section VerifyCatalog

/- One checked obligation per family in the catalog snapshot. The names
   are join keys, not a declaration of profile parity or admission. In
   particular, the provenance theorem assumes an abstract verifier and
   the finite constraint control uses the two-element field. -/
set_option autoImplicit false
namespace IPFSLogic.Examples
open USCode USCode.Reading

theorem agency :
    Agency.deliberate Agency.fork () true (fun w _ => w = true) true 0 ∧
    ¬Agency.achieves Agency.fork () true (fun w _ => w = true) false 0 :=
  ⟨Agency.real_difference,fun h => Bool.noConfusion (Agency.result _ _ _ _ _ _ h)⟩

theorem argumentation :
    Argumentation.Preferred Argumentation.disagreement (fun y => false = y) ∧
    Argumentation.Preferred Argumentation.disagreement (fun y => true = y) ∧
    ¬Argumentation.Grounded Argumentation.disagreement true :=
  ⟨Argumentation.maximal_cover _ (Argumentation.both_choices _),
   Argumentation.maximal_cover _ (Argumentation.both_choices _),Argumentation.neither_decided _⟩

theorem authorization :
    Authority.Allowed Authority.sample 2 2 ∧ ¬Authority.Allowed Authority.sample 3 2 := by
  obtain ⟨⟨a,root,stmt⟩,clear⟩ := Authority.limited_statement.1
  exact ⟨⟨⟨a,root,Authority.relax_bound _ _ stmt⟩,clear⟩,Authority.limited_statement.2.2 2⟩

theorem bdi :
    let news : Claim Bool := fun b _ => b = true
    let changed := Attitudes.observe DCEC.misleading news
    DCEC.believes changed () news false 0 ∧
      Attitudes.desires changed () news = Attitudes.desires DCEC.misleading () news :=
  ⟨(Attitudes.observed_by_survivors DCEC.misleading () ⟨true,rfl,rfl⟩).1,
   (Attitudes.stable_motives _ _ _ _).1⟩

theorem concurrency {S : Type} (a b : Parallel.Component S)
    (compatible : Parallel.Compatible a b) {trace : TLA.Behavior S}
    (run : TLA.spec (Parallel.system a b) trace 0) (i : Nat) :
    a.safe (trace i) ∧ b.safe (trace i) :=
  Parallel.any_schedule a b compatible trace 0 run i (Nat.zero_le i)

theorem cryptographic_protocol {P M S : Type}
    (policy : Provenance.Policy P M S) (session : Provenance.Session P)
    {xs : Provenance.File P M} (recorded : Provenance.Ledger policy session xs)
    (x : Provenance.Statement P M) (located : x ∈ xs) :
    policy.issued x ∧ x.docket = session.docket ∧ x.version = session.version :=
  let proof := Provenance.audit policy session recorded x located
  ⟨proof.2.2,proof.1.2⟩

theorem datalog (p : Passage) (q : Query) :
    Horn.Proves (Horn.ofDatalog (facts p q) logic) .reading ↔ Fits p q :=
  (Horn.from_datalog _ _ _).symm.trans (datalog_iff p q)

theorem dcec {W A : Type} (m : DCEC.Mind W A) (a : A)
    (e : Evidence W) (p : Passage) (q : Query)
    (truth : Reflexive (m.alternatives .knowledge a)) :
    Entails (DCEC.knows m a (justified e p q)) (fun _ _ => Fits p q) :=
  reported_interpretation e p q m a truth

theorem defeasible_logic :
    Norms.priority 3 [1,2] = .active ∧ Norms.priority 3 [3,1] = .undecided ∧
    Norms.priority 3 [2,3,4] = .inactive ∧
    Norms.decideAt (fun _ : Unit => .unknown) (.defeasible ()) = .undecided :=
  ⟨rfl,rfl,rfl,rfl⟩

theorem deontic (p : Passage) (q : Query) (h : Fits p q) :
    ¬TDFOL.holds (model alternatives p) (assign q) (.unary .permissible (ask .paid)) false 0 ∧
    Norms.remedy .yes = (.violated,.reparationActive) ∧
    Norms.remedy .no = (.active,.inactive) :=
  ⟨(no_permission_from_text h).2,rfl,rfl⟩

theorem dependent_type (choose : Dependent.Term Passage (Dependent.Certified Fits))
    (p : Passage) : (choose p).val.key = p.key :=
  (Dependent.certificate_bound Fits choose p).1

theorem description_logic (p : Passage) (q : Query) (h : Fits p q) :
    Description.holds (Description.ofFrame (frame p) .authorization)
      (.some "year" .top) (.span q.key) :=
  ⟨.year q.year,.inr ((frame_iff p q).mpr h).2.1,True.intro⟩

theorem doxastic :
    Attitudes.KD45 (DCEC.misleading.alternatives .belief ()) ∧
    DCEC.believes DCEC.misleading () (fun v _ => v = true) false 0 :=
  ⟨Attitudes.false_beliefs_are_possible.1,DCEC.mistaken_belief.1⟩

theorem epistemic :
    ¬DCEC.knows DCEC.misleading () (fun v _ => v = true) false 0 :=
  DCEC.mistaken_belief.2.1

theorem epistemic_temporal :
    Attitudes.S5 Attitudes.forgetful ∧ ¬Attitudes.Recall Attitudes.forgetful :=
  ⟨Attitudes.forgetting.1,fun memory =>
    Attitudes.forgetting.2.2 (Attitudes.one_step_memory memory
      (fun v _ => v = true) true 0 Attitudes.forgetting.2.1)⟩

theorem event_calculus (f : Workflow.File) {b : TLA.Behavior Workflow.Stage}
    (r : TLA.spec (Workflow.protocol f) b 0) {t : Nat}
    (obs : DCEC.Starts Workflow.history () b t) :
    Workflow.recorded (b (t+1)) :=
  (Workflow.event_view (f:=f) r t).mpr (.inl obs)

theorem finite_field_constraint :
    Finite.check Finite.parity (fun _ => true) [Finite.evenPair] = true ∧
    Finite.check Finite.parity id [Finite.evenPair] = false :=
  ⟨rfl,Finite.different_inputs_rejected⟩

theorem first_order (p : Passage) (q : Query) (w : Bool) (i : Nat) :
    TDFOL.holds (model alternatives p) (assign q) (ask .wording) w i ↔ Fits p q :=
  (tdfol_frame alternatives p q w i).trans (frame_iff p q)

theorem frame_logic (p : Passage) (q r : Query)
    (a : frameQuery (frame p) q) (b : frameQuery (frame p) r) : q.amount = r.amount :=
  (at_one_position ((frame_iff _ _).mp a) ((frame_iff _ _).mp b)).2

theorem fuzzy_weighted {s : Grades.Scale} (p w t : Grades.Grade s)
    (low : ¬Grades.accept w t) : ¬Grades.accept (Grades.fire p w) t :=
  fun active => low ((Grades.fire_safe p w t).mp active).2

theorem higher_order (p : Passage) (q r : Query) (identical : ∀ k : Query → Prop, k q → k r)
    (fits : Fits p q) : Fits p r ∧ q = r :=
  ⟨identical (Fits p) fits,(HigherOrder.leibniz _ _).mp identical⟩

theorem horn_chc : Horn.Proves (Horn.bounded 4) 4 ∧ ¬Horn.Proves (Horn.bounded 4) 5 :=
  ⟨(Horn.bound_exact 4 4).mpr (Nat.le_refl _),
    fun h => Nat.not_succ_le_self 4 ((Horn.bound_exact 5 4).mp h)⟩

theorem hyperproperty :
    ¬Hyper.Independent (fun _ : TLA.Behavior Bool => True) (fun _ => ()) id :=
  Hyper.local_success_is_insufficient.2

theorem intention_agency :
    Agency.wills Agency.fork () true DCEC.misleading false 0 ∧
    ¬Agency.fork.chosen () true false 0 :=
  ⟨Agency.unrealized.1,Agency.unrealized.2.2⟩

theorem linear_logic :
    Resources.tensor Resources.count Resources.one Resources.one 2 ∧
    ¬Resources.tensor Resources.count Resources.one Resources.one 1 := by
  refine ⟨⟨1,1,rfl,rfl,rfl⟩,?_⟩
  intro duplicate
  apply Resources.no_copy
  intro x h
  change x = 1 at h
  cases h
  exact duplicate

theorem modal :
    let r : Access Bool := fun _ _ v => v = true
    let p : Claim Bool := fun v _ => v = true
    box r p false 0 ∧ diamond r p false 0 ∧ ¬p false 0 :=
  ⟨TDFOL.duty_without_compliance.2.1,
    serial_D TDFOL.duty_without_compliance.1 (fun v _ => v = true)
      false 0 TDFOL.duty_without_compliance.2.1,TDFOL.duty_without_compliance.2.2⟩

theorem mu_calculus :
    let st : TLA.Action Bool := fun x y => x = false ∧ y = true
    FixedPoint.EF st (fun s => s = true) false ∧
    ¬FixedPoint.AG st (fun s => s = false) false := by
  refine ⟨(FixedPoint.finite_witness _ _ _).mpr (.via (u:=true) ⟨rfl,rfl⟩ (.here rfl)),?_⟩
  intro h
  let st : TLA.Action Bool := fun x y => x = false ∧ y = true
  let inv := FixedPoint.globallyOp st (fun s => s = false)
  have next := (FixedPoint.unfold_nu inv false h).2 true ⟨rfl,rfl⟩
  exact Bool.noConfusion (FixedPoint.unfold_nu inv true next).1

theorem nonmonotonic_logic : ¬Defaults.Cautious Defaults.circular () :=
  fun h => Defaults.unsupported h.1

def sample : Measure.Population Bool :=
  ⟨[⟨true,2⟩,⟨false,3⟩],by decide⟩

theorem probabilistic :
    (Measure.probability id sample).numerator = 2 ∧
    (Measure.probability id sample).denominator = 5 :=
  ⟨rfl,rfl⟩

theorem process_calculus (v : Bool) :
    Sessions.Sync (D:=fun _ : Unit => Bool) (.output 0 () v .halt)
      (.input 0 () (fun w => .output 1 () w .halt))
      ⟨.fromLeft,0,(),v⟩ .halt (.output 1 () v .halt) :=
  .left _ _ _ _ _

theorem program (k : Nat) :
    Program.Hoare (fun i => i + 1 = k) (Program.update Nat.succ) (fun i => i = k) :=
  Program.assignment Nat.succ (fun i => i = k)

theorem propositional (a : Bool) :
    let query : Propositional.Expr Bool := .both (.atom a) (Propositional.Expr.not (.atom a))
    ¬TDFOL.holds (Propositional.assign (W:=Unit) (fun v _ _ => id v = true))
      TDFOL.empty (Propositional.embed query) () 0 := by
  cases a <;> exact Propositional.exact_counterexample id _ rfl

theorem refinement (f : Workflow.File) :
    Hyper.Matching (Hyper.projects (Workflow.protocol f)) (Hyper.projects (Workflow.protocol f))
      (fun a b => ∀ i, b i = a i) :=
  Hyper.representation _ _ id
    ⟨fun _ h => h,fun _ _ h => .inl h,fun _ _ h => h⟩

theorem relevance_paraconsistent :
    Information.clash.yes ∧ Information.clash.no ∧ ¬Information.gap.yes :=
  ⟨Information.no_explosion.1.1,Information.no_explosion.1.2,Information.no_explosion.2.1⟩

theorem separation_logic {L V : Type} [DecidableEq L] (k : L) (a b : V)
    (r : Resources.Assertion (Resources.Heap L V)) :
    Program.Hoare (Resources.tensor Resources.disjoint (Resources.points k a) r)
      (Program.update (Resources.write k b))
      (Resources.tensor Resources.disjoint (Resources.points k b) r) :=
  Resources.owned_write k a b r

theorem session_process :
    let p : Sessions.Process Nat (fun _ : Unit => Bool) := .output 0 () true .halt
    let q : Sessions.Process Nat (fun _ : Unit => Bool) := .input 0 () (fun _ => .halt)
    ∃ ms, Sessions.Trace p q ms ∧ ms.length = 1 :=
  Sessions.complete_protocol (.send .halt) (.receive (fun _ => .halt))

theorem situation_calculus {A F : Type} (s : Situation.Theory A F) (f : F) (w : Nat → A)
    (t : Nat) (e : s.start (Situation.prefixOf w t) (w t) f) :
    Situation.fluent s f (Situation.prefixOf w (t+1)) :=
  DCEC.after_initiation (Situation.successor_law s) (w t) f w t ⟨rfl,e⟩

theorem tdfol (p : Passage) (q : Query) :
    Entails (TDFOL.holds (model alternatives p) (assign q) (.unary .always (ask .construed)))
      (fun _ _ => Fits p q) :=
  temporal_projection alternatives p q

theorem temporal :
    ¬someOf (fun x => always (fun _ : Unit => fun i => x = i)) () 0 :=
  rotating_witness.2

theorem transition_system (f : Workflow.File) (b : TLA.Behavior Workflow.Stage)
    (run : TLA.spec (Workflow.protocol f) b 0) (t : Nat) :
    Workflow.evidence f (b t) :=
  TLA.safety (Workflow.stage_invariant f) b 0 run t (Nat.zero_le t)

end IPFSLogic.Examples

#print axioms IPFSLogic.Examples.agency
#print axioms IPFSLogic.Examples.argumentation
#print axioms IPFSLogic.Examples.authorization
#print axioms IPFSLogic.Examples.bdi
#print axioms IPFSLogic.Examples.concurrency
#print axioms IPFSLogic.Examples.cryptographic_protocol
#print axioms IPFSLogic.Examples.datalog
#print axioms IPFSLogic.Examples.dcec
#print axioms IPFSLogic.Examples.defeasible_logic
#print axioms IPFSLogic.Examples.deontic
#print axioms IPFSLogic.Examples.dependent_type
#print axioms IPFSLogic.Examples.description_logic
#print axioms IPFSLogic.Examples.doxastic
#print axioms IPFSLogic.Examples.epistemic
#print axioms IPFSLogic.Examples.epistemic_temporal
#print axioms IPFSLogic.Examples.event_calculus
#print axioms IPFSLogic.Examples.finite_field_constraint
#print axioms IPFSLogic.Examples.first_order
#print axioms IPFSLogic.Examples.frame_logic
#print axioms IPFSLogic.Examples.fuzzy_weighted
#print axioms IPFSLogic.Examples.higher_order
#print axioms IPFSLogic.Examples.horn_chc
#print axioms IPFSLogic.Examples.hyperproperty
#print axioms IPFSLogic.Examples.intention_agency
#print axioms IPFSLogic.Examples.linear_logic
#print axioms IPFSLogic.Examples.modal
#print axioms IPFSLogic.Examples.mu_calculus
#print axioms IPFSLogic.Examples.nonmonotonic_logic
#print axioms IPFSLogic.Examples.probabilistic
#print axioms IPFSLogic.Examples.process_calculus
#print axioms IPFSLogic.Examples.program
#print axioms IPFSLogic.Examples.propositional
#print axioms IPFSLogic.Examples.refinement
#print axioms IPFSLogic.Examples.relevance_paraconsistent
#print axioms IPFSLogic.Examples.separation_logic
#print axioms IPFSLogic.Examples.session_process
#print axioms IPFSLogic.Examples.situation_calculus
#print axioms IPFSLogic.Examples.tdfol
#print axioms IPFSLogic.Examples.temporal
#print axioms IPFSLogic.Examples.transition_system
end VerifyCatalog

section VerifyContracts

/- Synthetic inputs. The two intervening years are deliberate. -/
set_option autoImplicit false
namespace IPFSLogic.Tests
open USCode USCode.Fiscal USCode.Reading

def pair : Clause :=
  ⟨false, true, some .director, .after (.carry false .section), 1200000, true, 2021, .pair, 2024⟩

def spanYears : Clause := {pair with link := .through}

set_option maxRecDepth 4096 in
set_option maxHeartbeats 400000 in
theorem text : render pair = bytes "There is hereby authorized to be appropriated to the Director $1,200,000 for each of fiscal years 2021 and 2024 to carry out this section." := rfl

theorem excludes : ¬mentions pair 2022 1200000 :=
  fun h => pair_no_interior (c:=pair) (y:=2022) rfl (by decide) (by decide) h.2.1

theorem includes : mentions spanYears 2022 1200000 :=
  ⟨by decide, through_interior rfl (by decide) (by decide), rfl⟩

def p : Passage := ⟨1, pair⟩
def q : Query := ⟨1, 2024, 1200000⟩

theorem aligned : Fits p q := by decide
theorem wrong_source : ¬Fits p {q with key := 2} := by decide
theorem wrong_figure : ¬Fits p {q with amount := 1200001} := by decide

theorem reading_projections : frameQuery (frame p) q ∧
    Datalog.Derives (facts p q) logic .reading :=
  ⟨(frame_iff p q).mpr aligned, (datalog_iff p q).mpr aligned⟩

theorem no_transfer :
    ¬Datalog.Derives (facts p q) logic .outlay := (no_budget_inference p q).2

theorem no_interior_rule :
    ¬Datalog.Derives (facts p {q with year := 2023}) logic .reading :=
  fun h => (pair_no_interior (c:=pair) (y:=2023) rfl (by decide) (by decide))
    ((datalog_iff _ _).mp h).2.2.1

def program : List (Datalog.Rule Nat) :=
  [⟨1,[0]⟩, ⟨2,[1]⟩, ⟨1,[2]⟩, ⟨3,[3]⟩]

theorem first_round : Datalog.run program [0] 1 = [1,0] := rfl
theorem second_round : Datalog.run program [0] 2 = [2,1,0] := rfl

theorem closure (k : Nat) :
    k ∈ [2,1,0] ↔ Datalog.Derives [0] program k :=
  Datalog.saturated (base:=[0]) (rules:=program) (n:=2) rfl k

theorem cannot_pay {b : TLA.Behavior Workflow.Stage}
    (run : TLA.spec (Workflow.protocol ⟨p,q,False,False⟩) b 0) (t : Nat) :
    b t ≠ .paid :=
  fun e => (Workflow.evidence_required _ run t e).2.2.1

theorem belief_differs_from_knowledge :
    ∃ c : Claim Bool, DCEC.believes DCEC.misleading () c false 0 ∧
      ¬DCEC.knows DCEC.misleading () c false 0 :=
  ⟨_, DCEC.mistaken_belief.1, DCEC.mistaken_belief.2.1⟩

theorem paid_is_not_necessary :
    ¬Entails (justified alternatives p q) (alternatives.payment q) :=
  fun h => (same_reading_opposite_funding aligned 0).2.2.2.2.1
    (h false 0 (same_reading_opposite_funding aligned 0).1)

end IPFSLogic.Tests

#print axioms IPFSLogic.Tests.text
#print axioms IPFSLogic.Tests.excludes
#print axioms IPFSLogic.Tests.includes
#print axioms IPFSLogic.Tests.aligned
#print axioms IPFSLogic.Tests.wrong_source
#print axioms IPFSLogic.Tests.wrong_figure
#print axioms IPFSLogic.Tests.reading_projections
#print axioms IPFSLogic.Tests.no_transfer
#print axioms IPFSLogic.Tests.no_interior_rule
#print axioms IPFSLogic.Tests.first_round
#print axioms IPFSLogic.Tests.second_round
#print axioms IPFSLogic.Tests.closure
#print axioms IPFSLogic.Tests.cannot_pay
#print axioms IPFSLogic.Tests.belief_differs_from_knowledge
#print axioms IPFSLogic.Tests.paid_is_not_necessary
end VerifyContracts

section VerifyFamilies

set_option autoImplicit false

namespace IPFSLogic.FamilyTests

#guard IPFSLogic.Families.Catalog.all.length == 40
#guard IPFSLogic.Families.Catalog.familyId .cryptographicProtocol ==
  "cryptographic_protocol"
#guard IPFSLogic.Families.Catalog.familyId .relevanceParaconsistent ==
  "relevance_paraconsistent"
#guard IPFSLogic.Families.Catalog.leanHost .muCalculus ==
  "IPFSLogic.Families.MuCalculus"

theorem catalog_count : IPFSLogic.Families.Catalog.all.length = 40 :=
  IPFSLogic.Families.Catalog.all_length

theorem modal_example {W A : Type} (relation : Access W)
    (valuation : A → Claim W) (p q : IPFSLogic.Families.Modal.Formula A)
    (w : W) (t : Nat) :
    IPFSLogic.Families.Modal.denotes relation valuation
        (.necessary (.both p q)) w t ↔
      IPFSLogic.Families.Modal.denotes relation valuation (.necessary p) w t ∧
        IPFSLogic.Families.Modal.denotes relation valuation (.necessary q) w t :=
  IPFSLogic.Families.Modal.necessary_both relation valuation p q w t

theorem mu_example {S A : Type}
    (valuation : A → IPFSLogic.FixedPoint.Test S) (step : S → S → Prop)
    (environment : List (IPFSLogic.FixedPoint.Test S))
    (body : IPFSLogic.Families.MuCalculus.Expr A) (state : S) :
    IPFSLogic.Families.MuCalculus.denotes valuation step environment
        (.mu body) state ↔
      IPFSLogic.Families.MuCalculus.denotes valuation step
        (IPFSLogic.Families.MuCalculus.denotes valuation step environment
          (.mu body) :: environment) body state :=
  IPFSLogic.Families.MuCalculus.mu_unfolds valuation step environment body state

theorem belnap_example :
    ¬IPFSLogic.Families.Belnap.Entails (A := Bool)
      (.both (.atom true) (.neg (.atom true))) (.atom false) :=
  IPFSLogic.Families.Belnap.explosion_fails

theorem process_example {A : Type} (sync : A → A → Prop) (action : A)
    (rest : IPFSLogic.Families.Process.Term A) :
    IPFSLogic.Families.Process.Traces sync (.prefix action rest)
      [.visible action] :=
  IPFSLogic.Families.Process.prefix_trace sync action rest

theorem crypto_example {A K : Type} (secret : A) (trapdoor : K) :
    ¬IPFSLogic.Families.Crypto.Derives
      (fun message => message =
        IPFSLogic.Families.Crypto.Message.encrypt
          (.atom secret) trapdoor)
      (.atom secret) :=
  IPFSLogic.Families.Crypto.encrypted_secret_is_safe secret trapdoor

theorem agency_example {W A Agent : Type} (mind : DCEC.Mind W Agent)
    (valuation : A → Claim W) (agent : Agent)
    (p q : IPFSLogic.Families.BDI.Formula A Agent) :
    Entails
      (conj (IPFSLogic.Families.BDI.denotes mind valuation
          (.believes agent (.implies p q)))
        (IPFSLogic.Families.BDI.denotes mind valuation (.believes agent p)))
      (IPFSLogic.Families.BDI.denotes mind valuation (.believes agent q)) :=
  IPFSLogic.Families.BDI.belief_detachment mind valuation agent p q

end IPFSLogic.FamilyTests

#print axioms IPFSLogic.FamilyTests.catalog_count
#print axioms IPFSLogic.FamilyTests.modal_example
#print axioms IPFSLogic.FamilyTests.mu_example
#print axioms IPFSLogic.FamilyTests.belnap_example
#print axioms IPFSLogic.FamilyTests.process_example
#print axioms IPFSLogic.FamilyTests.crypto_example
#print axioms IPFSLogic.FamilyTests.agency_example
end VerifyFamilies

section VerifyUSLawFamilies

/- One checked obligation for each family that gained a deep syntax in the
   conversion pass, plus the roster facts that every canonical family has
   a deep host and an assigned role in the U.S.-law formalization.  The
   companion Catalog test carries one obligation for each of the forty. -/
set_option autoImplicit false

namespace IPFSLogic.USLawFamilyTests

#guard IPFSLogic.Families.Catalog.all.length == 40
#guard IPFSLogic.Families.Catalog.canonicalProfileIds.length == 40
#guard "tla_plus" ∈ IPFSLogic.Families.Catalog.namespaceOnly
#guard IPFSLogic.Families.Catalog.allProfiles.length == 33
#guard IPFSLogic.Families.Catalog.familyId .tdfol == "tdfol"
#guard IPFSLogic.Families.Catalog.profileId .ontologyLegalAlcq ==
  "ontology_legal_alcq"
#guard IPFSLogic.Families.Catalog.nonFamilyLabels.length == 2

theorem every_family_deep (family : IPFSLogic.Families.Catalog.Family) :
    IPFSLogic.Families.Catalog.coverage family = .deepShallow :=
  IPFSLogic.Families.Catalog.all_deep family

theorem agency {W P Agent Act : Type}
    (choices : Agency.Choices W Agent Act) (mind : DCEC.Mind W Agent)
    (valuation : P → Claim W) (agent : Agent) (action : Act)
    (p : IPFSLogic.Families.AgencyTerms.Formula P Agent Act) :
    Entails
      (IPFSLogic.Families.AgencyTerms.denotes choices mind valuation
        (.achieves agent action p))
      (IPFSLogic.Families.AgencyTerms.denotes choices mind valuation p) :=
  IPFSLogic.Families.AgencyTerms.achieves_result choices mind valuation
    agent action p

theorem argumentation {A : Type}
    (framework : IPFSLogic.Families.ArgumentTerms.Framework A) (a : A) :
    IPFSLogic.Families.ArgumentTerms.denotes framework (.grounded a) ↔
      Argumentation.Defends
        (IPFSLogic.Families.ArgumentTerms.attackOf framework)
        (Argumentation.Grounded
          (IPFSLogic.Families.ArgumentTerms.attackOf framework)) a :=
  IPFSLogic.Families.ArgumentTerms.grounded_iff_defended framework a

theorem authorization {P Q : Type} (policy : Authority.Policy P Q)
    (speaker : P) (statement : Q) :
    IPFSLogic.Families.PolicyTerms.denotes policy
        (.supported speaker 0 statement) ↔
      IPFSLogic.Families.PolicyTerms.denotes policy
        (.says speaker statement) :=
  IPFSLogic.Families.PolicyTerms.supported_zero policy speaker statement

theorem concurrency {S K : Type}
    (components : K → Parallel.Component S) (left right : K)
    (compatible : Parallel.Compatible (components left) (components right)) :
    Entails
      (TLA.spec (IPFSLogic.Families.ConcurrencyTerms.denotes components
        (.pair left right)))
      (always (TLA.lift
        (Parallel.Together (components left) (components right)))) :=
  IPFSLogic.Families.ConcurrencyTerms.pair_safe components left right compatible

theorem defeasible_and_nonmonotonic {A : Type} (base : List A)
    (clauses : List (IPFSLogic.Families.DefaultClauses.Clause A)) (a : A)
    (cautious : IPFSLogic.Families.DefaultClauses.denotes base clauses
      (.cautious a)) :
    IPFSLogic.Families.DefaultClauses.denotes base clauses (.possible a) :=
  IPFSLogic.Families.DefaultClauses.cautious_is_possible base clauses a cautious

theorem deontic {F A X : Type} (record : Norms.RecordOf F)
    (rule : IPFSLogic.Families.NormRules.Rule F A X)
    (profile : rule.profile = .standing) :
    IPFSLogic.Families.NormRules.decision record rule = .active :=
  IPFSLogic.Families.NormRules.standing_rule_active record rule profile

theorem dependent_type {N Γ : Type}
    (interpret : IPFSLogic.Families.DependentTerms.Interp N)
    (domain body : IPFSLogic.Families.DependentTerms.TypeExpr N) :
    IPFSLogic.Families.DependentTerms.denotes interpret Γ (.pi domain body) =
      Dependent.PiType
        (IPFSLogic.Families.DependentTerms.denotes interpret Γ domain)
        (IPFSLogic.Families.DependentTerms.denotes interpret
          (Dependent.Context
            (IPFSLogic.Families.DependentTerms.denotes interpret Γ domain))
          body) :=
  IPFSLogic.Families.DependentTerms.pi_reading interpret domain body

theorem epistemic_temporal {W P Agent : Type} (mind : DCEC.Mind W Agent)
    (valuation : P → Claim W) (agent : Agent)
    (truth : Reflexive (mind.alternatives .knowledge agent))
    (p : IPFSLogic.Families.EpistemicTemporal.Formula P Agent) :
    Entails
      (IPFSLogic.Families.EpistemicTemporal.denotes mind valuation
        (.knows agent (.always p)))
      (IPFSLogic.Families.EpistemicTemporal.denotes mind valuation p) :=
  IPFSLogic.Families.EpistemicTemporal.knows_always_now mind valuation
    agent truth p

theorem higher_order (a b : Nat) :
    IPFSLogic.Families.HigherOrderTerms.denotes 0 [b, a] []
        (.allPred (.implies (.pred 0 1) (.pred 0 0))) ↔ a = b :=
  IPFSLogic.Families.HigherOrderTerms.leibniz_formula 0 a b

theorem horn_chc : Horn.Proves
    (IPFSLogic.Families.HornClauses.compile [1] []
      (fun _ : Unit => True)) 1 :=
  IPFSLogic.Families.HornClauses.base_proves [1] [] (fun _ : Unit => True)
    (List.mem_cons_self)

theorem hyperproperty {S R : Type}
    (runs : TLA.Behavior S → Prop)
    (relations : R → TLA.Behavior S → TLA.Behavior S → Prop)
    (default : TLA.Behavior S) (name : R) :
    IPFSLogic.Families.HyperTerms.denotes runs relations default []
        (.forallRuns (.existsRuns (.rel name 1 0))) ↔
      Hyper.Matching runs runs (relations name) :=
  IPFSLogic.Families.HyperTerms.matching_reading runs relations default name

theorem program {S U C : Type} (updates : U → S → S) (tests : C → S → Prop)
    (conditions : C → S → Prop) (pre mid post : C)
    (first second : IPFSLogic.Families.ProgramTerms.Prog U C)
    (left : IPFSLogic.Families.ProgramTerms.Triple updates tests conditions
      pre first mid)
    (right : IPFSLogic.Families.ProgramTerms.Triple updates tests conditions
      mid second post) :
    IPFSLogic.Families.ProgramTerms.Triple updates tests conditions
      pre (.seq first second) post :=
  IPFSLogic.Families.ProgramTerms.seq_rule updates tests conditions
    pre mid post first second left right

theorem refinement {S T V U M : Type} (source : TLA.System S V)
    (target : TLA.System T U) (maps : M → S → T)
    (term : IPFSLogic.Families.RefinementTerms.Refine M)
    (proof : IPFSLogic.Families.RefinementTerms.denotes
      source target maps term)
    {behavior : TLA.Behavior S} {t : Nat}
    (run : TLA.spec source behavior t) :
    TLA.spec target (fun u => maps term.map (behavior u)) t :=
  IPFSLogic.Families.RefinementTerms.maps_spec source target maps term
    proof run

theorem transition_system {S V P : Type} (system : TLA.System S V)
    (tests : P → S → Prop) (test : P)
    (proof : IPFSLogic.Families.TransitionTerms.denotes system tests
      (.inductive test)) :
    IPFSLogic.Families.TransitionTerms.denotes system tests (.safe test) :=
  IPFSLogic.Families.TransitionTerms.inductive_is_safe system tests test proof

end IPFSLogic.USLawFamilyTests

#print axioms IPFSLogic.USLawFamilyTests.every_family_deep
#print axioms IPFSLogic.USLawFamilyTests.agency
#print axioms IPFSLogic.USLawFamilyTests.argumentation
#print axioms IPFSLogic.USLawFamilyTests.authorization
#print axioms IPFSLogic.USLawFamilyTests.concurrency
#print axioms IPFSLogic.USLawFamilyTests.defeasible_and_nonmonotonic
#print axioms IPFSLogic.USLawFamilyTests.deontic
#print axioms IPFSLogic.USLawFamilyTests.dependent_type
#print axioms IPFSLogic.USLawFamilyTests.epistemic_temporal
#print axioms IPFSLogic.USLawFamilyTests.higher_order
#print axioms IPFSLogic.USLawFamilyTests.horn_chc
#print axioms IPFSLogic.USLawFamilyTests.hyperproperty
#print axioms IPFSLogic.USLawFamilyTests.program
#print axioms IPFSLogic.USLawFamilyTests.refinement
#print axioms IPFSLogic.USLawFamilyTests.transition_system
end VerifyUSLawFamilies

section VerifyReduction
set_option autoImplicit false
set_option maxRecDepth 4096
set_option maxHeartbeats 400000
namespace IPFSLogic.USCode.Tests
open Fiscal Reading
def c : Clause := ⟨true, false, some .director, .after (.carry false .subsection),
  2000000, false, 2023, .through, 2027⟩
theorem sample : Fits ⟨6898,c⟩ ⟨6898,2025,2000000⟩ := by decide
theorem frame : frameQuery (Reading.frame ⟨6898,c⟩) ⟨6898,2025,2000000⟩ :=
  (frame_iff _ _).mpr sample
theorem lexical : render c = bytes "There are authorized to be appropriated to the Director $2,000,000 in each of fiscal years 2023 through 2027 to carry out this subsection." := rfl
end IPFSLogic.USCode.Tests

#print axioms IPFSLogic.USCode.Tests.sample
#print axioms IPFSLogic.USCode.Tests.frame
#print axioms IPFSLogic.USCode.Tests.lexical
end VerifyReduction

section VerifyArchiveExamples

/- Constructed proof-byte fixtures exercise change detection and comparison
   arithmetic only. They do not certify a proof or authorize a review. -/
set_option autoImplicit false
set_option maxRecDepth 8192
set_option maxHeartbeats 4000000
namespace IPFSLogic.Constitution.ArchiveExamples
open Clauses CharterIndex Transcription ArchivePolicy CheckedFeedback USCode.Surface

def sample (d : Submission) : Pair :=
  ⟨witnessId,"fixture-checker","fixture-task",d,
    ⟨"fixture-task","A","first",[97],[99]⟩,
    ⟨"fixture-task","B","second",[97,98],[99,100,101]⟩⟩

theorem missing_run (d : Submission) : feedback none (sample d) = none :=
  no_hit (fun h => nomatch h)

theorem corrupt_replay (d : Submission) (p : Pair) (wrong : p.checker ≠ "fixture-checker") :
    feedback (some p) (sample d) = none :=
  no_hit (fun h => wrong (congrArg Pair.checker (Option.some.inj h)))

theorem preserve_key (ed : String) (p : Proposed) :
    reread (pack (one ed p)) = some (one ed p) :=
  round_trip _

theorem version_required (ed other : String) (p q : Proposed)
    (changedId : ed ≠ other) :
    pack (one ed p) ≠ pack (one other q) :=
  fun h => changedId (precise (ArchivePolicy.lossless h)).1

theorem proposal_required (ed other : String) (p q : Proposed)
    (changedItem : p ≠ q) :
    pack (one ed p) ≠ pack (one other q) :=
  fun h => changedItem (precise (ArchivePolicy.lossless h)).2

/-- An altered first byte leaves the identifier, digest and length intact. -/
def swappedByte : Bool :=
  match paragraphs with
  | [] => false
  | h :: t =>
    let x := {h with content := 88 :: h.content.drop 1}
    x.content.length == h.content.length &&
      (Register.bind (x :: t)).isSome && (forward (x :: t)).isNone

def replayTrial (d : Submission) : Bool :=
  let p := sample d
  let revise := fun s => {p with output := s}
  let shorten := {p with left := {p.left with proof := []}}
  let noClause := {p with right := {p.right with clause := []}}
  let otherTask := {p with left := {p.left with scope := "foreign"}}
  let alias := {p with right := {p.right with key := p.left.key}}
  let noText := revise {d with reconstruction := d.reconstruction.drop 1}
  let noRule := revise {d with rows := d.rows.drop 1}
  feedback (some p) p == some (⟨2,2⟩,⟨2,5⟩) &&
  (feedback none p).isNone &&
  (feedback (some p) {p with checker := "other"}).isNone &&
  (feedback (some p) {p with witness := "other"}).isNone &&
  (feedback (some p) {p with left := {p.left with proof := [98]}}).isNone &&
  (feedback (some p) {p with right := {p.right with clause := [99,100,102]}}).isNone &&
  (feedback (some shorten) shorten).isNone && (feedback (some noClause) noClause).isNone &&
  (feedback (some alias) alias).isNone && (feedback (some otherTask) otherTask).isNone &&
  (feedback (some noText) noText).isNone && (feedback (some noRule) noRule).isNone

def archiveTrial : Bool :=
  match Transcription.read paragraphs with
  | none => false
  | some xs =>
    let keys := book witnessId xs
    let words := Register.replay xs
    let rs := encode xs
    xs.length == 139 && (xs.flatMap Register.Joined.parts).length == 251 &&
    words.flatten.length == 42669 && words == paragraphs.map Source.content &&
    rs.length == 410 && (forward paragraphs == some rs) &&
    rs.map reread == keys.map some && inverse rs == some words &&
    replayTrial ⟨rs,words⟩ &&
      match rs with
      | a :: b :: rest =>
        let old := {a with place := {a.place with edition := "other"}}
        let broken := {a with tape := {a.tape with body := []}}
        (unpack broken).isNone &&
        (inverse (broken :: b :: rest)).isNone &&
        (inverse (old :: b :: rest)).isNone &&
        (inverse (b :: a :: rest)).isNone &&
        (inverse (a :: a :: rest)).isNone &&
        (inverse (a :: rs)).isNone &&
        (inverse (b :: rest)).isNone &&
        (inverse []).isNone
      | _ => false

#guard swappedByte
#guard archiveTrial
#guard (forward []).isNone

end IPFSLogic.Constitution.ArchiveExamples

#print axioms IPFSLogic.Constitution.ArchiveExamples.missing_run
#print axioms IPFSLogic.Constitution.ArchiveExamples.corrupt_replay
#print axioms IPFSLogic.Constitution.ArchiveExamples.preserve_key
#print axioms IPFSLogic.Constitution.ArchiveExamples.version_required
#print axioms IPFSLogic.Constitution.ArchiveExamples.proposal_required
end VerifyArchiveExamples

section VerifyDefinitionReference

/- Examples of the lookup and the abstention policy. All sources, answers
   and scopes are synthetic. -/
set_option autoImplicit false
set_option maxRecDepth 16000
set_option maxHeartbeats 5000000
namespace IPFSLogic.Tests.DefinitionReference
open USCode USCode.Surface USCode.DefinitionMention
open USCode.DefinitionConsensus
open USCode.DefinitionMatch (locate)
open USCode.DefinitionReference (apart calls target)

def v (lo : Nat) (s : String) : View :=
  ⟨⟨"v1","doc",lo,lo+s.utf8ByteSize⟩,w s⟩
def originView := v 0 "§ “soil” includes sand or clay; more."
def useView := v 64 "§ soil, subsoil. Soil?"
def bothViews := [originView,useView]
def linksHere := calls bothViews
def question : Question := ⟨⟨useView.place,3,w "soil"⟩,2,5,8,11⟩
def sample : StatuteIndex.Source := ⟨"v1","doc",originView.body ++ List.replicate
  (64-originView.body.length) 32 ++ useView.body⟩

theorem head_forms : locate (w "soil") (w "soil; soil, Soil subsoil soils soil") = [0,6,31] := by decide
theorem separators : locate (w "x") (w "x-x x'x (x) [x] {x}!x") = [9,13,17,20] := by decide
theorem empty_terms : locate [] (w "a b") = [] := by decide
theorem nested : locate (w "x x") (w "x x x") = [0,2] := by decide
theorem utf : locate (w "é") (w "¶ é [é]") = [3,7] := by decide
theorem fragmented : calls [originView,v 64 "so",v 66 "il"] = [] := by decide
theorem twice : linksHere.length = 2 := by decide
theorem same_target : linksHere.map (fun x => target x.source) =
    [⟨"v1","doc",67,71⟩,⟨"v1","doc",67,71⟩] := by decide
theorem preserve_origin : linksHere.map (fun x => x.reading.address.ordinal) = [0,1] := by decide
theorem both_ways : (calls [useView,originView]) = linksHere := by decide
theorem never_same : calls [v 0 "“soil” means soil."] = [] := by decide
theorem clash : ¬apart originView.place (v 10 "soil").place := by decide
theorem edition :
    ¬apart originView.place {useView.place with edition := "v2"} := by decide
theorem physical :
    ¬apart originView.place {useView.place with source := "elsewhere"} := by decide
theorem vacant : resolve [] = none := by decide
theorem unresolved : resolve [.proved true,.unknown] = none := by decide
theorem no_guess : resolve [.outside,.outside] = none := by decide
theorem permit : resolve [.proved false,.outside,.proved false] = some false := by decide
theorem no_majority : resolve [.proved true,.proved true,.proved false] = none := by decide
theorem pending : ballot sample question (fun _ _ => .pending)
    (fun _ _ => none) bothViews = [.unknown,.unknown] := by decide
theorem excluded : answer sample question (fun _ _ => .excluded)
    (fun _ _ => none) bothViews = none := by decide
theorem unpaid : answer sample question (fun _ _ => .applicable)
    (fun _ _ => none) bothViews = none := by decide
theorem first_only : ballot sample question
    (fun _ l => if l.reading.address.ordinal = 0 then .applicable else .excluded)
    (fun _ _ => none) bothViews = [.unknown,.outside] := by decide

open USCode.DefinitionBook USCode.DefinitionTicket
open PremiseReport GateReplay
def line0 := w "“a” means b or c."
def statement : StatuteIndex.Source := ⟨"v1","doc",line0 ++ w " a."⟩
def sourcePlace : Passage.Place := ⟨"v1","doc",0,line0.length⟩
def readingView := v (line0.length+1) "a."
def rows : List View := [⟨sourcePlace,line0⟩,readingView]
def whereAt : Question := ⟨⟨readingView.place,0,w "a"⟩,1,2,3,4⟩
def atom : Goal := .simple ⟨0,.period,false,.equivalent (w "a") (.literal (w "b or c"))⟩
def unionTerm : Goal := .simple ⟨0,.period,false,.equivalent (w "a") (.eitherOf (w "b") (w "c"))⟩
def present (g : Goal) (b : Bool) (p : GateProof.Path) : Argument :=
  let ctx : At := ⟨⟨sourcePlace,line0,g⟩,1,2,3,4⟩
  let reports : List Answer := [ask ctx (ReportTable.index 0) b]
  let task := ticket ctx reports b
  let saved : Cached UnitAt := ⟨task,p⟩
  ⟨line0,reports,b,some saved,
    ⟨[reference atom,reference unionTerm],GateDispatch.submit task (some saved) p⟩⟩
def assumed : Jurisdiction := fun _ _ => .applicable
def reports (b : Bool) : Submission :=
  fun _ l => some (if l.reading.address.ordinal = 0 then present atom b .leaf
    else present unionTerm true (.left .leaf))

theorem paid_pair : ballot statement whereAt assumed (reports true) rows =
    [.proved true,.proved true] := by decide
theorem agreed : answer statement whereAt assumed (reports true) rows = some true := by decide
theorem both_paid : ballot statement whereAt assumed (reports false) rows =
    [.proved false,.proved true] := by decide
theorem opposite : answer statement whereAt assumed (reports false) rows = none := by decide
theorem old_context : answer statement {whereAt with review := 5} assumed
    (reports true) rows = none := by decide
theorem one_cache : answer statement whereAt assumed
    (fun _ _ => some (present atom true .leaf)) rows = none := by decide
theorem missing_proof : answer statement whereAt assumed
    (fun _ l => if l.reading.address.ordinal = 0 then some (present atom true .leaf)
      else none) rows = none := by decide
theorem assume_scope : answer statement whereAt
    (fun _ l => if l.reading.address.ordinal = 0 then .excluded else .applicable)
    (reports false) rows = some true := by decide
theorem open_scope : answer statement whereAt
    (fun _ l => if l.reading.address.ordinal = 0 then .pending else .applicable)
    (reports false) rows = none := by decide

end IPFSLogic.Tests.DefinitionReference

#print axioms IPFSLogic.Tests.DefinitionReference.head_forms
#print axioms IPFSLogic.Tests.DefinitionReference.separators
#print axioms IPFSLogic.Tests.DefinitionReference.empty_terms
#print axioms IPFSLogic.Tests.DefinitionReference.nested
#print axioms IPFSLogic.Tests.DefinitionReference.utf
#print axioms IPFSLogic.Tests.DefinitionReference.fragmented
#print axioms IPFSLogic.Tests.DefinitionReference.twice
#print axioms IPFSLogic.Tests.DefinitionReference.same_target
#print axioms IPFSLogic.Tests.DefinitionReference.preserve_origin
#print axioms IPFSLogic.Tests.DefinitionReference.both_ways
#print axioms IPFSLogic.Tests.DefinitionReference.never_same
#print axioms IPFSLogic.Tests.DefinitionReference.clash
#print axioms IPFSLogic.Tests.DefinitionReference.edition
#print axioms IPFSLogic.Tests.DefinitionReference.physical
#print axioms IPFSLogic.Tests.DefinitionReference.vacant
#print axioms IPFSLogic.Tests.DefinitionReference.unresolved
#print axioms IPFSLogic.Tests.DefinitionReference.no_guess
#print axioms IPFSLogic.Tests.DefinitionReference.permit
#print axioms IPFSLogic.Tests.DefinitionReference.no_majority
#print axioms IPFSLogic.Tests.DefinitionReference.pending
#print axioms IPFSLogic.Tests.DefinitionReference.excluded
#print axioms IPFSLogic.Tests.DefinitionReference.unpaid
#print axioms IPFSLogic.Tests.DefinitionReference.first_only
#print axioms IPFSLogic.Tests.DefinitionReference.paid_pair
#print axioms IPFSLogic.Tests.DefinitionReference.agreed
#print axioms IPFSLogic.Tests.DefinitionReference.both_paid
#print axioms IPFSLogic.Tests.DefinitionReference.opposite
#print axioms IPFSLogic.Tests.DefinitionReference.old_context
#print axioms IPFSLogic.Tests.DefinitionReference.one_cache
#print axioms IPFSLogic.Tests.DefinitionReference.missing_proof
#print axioms IPFSLogic.Tests.DefinitionReference.assume_scope
#print axioms IPFSLogic.Tests.DefinitionReference.open_scope
end VerifyDefinitionReference

section VerifyDefinitionReview

/- Constructed evidence only. The two different clauses share a head
   and each has its own byte address, premise and proof-cache key. -/
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 5000000
namespace IPFSLogic.Tests.DefinitionReview
open USCode USCode.Surface USCode.DefinitionMention USCode.DefinitionBook
open USCode.DefinitionTicket USCode.DefinitionReturns
open USCode.DefinitionConsensus (Question Jurisdiction Argument)
open USCode.DefinitionReference (Link calls)
open USCode.DefinitionDispatch (Review resolve)
open USCode.DefinitionReview (State publish receive)
open PremiseReport GateReplay

def excerpt (lo : Nat) (s : String) : View :=
  ⟨⟨"archive","article",lo,lo+s.utf8ByteSize⟩,w s⟩
def left := excerpt 0 "“x” means y."
def middle := excerpt (left.body.length+1) "x."
def right := excerpt (middle.place.stopByte+1) "“x” means z."
def statute : StatuteIndex.Source :=
  ⟨"archive","article",left.body ++ w " " ++ middle.body ++ w " " ++ right.body⟩
def inputs := [left,middle,right]
def addresses := inputs.map View.place
def question : Question := ⟨⟨middle.place,0,w "x"⟩,5,3,20,9⟩
def allRelevant : Jurisdiction := fun _ _ => .applicable
def inspect : Review := ⟨statute,addresses,inputs,question,allRelevant⟩
def goal (body : String) : Goal :=
  .simple ⟨0,.period,false,.equivalent (w "x") (.literal (w body))⟩
def transfer (v : View) (body : String) (polarity : Bool) : Packet :=
  let g := goal body
  let l : Link := ⟨question.site,⟨⟨v.place,0⟩,g⟩⟩
  let ctx : At := ⟨⟨v.place,v.body,g⟩,5,3,20,9⟩
  let facts : List Answer := [ask ctx (ReportTable.index 0) polarity]
  let task := ticket ctx facts polarity
  let cache : Cached UnitAt := ⟨task,.leaf⟩
  let packet : Argument := ⟨v.body,facts,polarity,some cache,
    ⟨[reference g],GateDispatch.submit task (some cache) .leaf⟩⟩
  ⟨question,l,packet⟩
def a := transfer left "y" true
def b := transfer right "z" true
def c := transfer right "z" false
def d := transfer left "y" false
def wrong : Packet := {b with evidence := a.evidence}
def stale : Packet := {b with task := {question with review := 8}}
def incomplete : Packet :=
  {b with evidence := {b.evidence with reply := {b.evidence.reply with lines := []}}}
def agrees := [a,b]
def commit := publish inspect ⟨agrees,none⟩

theorem roster : DefinitionRoster.windows statute addresses = inputs := by decide
theorem exact_links : calls inputs = [a.request,b.request] := by decide
theorem repeated : DefinitionRoster.ordered statute 0 [left.place,left.place] = false := by decide
theorem reversed : DefinitionRoster.ordered statute 0 [middle.place,left.place] = false := by decide
theorem foreign : DefinitionRoster.ordered statute 0 [{left.place with source := "other"}] = false := by decide
theorem spill : DefinitionRoster.ordered statute 0
    [{right.place with stopByte := right.place.stopByte+1}] = false := by decide
theorem open_input : USCode.DefinitionConsensus.answer statute question allRelevant
    (importAll statute [a]) [left,middle] = some true := by decide
theorem omitted : resolve {inspect with views := [left,middle]} [a] = none := by decide
theorem substituted : resolve {inspect with views := [left,{middle with body := w "q."},right]}
    agrees = none := by decide
theorem repeated_view : resolve {inspect with views := inputs ++ [left]} agrees = none := by decide
theorem false_source : resolve {inspect with source := {statute with material := []}}
    agrees = none := by decide
theorem good : resolve inspect agrees = some true := by decide
theorem negative : resolve inspect [d,c] = some false := by decide
theorem duplicate : resolve inspect [a,a,b,b,a] = some true := by decide
theorem refused : resolve inspect [a,c] = none := by decide
theorem missing : resolve inspect [a] = none := by decide
theorem new_review : resolve {inspect with query := {question with review := 10}} agrees = none := by decide
theorem different_instant : resolve {inspect with query := {question with instant := 21}}
    agrees = none := by decide
theorem stale_task : resolve inspect [a,stale] = none := by decide
theorem older_unrelated : resolve inspect [stale,a,b] = some true := by decide
theorem stale_proof : resolve inspect [a,wrong] = none := by decide
theorem competitor : resolve inspect [a,b,c] = none := by decide
theorem no_majority : resolve inspect [c,b,b,a] = none := by decide
theorem invalid_retry : resolve inspect [a,b,wrong] = none := by decide
theorem bad_ledger : resolve inspect [a,incomplete] = none := by decide
theorem no_scope : resolve {inspect with scope := fun _ _ => .pending} agrees = none := by decide
theorem no_basis : resolve {inspect with scope := fun _ _ => .excluded} agrees = none := by decide
theorem external_scope : resolve {inspect with scope :=
    fun _ l => if l = b.request then .excluded else .applicable} [a,c] = some true := by decide
theorem no_publication : (receive inspect ⟨[],none⟩ agrees).posted = none := by decide
theorem explicit_publication : commit.posted = some true := by decide
theorem suspension : (receive inspect commit [c]).posted = none := by decide
theorem harmless : (receive inspect commit [a]).posted = some true := by decide
theorem after_withdrawal : (publish inspect ⟨[a],none⟩).posted = none := by decide


open USCode.DefinitionReward (award)
def fixed : USCode.DefinitionReward.Request :=
  ⟨a.request,a.evidence.text,a.evidence.reports,a.evidence.premise,a.evidence.cache⟩
def credited := a.evidence.reply
def twice : Reply :=
  {credited with proof := {credited.proof with more := [credited.proof.first]}}
def longClause : Reply :=
  {credited with proof := {credited.proof with copies := [credited.proof.answer]}}
def grade (xs : List Packet) (y : Reply) := award inspect xs fixed y
def best : Option Reward.Fraction → Bool
  | none => false
  | some f => f.numerator == f.denominator
def partialCredit : Option Reward.Fraction → Bool
  | none => false
  | some f => decide (0 < f.numerator ∧ f.numerator < f.denominator)

theorem highest : best (grade [b] credited) = true := by decide
theorem longer_proof : partialCredit (grade [b] twice) = true := by decide
theorem longer_clause : partialCredit (grade [b] longClause) = true := by decide
theorem no_self_award : grade [] credited = none := by decide
theorem no_conflict_award : grade [c] credited = none := by decide
theorem no_empty_award : grade [b] {credited with lines := []} = none := by decide
theorem one_payment : grade [b,b] credited = grade [b] credited := by decide
theorem no_borrow : grade [a,b] incomplete.evidence.reply = none := by decide

end IPFSLogic.Tests.DefinitionReview

#print axioms IPFSLogic.Tests.DefinitionReview.roster
#print axioms IPFSLogic.Tests.DefinitionReview.exact_links
#print axioms IPFSLogic.Tests.DefinitionReview.repeated
#print axioms IPFSLogic.Tests.DefinitionReview.reversed
#print axioms IPFSLogic.Tests.DefinitionReview.foreign
#print axioms IPFSLogic.Tests.DefinitionReview.spill
#print axioms IPFSLogic.Tests.DefinitionReview.open_input
#print axioms IPFSLogic.Tests.DefinitionReview.omitted
#print axioms IPFSLogic.Tests.DefinitionReview.substituted
#print axioms IPFSLogic.Tests.DefinitionReview.repeated_view
#print axioms IPFSLogic.Tests.DefinitionReview.false_source
#print axioms IPFSLogic.Tests.DefinitionReview.good
#print axioms IPFSLogic.Tests.DefinitionReview.negative
#print axioms IPFSLogic.Tests.DefinitionReview.duplicate
#print axioms IPFSLogic.Tests.DefinitionReview.refused
#print axioms IPFSLogic.Tests.DefinitionReview.missing
#print axioms IPFSLogic.Tests.DefinitionReview.new_review
#print axioms IPFSLogic.Tests.DefinitionReview.different_instant
#print axioms IPFSLogic.Tests.DefinitionReview.stale_task
#print axioms IPFSLogic.Tests.DefinitionReview.older_unrelated
#print axioms IPFSLogic.Tests.DefinitionReview.stale_proof
#print axioms IPFSLogic.Tests.DefinitionReview.competitor
#print axioms IPFSLogic.Tests.DefinitionReview.no_majority
#print axioms IPFSLogic.Tests.DefinitionReview.invalid_retry
#print axioms IPFSLogic.Tests.DefinitionReview.bad_ledger
#print axioms IPFSLogic.Tests.DefinitionReview.no_scope
#print axioms IPFSLogic.Tests.DefinitionReview.no_basis
#print axioms IPFSLogic.Tests.DefinitionReview.external_scope
#print axioms IPFSLogic.Tests.DefinitionReview.no_publication
#print axioms IPFSLogic.Tests.DefinitionReview.explicit_publication
#print axioms IPFSLogic.Tests.DefinitionReview.suspension
#print axioms IPFSLogic.Tests.DefinitionReview.harmless
#print axioms IPFSLogic.Tests.DefinitionReview.after_withdrawal
#print axioms IPFSLogic.Tests.DefinitionReview.highest
#print axioms IPFSLogic.Tests.DefinitionReview.longer_proof
#print axioms IPFSLogic.Tests.DefinitionReview.longer_clause
#print axioms IPFSLogic.Tests.DefinitionReview.no_self_award
#print axioms IPFSLogic.Tests.DefinitionReview.no_conflict_award
#print axioms IPFSLogic.Tests.DefinitionReview.no_empty_award
#print axioms IPFSLogic.Tests.DefinitionReview.one_payment
#print axioms IPFSLogic.Tests.DefinitionReview.no_borrow
end VerifyDefinitionReview

section VerifyClausePortfolioCases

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
end VerifyClausePortfolioCases

section VerifyDefinitionScope

/- All paths, times, reviews, statements, and reports in this fixture are
   synthetic. Payability is conditional on the external review supplied. -/
set_option autoImplicit false
set_option backward.match.sparseCases false
set_option maxRecDepth 32000
set_option maxHeartbeats 6000000
namespace IPFSLogic.Tests.DefinitionScope
open USCode USCode.Surface USCode.DefinitionMention USCode.DefinitionBook
open USCode.DefinitionTicket USCode.DefinitionReturns
open USCode.DefinitionConsensus (Question Scope Argument)
open USCode.DefinitionReference (Link calls)
open USCode.DefinitionDispatch (resolve)
open USCode.DefinitionScope (Heading spell encode decode recognize)
open USCode.DefinitionScopeSite (Mark scan)
open USCode.DefinitionScopePair (Pair)
open USCode.DefinitionScopeRegion (Region)
open USCode.DefinitionScopeDocket (Ruling Docket judge)
open USCode.DefinitionScopeFrame (docket book)
open PremiseReport
open GateReplay (Cached)

def excerpt (lo : Nat) (s : String) : View :=
  ⟨⟨"edition","doc",lo,lo+s.utf8ByteSize⟩,w s⟩
def clause := excerpt 0 "In this section, the term “x” means y."
def useSite := excerpt (clause.place.stopByte+1) "x."
def source : StatuteIndex.Source :=
  ⟨"edition","doc",clause.body ++ w " " ++ useSite.body⟩
def views := [clause,useSite]
def roster := views.map View.place
def q : Question := ⟨⟨useSite.place,0,w "x"⟩,5,3,20,9⟩
def g : Goal := .simple ⟨26,.period,false,.equivalent (w "x") (.literal (w "y"))⟩
def l : Link := ⟨q.site,⟨⟨clause.place,0⟩,g⟩⟩
def introText : Heading := ⟨.inUnit,.sectionUnit,.comma⟩
def mark : Mark := ⟨0,introText⟩
def pair : Pair := ⟨mark,.term,l.reading⟩
def sectionA : Region := ⟨.sectionUnit,[2,7],⟨"edition","doc",0,source.material.length⟩⟩
def original : Ruling := ⟨q,l,clause,useSite,pair,sectionA,sectionA,20,25⟩
def splitUnits : Ruling := {original with
  governing := {sectionA with span := clause.place}
  enclosingUse := {sectionA with path := [2,8],span := useSite.place}}
def askFor (rs : List Ruling) (ok : Bool := true) : Docket := ⟨fun _ _ => rs,fun _ _ _ => ok⟩
def selected (r : Ruling) := judge source views (askFor [r]) q l
def issue (rs : List Ruling) := docket source roster views q (askFor rs)
def evidence (positive : Bool) : Packet :=
  let ctx : At := ⟨⟨clause.place,clause.body,g⟩,5,3,20,9⟩
  let facts : List Answer := [ask ctx (ReportTable.index 0) positive]
  let task := ticket ctx facts positive
  let cache : Cached UnitAt := ⟨task,.leaf⟩
  let packet : Argument := ⟨clause.body,facts,positive,some cache,
    ⟨[reference g],GateDispatch.submit task (some cache) .leaf⟩⟩
  ⟨q,l,packet⟩

theorem section_marker : scan clause.body = [mark] := by decide
theorem scope_code : encode introText = w "AGA" := by decide
theorem subsection_code : encode {introText with unit := .subsection} = w "AHA" := by decide
theorem restore_marker : decode (w "AGA") = some introText := by decide
theorem short_code : decode (w "AG") = none := by decide
theorem extra_code : decode (w "AGAA") = none := by decide
theorem wrong_unit : decode (w "AQA") = none := by decide
theorem emdash : scan (w "§é\nAs used in this subtitle—\n") =
    [⟨5,⟨.asUsed,.subtitle,.dash⟩⟩] := by decide
theorem two_lines : scan (w "In this section,\nFor purposes of this chapter:") =
    [mark,⟨17,⟨.purposes,.chapter,.colon⟩⟩] := by decide
theorem not_start : scan (w "Except that In this section,") = [] := by decide
theorem plural : scan (w "In this sections,") = [] := by decide
theorem truncated : scan (w "For purposes of this Act") = [] := by decide
theorem caseSensitive : scan (w "In this act,") = [] := by decide
theorem direct : DefinitionScopePair.all clause = [pair] := by decide
theorem paired : DefinitionScopePair.inverse (DefinitionScopePair.code pair) =
    some clause.body := by decide
theorem exactUse : calls views = [l] := by decide
theorem bare : (DefinitionScopePair.all (excerpt 0 "In this article, “x” means y.")).length
    = 1 := by decide
theorem caveat : DefinitionScopePair.all
    (excerpt 0 "In this section, unless otherwise provided, “x” means y.") = [] := by decide
theorem avoid_list : DefinitionScopePair.all
    (excerpt 0 "For the purposes of this part—\n“x” means y.") = [] := by decide
theorem startsInclusive : selected original = .applicable := by decide
theorem endsExclusive : selected {original with untilExclusive := 20} = .pending := by decide
theorem early : selected {original with since := 21} = .pending := by decide
theorem absent : judge source views (askFor []) q l = .pending := by decide
theorem unapproved : judge source views (askFor [original] false) q l = .pending := by decide
theorem repeated : judge source views (askFor [original,original]) q l = .pending := by decide
theorem conflicting : judge source views (askFor [original,splitUnits]) q l = .pending := by decide
theorem separate : selected splitUnits = .excluded := by decide
theorem incomplete_path : selected {original with governing := {sectionA with path := []}} =
    .pending := by decide
theorem wrong_level : selected {original with governing := {sectionA with level := .subsection}} =
    .pending := by decide
theorem shifted : selected {original with pair := {pair with scope := {mark with start := 1}}} =
    .pending := by decide
theorem different_review : selected {original with question := {q with review := 7}} =
    .pending := by decide
theorem stale_path : selected {original with enclosingUse := {sectionA with path := [2,8]}} =
    .pending := by decide
theorem duplicate_path : selected {splitUnits with enclosingUse :=
    {splitUnits.enclosingUse with path := [2,7]}} = .pending := by decide
theorem lose_heading : selected {original with governing := {sectionA with span :=
    {sectionA.span with firstByte := 1}}} = .pending := by decide
theorem outside_record : selected {original with governing := {sectionA with span :=
    {sectionA.span with stopByte := source.material.length+1}}} = .pending := by decide
theorem frame : book (issue [original]) = [l] := by decide
theorem uncertain : book (issue []) = [] := by decide
theorem positive : resolve (issue [original]) [evidence true] = some true := by decide
theorem negative : resolve (issue [original]) [evidence false] = some false := by decide
theorem no_proof : resolve (issue [original]) [] = none := by decide
theorem disagreement : resolve (issue [original]) [evidence true,evidence false] = none := by decide
theorem missing_review : resolve (issue []) [evidence true] = none := by decide
theorem excluded_only : resolve (issue [splitUnits]) [evidence true] = none := by decide
theorem lost_window : resolve {issue [original] with views := [clause]} [evidence true] =
    none := by decide

open DefinitionScopeProgram (rows build unparsed)
open DefinitionScopeAccounting (represented)
open DefinitionScopeReward (Attempt)
def ambiguous := excerpt 0 "In this section, the term “x” means y or z."
def paragraph := excerpt 18 "§é\nIn this section, the term “x” means y.\nExcept in this case."
def plain := excerpt 30 "Subject to paragraph (3)."
def reverseOf (v : View) := (build v).bind DefinitionScopeProgram.inverse
def count (v : View) := (build v).map fun p => (unparsed p,represented p)
def entries (v : View) := (rows v).map fun x => x.alternatives.length

theorem simple_count : count clause = some (0,clause.body.length) := by decide
theorem no_claim : count plain = some (plain.body.length,0) := by decide
theorem utf8_and_caveat : reverseOf paragraph = some paragraph.body := by decide
theorem untouched : count paragraph = some (paragraph.body.length-clause.body.length,
    clause.body.length) := by decide
theorem both_retained : entries ambiguous = [2] := by decide
theorem single_attachment : entries clause = [1] := by decide
theorem no_tiebreak : count ambiguous = some (ambiguous.body.length-16,16) := by decide
theorem preserved_either : reverseOf ambiguous = some ambiguous.body := by decide
theorem truncated_scope : (DefinitionScopeProgram.check clause []).isSome = false := by decide
theorem overlap : (DefinitionScopeProgram.assemble clause.body 0
    (rows clause ++ rows clause)).isSome = false := by decide

def yes := evidence true
def fixed : DefinitionReward.Request :=
  ⟨yes.request,yes.evidence.text,yes.evidence.reports,yes.evidence.premise,yes.evidence.cache⟩
def selectedTask : DefinitionScopeReward.Task :=
  ⟨askFor [original],source,roster,views,q,[],fixed⟩
def compact : Attempt := ⟨rows clause,clause.body,yes.evidence.reply⟩
def proof := compact.localReply.proof
def repeatedProof : Attempt := {compact with localReply :=
  {compact.localReply with proof := {proof with more := [proof.first]}}}
def repeatedClause : Attempt := {compact with localReply :=
  {compact.localReply with proof := {proof with copies := [proof.answer]}}}
def price := DefinitionScopeReward.score selectedTask
def fullPrice : Option Reward.Fraction → Bool
  | none => false
  | some f => f.numerator == f.denominator
def discounted : Option Reward.Fraction → Bool
  | none => false
  | some f => decide (0 < f.numerator ∧ f.numerator < f.denominator)

theorem highest : fullPrice (price compact) = true := by decide
theorem proof_charge : discounted (price repeatedProof) = true := by decide
theorem clause_charge : discounted (price repeatedClause) = true := by decide
theorem omit_label : price {compact with actions := []} = none := by decide
theorem duplicate_label : price {compact with actions := rows clause ++ rows clause} = none := by decide
theorem lost_alternatives : price {compact with actions :=
    ((rows clause).map (fun e => {e with alternatives := []}))} = none := by decide
theorem wrong_letter : price {compact with reverse := w "In this section, the term “x” means z."} =
    none := by decide
theorem body_only : price {compact with reverse := w "“x” means y."} = none := by decide
theorem no_payment_for_pending : DefinitionScopeReward.score
    {selectedTask with review := askFor []} compact = none := by decide
theorem no_payment_for_conflict : DefinitionScopeReward.score
    {selectedTask with peers := [evidence false]} compact = none := by decide
theorem no_payment_for_stale_review : DefinitionScopeReward.score
    {selectedTask with query := {q with review := 10}} compact = none := by decide
theorem no_payment_for_omitted_reference : price {compact with localReply :=
    {compact.localReply with lines := []}} = none := by decide

end IPFSLogic.Tests.DefinitionScope

#print axioms IPFSLogic.Tests.DefinitionScope.section_marker
#print axioms IPFSLogic.Tests.DefinitionScope.scope_code
#print axioms IPFSLogic.Tests.DefinitionScope.subsection_code
#print axioms IPFSLogic.Tests.DefinitionScope.restore_marker
#print axioms IPFSLogic.Tests.DefinitionScope.short_code
#print axioms IPFSLogic.Tests.DefinitionScope.extra_code
#print axioms IPFSLogic.Tests.DefinitionScope.wrong_unit
#print axioms IPFSLogic.Tests.DefinitionScope.emdash
#print axioms IPFSLogic.Tests.DefinitionScope.two_lines
#print axioms IPFSLogic.Tests.DefinitionScope.not_start
#print axioms IPFSLogic.Tests.DefinitionScope.plural
#print axioms IPFSLogic.Tests.DefinitionScope.truncated
#print axioms IPFSLogic.Tests.DefinitionScope.caseSensitive
#print axioms IPFSLogic.Tests.DefinitionScope.direct
#print axioms IPFSLogic.Tests.DefinitionScope.paired
#print axioms IPFSLogic.Tests.DefinitionScope.exactUse
#print axioms IPFSLogic.Tests.DefinitionScope.bare
#print axioms IPFSLogic.Tests.DefinitionScope.caveat
#print axioms IPFSLogic.Tests.DefinitionScope.avoid_list
#print axioms IPFSLogic.Tests.DefinitionScope.startsInclusive
#print axioms IPFSLogic.Tests.DefinitionScope.endsExclusive
#print axioms IPFSLogic.Tests.DefinitionScope.early
#print axioms IPFSLogic.Tests.DefinitionScope.absent
#print axioms IPFSLogic.Tests.DefinitionScope.unapproved
#print axioms IPFSLogic.Tests.DefinitionScope.repeated
#print axioms IPFSLogic.Tests.DefinitionScope.conflicting
#print axioms IPFSLogic.Tests.DefinitionScope.separate
#print axioms IPFSLogic.Tests.DefinitionScope.incomplete_path
#print axioms IPFSLogic.Tests.DefinitionScope.wrong_level
#print axioms IPFSLogic.Tests.DefinitionScope.shifted
#print axioms IPFSLogic.Tests.DefinitionScope.different_review
#print axioms IPFSLogic.Tests.DefinitionScope.stale_path
#print axioms IPFSLogic.Tests.DefinitionScope.duplicate_path
#print axioms IPFSLogic.Tests.DefinitionScope.lose_heading
#print axioms IPFSLogic.Tests.DefinitionScope.outside_record
#print axioms IPFSLogic.Tests.DefinitionScope.frame
#print axioms IPFSLogic.Tests.DefinitionScope.uncertain
#print axioms IPFSLogic.Tests.DefinitionScope.positive
#print axioms IPFSLogic.Tests.DefinitionScope.negative
#print axioms IPFSLogic.Tests.DefinitionScope.no_proof
#print axioms IPFSLogic.Tests.DefinitionScope.disagreement
#print axioms IPFSLogic.Tests.DefinitionScope.missing_review
#print axioms IPFSLogic.Tests.DefinitionScope.excluded_only
#print axioms IPFSLogic.Tests.DefinitionScope.lost_window
#print axioms IPFSLogic.Tests.DefinitionScope.simple_count
#print axioms IPFSLogic.Tests.DefinitionScope.no_claim
#print axioms IPFSLogic.Tests.DefinitionScope.utf8_and_caveat
#print axioms IPFSLogic.Tests.DefinitionScope.untouched
#print axioms IPFSLogic.Tests.DefinitionScope.both_retained
#print axioms IPFSLogic.Tests.DefinitionScope.single_attachment
#print axioms IPFSLogic.Tests.DefinitionScope.no_tiebreak
#print axioms IPFSLogic.Tests.DefinitionScope.preserved_either
#print axioms IPFSLogic.Tests.DefinitionScope.truncated_scope
#print axioms IPFSLogic.Tests.DefinitionScope.overlap
#print axioms IPFSLogic.Tests.DefinitionScope.highest
#print axioms IPFSLogic.Tests.DefinitionScope.proof_charge
#print axioms IPFSLogic.Tests.DefinitionScope.clause_charge
#print axioms IPFSLogic.Tests.DefinitionScope.omit_label
#print axioms IPFSLogic.Tests.DefinitionScope.duplicate_label
#print axioms IPFSLogic.Tests.DefinitionScope.lost_alternatives
#print axioms IPFSLogic.Tests.DefinitionScope.wrong_letter
#print axioms IPFSLogic.Tests.DefinitionScope.body_only
#print axioms IPFSLogic.Tests.DefinitionScope.no_payment_for_pending
#print axioms IPFSLogic.Tests.DefinitionScope.no_payment_for_conflict
#print axioms IPFSLogic.Tests.DefinitionScope.no_payment_for_stale_review
#print axioms IPFSLogic.Tests.DefinitionScope.no_payment_for_omitted_reference
end VerifyDefinitionScope

section VerifyDefinitionScopeDecode

/- All passages and reviews in this fixture are invented. -/
set_option autoImplicit false
set_option backward.match.sparseCases false
set_option maxRecDepth 32000
set_option maxHeartbeats 6000000
namespace IPFSLogic.Tests.DefinitionScopeDecode
open USCode USCode.Surface
open USCode.DefinitionMention (View)
open USCode.DefinitionScopeProgram (labels unparsed)
open USCode.DefinitionScopeDecode (symbol target generate)
open USCode.DefinitionScopeReadback (accept restore rewrite)
open USCode.DefinitionScopeFormula (extract reify)
open USCode.DefinitionScopeReturn (Output submit)

def view (s : String) : View := ⟨⟨"trial","record",9,9+s.utf8ByteSize⟩,w s⟩
def body := view "In this section, the term “x” means y."
def dual := view "In this section, “x” means y and z."
def covered := view "β\nIn this section, “x” means y or z.\nExcept on Monday.\n"
def other := view "As used in this Act—"
def unknown := view "See In this section, “x” means y."
def only := view "In this section:"
def bank : Text := [1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123,124,125,126,127,128,129,130,131,132,133,134,135,136,137,138,139,140,141,142,143,144,145,146,147,148,149,150,151,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,167,168,169,170,171,172,173,174,175,176,177,178,179,180,181,182,183,184,185,186,187,188,189,190,191,192]
def swapped : Text := bank.take 18 ++ [22] ++ bank.drop 19
def bad : Text := 0 :: bank.drop 1
def shortened : Text := bank.take 191

def recover (v : View) (f : Text) (r : Text := bank) :=
  (accept v f r).bind (restore r)

def counts (v : View) (f : Text) :=
  (accept v f bank).map fun p =>
    (unparsed p,DefinitionScopeAccounting.represented p,(labels p).map (fun l => l.alternatives.length))

def forms (v : View) (f : Text) :=
  (accept v f bank).map fun p =>
    (labels p).flatMap fun row => row.alternatives.map fun a =>
      (extract a).bind fun r =>
        if reify r = some a then DefinitionBook.read r.statement else none

theorem code_section : target body = [19] := by decide
theorem first_and_final_lf : target covered = [0,19,0,0] := by decide
theorem last_code : target other = [192] := by decide
theorem too_large : symbol 192 = none := by decide
theorem no_interior : target unknown = [0] := by decide
theorem plain : recover unknown [0] = some unknown.body := by decide
theorem no_phantom : recover unknown [19] = none := by decide
theorem standalone : recover only [20] = some only.body := by decide
theorem correct : recover body [19] = some body.body := by decide
theorem exactly : counts body [19] = some (0,body.body.length,[1]) := by decide
theorem wrong_end : recover body [20] = none := by decide
theorem wrong_unit : recover body [22] = none := by decide
theorem missing : recover body [0] = none := by decide
theorem empty : recover body [] = none := by decide
theorem extra_negative : recover body [19,0] = none := by decide
theorem out_of_range : recover body [193] = none := by decide
theorem cut : recover body [19] shortened = none := by decide
theorem extended : recover body [19] (bank++[1]) = none := by decide
theorem illegal_unused : recover body [19] bad = none := by decide
theorem reverse_heading : recover body [19] swapped = none := by decide
theorem reverse_ambiguous : recover dual [19] swapped = none := by decide
theorem ambiguous : counts dual [19] = some (dual.body.length-16,16,[2]) := by decide
theorem utf8 : recover covered [0,19,0,0] = some covered.body := by decide
theorem lost_final : recover covered [0,19,0] = none := by decide
theorem start_shift : recover covered [19,0,0,0] = none := by decide
theorem both : forms dual [19] = some ((DefinitionBook.plans dual.body).map some) := by decide
theorem sole : forms body [19] = some ((DefinitionBook.plans body.body).map some) := by decide
theorem no_statements : forms only [20] = some [] := by decide
theorem no_body_replacement : counts only [20] = some (0,only.body.length,[0]) := by decide

end IPFSLogic.Tests.DefinitionScopeDecode

#print axioms IPFSLogic.Tests.DefinitionScopeDecode.code_section
#print axioms IPFSLogic.Tests.DefinitionScopeDecode.first_and_final_lf
#print axioms IPFSLogic.Tests.DefinitionScopeDecode.last_code
#print axioms IPFSLogic.Tests.DefinitionScopeDecode.too_large
#print axioms IPFSLogic.Tests.DefinitionScopeDecode.no_interior
#print axioms IPFSLogic.Tests.DefinitionScopeDecode.plain
#print axioms IPFSLogic.Tests.DefinitionScopeDecode.no_phantom
#print axioms IPFSLogic.Tests.DefinitionScopeDecode.standalone
#print axioms IPFSLogic.Tests.DefinitionScopeDecode.correct
#print axioms IPFSLogic.Tests.DefinitionScopeDecode.exactly
#print axioms IPFSLogic.Tests.DefinitionScopeDecode.wrong_end
#print axioms IPFSLogic.Tests.DefinitionScopeDecode.wrong_unit
#print axioms IPFSLogic.Tests.DefinitionScopeDecode.missing
#print axioms IPFSLogic.Tests.DefinitionScopeDecode.empty
#print axioms IPFSLogic.Tests.DefinitionScopeDecode.extra_negative
#print axioms IPFSLogic.Tests.DefinitionScopeDecode.out_of_range
#print axioms IPFSLogic.Tests.DefinitionScopeDecode.cut
#print axioms IPFSLogic.Tests.DefinitionScopeDecode.extended
#print axioms IPFSLogic.Tests.DefinitionScopeDecode.illegal_unused
#print axioms IPFSLogic.Tests.DefinitionScopeDecode.reverse_heading
#print axioms IPFSLogic.Tests.DefinitionScopeDecode.reverse_ambiguous
#print axioms IPFSLogic.Tests.DefinitionScopeDecode.ambiguous
#print axioms IPFSLogic.Tests.DefinitionScopeDecode.utf8
#print axioms IPFSLogic.Tests.DefinitionScopeDecode.lost_final
#print axioms IPFSLogic.Tests.DefinitionScopeDecode.start_shift
#print axioms IPFSLogic.Tests.DefinitionScopeDecode.both
#print axioms IPFSLogic.Tests.DefinitionScopeDecode.sole
#print axioms IPFSLogic.Tests.DefinitionScopeDecode.no_statements
#print axioms IPFSLogic.Tests.DefinitionScopeDecode.no_body_replacement
end VerifyDefinitionScopeDecode

section VerifyAssemblyTransitionCases

/- A fictional four-state roll and abstract ticks. The assigned year
   numbers, reported status and supplied October boundary exercise
   the guards. No tick encodes an actual constitutional event. -/
set_option autoImplicit false
namespace IPFSLogic.Tests.AssemblyTransitionCases
open Constitution Constitution.AssemblyTransition

def clock : Repeal.Calendar :=
  ⟨fun t => 1900+t,fun t => t+7,fun t => t+1,Nat.lt_succ_self⟩

def ballot : Ratification.Docket :=
  ⟨[1,2,3,4],.convention [1,2,3] true,true,.legislatures,.legislatures,
    [1,2,3],1907,false,false,[],[]⟩

def account : Account :=
  ⟨clock,⟨0,7,ballot⟩,1,.yes,fun _ => .yes,fun t => if t = 7 then some 9 else none,9⟩

def session (t : Nat) : ClausePortfolio.Context := ⟨4,.premise,2,3,t,15⟩

theorem exact_threshold_and_deadline :
    Certified account ∧
    Ratification.distinct ballot.ratifiers * 4 = Ratification.distinct ballot.states * 3 ∧
    account.filing.ratification = clock.lastInSevenYears account.filing.submitted :=
  ⟨⟨by decide,by decide,by decide,rfl,rfl,rfl,rfl⟩,rfl,rfl⟩

theorem delayed_switch :
    Scope account 7 .december ∧ Scope account 8 .december ∧
    Scope account 9 .january ∧ ¬Scope account 9 .december ∧ ¬Scope account 28 .december := by
  have valid := exact_threshold_and_deadline.1
  have fresh := at_cutover valid
  exact ⟨at_ratification valid,⟨valid,by decide,(by decide : (8 : Nat) < 9)⟩,fresh,
    fun old => AssemblyTransition.exclusive old fresh,(no_revival fresh (by decide : account.cutover ≤ 28)).2⟩

theorem before_baseline (e : Era) : ¬Scope account 0 e :=
  fun h => (by decide : ¬account.since ≤ 0) h.2.1

theorem unset_calendar (e : Era) (db : CaseReview.Table) :
    ¬Default {account with octoberFifteenFollowing := fun _ => none} e (session 8) db :=
  fun h => nomatch h.1.1.date

theorem mismatched_cutover : ¬Certified {account with cutover := 10} :=
  fun h => (by decide : ¬some (9 : Nat) = some 10) h.date

theorem simultaneous_cutover :
    ¬Certified {account with cutover := 7,octoberFifteenFollowing := fun _ => some 7} :=
  fun h => (Nat.lt_irrefl 7) h.later

theorem no_unattested_status :
    Repeal.timely clock account.filing .legislatures ∧
    ¬Certified {account with status := fun _ => .unknown} ∧
    ¬Certified {account with original := .unknown} :=
  ⟨exact_threshold_and_deadline.1.timely,(fun h => nomatch h.operative),
    (fun h => nomatch h.original)⟩

theorem late_vote :
    let f : Repeal.Filing := ⟨0,8,{ballot with yearMade := 1908}⟩
    Ratification.check f.vote = true ∧
    ¬Certified {account with filing := f,octoberFifteenFollowing := fun _ => some 9} :=
  ⟨by decide,fun h => (by decide : ¬ (8 : Nat) ≤ 7) h.timely.2.2.2.2⟩

theorem duplicate_does_not_supply_quorum :
    let f : Repeal.Filing := ⟨0,7,{ballot with ratifiers := [1,1,2,2]}⟩
    f.vote.ratifiers.length = 4 ∧ Ratification.distinct f.vote.ratifiers = 2 ∧
    ¬Certified {account with filing := f} :=
  ⟨rfl,rfl,fun h => (by decide : ¬ (4 : Nat) * 3 ≤ 2 * 4) (ratifiers h).2.2⟩

theorem off_roll_ratifier :
    let f : Repeal.Filing := ⟨0,7,{ballot with ratifiers := [1,2,5]}⟩
    ¬Certified {account with filing := f} :=
  fun h => (by decide : ¬Ratification.Meets {ballot with ratifiers := [1,2,5]}) h.timely.1

theorem wrong_method_despite_matching_docket :
    let f : Repeal.Filing :=
      ⟨0,7,{ballot with designated := .conventions,observed := .conventions}⟩
    Repeal.timely clock f .conventions ∧ ¬Certified {account with filing := f} :=
  ⟨by decide,fun h => nomatch h.timely.2.1⟩

theorem contrary_method :
    let f : Repeal.Filing := ⟨0,7,{ballot with observed := .conventions}⟩
    ¬Certified {account with filing := f} :=
  fun h => nomatch h.timely.1.2.2.1

theorem one_report {a b : PremiseReport.Report CaseReview.Key Conditions.Probe}
    (seen : a ∈ [b]) : a = b := by
  cases seen with
  | head => rfl
  | tail _ rest => cases rest

theorem explicit_negative {e : Era} {ctx : ClausePortfolio.Context}
    (inRange : Scope account ctx.instant e) :
    Default account e ctx [report e ctx false] := by
  refine day_iff.mpr ⟨inRange,.head _,?_⟩
  intro present
  have impossible : true = false :=
    congrArg (fun a => a.required) (one_report present)
  cases impossible

theorem synthetic_switch_of_default :
    Default account .december (session 8) [report .december (session 8) false] ∧
    Default account .january (session 9) [report .january (session 9) false] ∧
    (dayAt .december).rule.content = Form.fact "meetFirstMondayDecember" ∧
    (dayAt .january).rule.content = Form.fact "meetAtNoonJanuaryThree" :=
  ⟨explicit_negative delayed_switch.2.1,explicit_negative delayed_switch.2.2.1,rfl,rfl⟩

theorem positive_blocks_only_day :
    let db := [report .january (session 9) true]
    let o := evidence .january (session 9) db
    result .january (session 9) db = .inactive ∧ ¬Default account .january (session 9) db ∧
    Eligible account 9 .january (annualAt .january) o ∧
    Eligible account 9 .january (powerAt .january) o := by
  let db := [report .january (session 9) true]
  have other := annual_and_power delayed_switch.2.2.1 (evidence .january (session 9) db)
  refine ⟨appointed (.head _) ?_,appointment_veto (.head _),other.1,other.2.2.2.1⟩
  intro present
  have impossible : false = true :=
    congrArg (fun a => a.required) (one_report present)
  cases impossible

theorem empty_table :
    result .january (session 9) [] = .undecided ∧ ¬Default account .january (session 9) [] :=
  uncertain rfl

theorem opposing_reports :
    let db := [report .january (session 9) false,report .january (session 9) true]
    result .january (session 9) db = .undecided ∧ ¬Default account .january (session 9) db :=
  conflicting (.tail _ (.head _)) (.head _)

theorem content_cannot_establish_absence :
    let ctx := session 9
    let pointOnContent := ClausePortfolio.focus (daySource .january) {ctx with side := .content}
    ¬Default account .january ctx [PremiseReport.ask pointOnContent appointment false] := by
  apply content_only
  intro r mem
  exact congrArg (fun a => a.question.point.source.side) (one_report mem)

theorem stale_generation :
    ¬Default account .january (session 9)
      [report .january {(session 9) with review := 14} false] := by
  intro h
  have bad : (15 : Nat) = 14 :=
    congrArg (fun a => a.question.point.review) (one_report (day_iff.mp h).2.1)
  exact (by decide : (15 : Nat) ≠ 14) bad

theorem previous_era_cannot_fill_new_slot :
    ¬Default account .january (session 9) [report .december (session 9) false] := by
  intro h
  have bad : (169 : Nat) = 165 :=
    congrArg (fun a => a.question.point.source.item.source.locator.stop)
      (one_report (day_iff.mp h).2.1)
  exact (by decide : (169 : Nat) ≠ 165) bad

theorem retained_is_unreviewed (xs : List Register.Joined) (e : Era) :
    ReviewClauses.chosen ⟨Transcription.witnessId,xs,[]⟩
      (CharterIndex.one Transcription.witnessId (dayAt e)) ≠ true :=
  ReviewClauses.need_review _ _ _ (fun missing => nomatch missing)

end IPFSLogic.Tests.AssemblyTransitionCases

#print axioms IPFSLogic.Tests.AssemblyTransitionCases.exact_threshold_and_deadline
#print axioms IPFSLogic.Tests.AssemblyTransitionCases.delayed_switch
#print axioms IPFSLogic.Tests.AssemblyTransitionCases.before_baseline
#print axioms IPFSLogic.Tests.AssemblyTransitionCases.unset_calendar
#print axioms IPFSLogic.Tests.AssemblyTransitionCases.mismatched_cutover
#print axioms IPFSLogic.Tests.AssemblyTransitionCases.simultaneous_cutover
#print axioms IPFSLogic.Tests.AssemblyTransitionCases.no_unattested_status
#print axioms IPFSLogic.Tests.AssemblyTransitionCases.late_vote
#print axioms IPFSLogic.Tests.AssemblyTransitionCases.duplicate_does_not_supply_quorum
#print axioms IPFSLogic.Tests.AssemblyTransitionCases.off_roll_ratifier
#print axioms IPFSLogic.Tests.AssemblyTransitionCases.wrong_method_despite_matching_docket
#print axioms IPFSLogic.Tests.AssemblyTransitionCases.contrary_method
#print axioms IPFSLogic.Tests.AssemblyTransitionCases.one_report
#print axioms IPFSLogic.Tests.AssemblyTransitionCases.explicit_negative
#print axioms IPFSLogic.Tests.AssemblyTransitionCases.synthetic_switch_of_default
#print axioms IPFSLogic.Tests.AssemblyTransitionCases.positive_blocks_only_day
#print axioms IPFSLogic.Tests.AssemblyTransitionCases.empty_table
#print axioms IPFSLogic.Tests.AssemblyTransitionCases.opposing_reports
#print axioms IPFSLogic.Tests.AssemblyTransitionCases.content_cannot_establish_absence
#print axioms IPFSLogic.Tests.AssemblyTransitionCases.stale_generation
#print axioms IPFSLogic.Tests.AssemblyTransitionCases.previous_era_cannot_fill_new_slot
#print axioms IPFSLogic.Tests.AssemblyTransitionCases.retained_is_unreviewed
end VerifyAssemblyTransitionCases

section VerifyCollisionBoundCases

/- Synthetic partition. The ordinary pair is deliberately repeated to
   test multiplicities. These examples make no claim about a real split. -/
set_option autoImplicit false
set_option maxRecDepth 8192
set_option maxHeartbeats 5000000
namespace IPFSLogic.Tests.CollisionBoundCases
open Constitution.CollisionBound

def echo (s : String) := s
def g2 : List Row := [("§","§"),("§","X")]
def g4 : List Row := [("A","A"),("A","B"),("A","C"),("A","D")]
def r2 : List Row := [("R","R"),("S","R")]
def rest : List Row := List.replicate 198 ("O","O")
def held := g2 ++ g4 ++ r2
def reordered : List Row := ("§","X") :: ("§","§") :: (g4 ++ r2 ++ rest)

theorem aligned : reordered.Perm (g2 ++ g4 ++ r2 ++ rest) :=
  List.Perm.swap ("§","§") ("§","X") (g4 ++ r2 ++ rest)

theorem valid : check g2 g4 r2 rest = true := by decide

theorem separated_others : separated held rest = true := by decide

theorem every_decoder (f g : Decoder) :
    reordered.length = 206 ∧ countBoth f g reordered ≤ 201 :=
  split_cap f g aligned valid

theorem eligible_rows (f g : Decoder) :
    held.length = 8 ∧
    tally (withhold held (fun _ => 1)) reordered = 198 ∧
    tally (withhold held (both f g)) reordered ≤ 198 :=
  source_scope f g aligned valid separated_others

/-- Tightness for this synthetic example alone. -/
theorem echo_hits : countBoth echo echo reordered = 201 := by decide

theorem echo_after_mask : tally (withhold held (both echo echo)) reordered = 198 := by
  have kept : tally (both echo echo) rest = 198 := by decide
  exact (masked_total (both echo echo) aligned separated_others).trans kept

theorem reject_bad_groups :
    group .forward [("A","A"),("A","B"),("A","C"),("A","B")] = false ∧
    group .reverse g2 = false ∧ check g2 g4 r2 [] = false ∧
    separated held [("S","R")] = false := by decide

theorem different_utf8 :
    both echo echo ("é","e\u0301") = 0 ∧ both echo echo ("A","a") = 0 := by decide

theorem held_even_if_exact :
    both echo echo ("§","§") = 1 ∧ withhold held (both echo echo) ("§","§") = 0 ∧
    withhold held (fun _ => 7) ("R","R") = 0 := by decide

def registry : IdentityTable :=
  [("first",("§","§")),("other",("§","X")),("tie",("§","§")),("tie",("§","X")),
   ("twice",("§","§")),("twice",("§","§")),("",("§","§"))]

theorem ambiguous_even_if_equal :
    payment registry (some "twice") ("§","§") 1 = 0 ∧
    payment registry (some "tie") ("§","§") 1 = 0 := by decide

theorem context_required :
    payment registry none ("§","§") 1 = 0 ∧
    payment registry (some "") ("§","§") 1 = 0 ∧
    payment registry (some "missing") ("§","§") 1 = 0 ∧
    payment registry (some "other") ("§","§") 1 = 0 ∧
    payment registry (some "first") ("§","§") (both echo echo ("§","§")) = 1 ∧
    payment registry (some "other") ("§","X") (both echo echo ("§","X")) = 0 := by decide

end IPFSLogic.Tests.CollisionBoundCases

#print axioms IPFSLogic.Tests.CollisionBoundCases.aligned
#print axioms IPFSLogic.Tests.CollisionBoundCases.valid
#print axioms IPFSLogic.Tests.CollisionBoundCases.separated_others
#print axioms IPFSLogic.Tests.CollisionBoundCases.every_decoder
#print axioms IPFSLogic.Tests.CollisionBoundCases.eligible_rows
#print axioms IPFSLogic.Tests.CollisionBoundCases.echo_hits
#print axioms IPFSLogic.Tests.CollisionBoundCases.echo_after_mask
#print axioms IPFSLogic.Tests.CollisionBoundCases.reject_bad_groups
#print axioms IPFSLogic.Tests.CollisionBoundCases.different_utf8
#print axioms IPFSLogic.Tests.CollisionBoundCases.held_even_if_exact
#print axioms IPFSLogic.Tests.CollisionBoundCases.ambiguous_even_if_equal
#print axioms IPFSLogic.Tests.CollisionBoundCases.context_required
end VerifyCollisionBoundCases

section VerifyCopyCostCases

/- Synthetic bytes and a proposed rule for testing transport and cost.
   The words and rule are independent fixtures with no legal interpretation. -/
set_option autoImplicit false
set_option maxRecDepth 8192
set_option maxHeartbeats 5000000
namespace IPFSLogic.Tests.CopyCostCases
open Constitution
open Constitution.SourceCopy (Action Payload)
open Constitution.CopyPortfolio (Tape Trial execute footprint price)
open Constitution.CopyCost (Frame Saving fill cost replacement)

theorem decimal_boundaries :
    cost [.copy 9 9 9] = 7 ∧ cost [.copy 10 9 9] = 8 ∧
    cost [.copy 10 10 9] = 9 ∧ cost [.copy 10 10 10] = 10 ∧
    cost [.literal 100 [0,1,58,255]] = 11 := by decide

theorem literal_tie_and_crossover :
    cost [.literal 7 [65,66]] = cost [.copy 0 2 7] ∧
    cost [.copy 0 3 7] < cost [.literal 7 [65,66,67]] ∧
    cost [.literal 7 [65,66,67]] = cost [.copy 10 3 7] := by decide

theorem two_empty_terminators :
    footprint ⟨[],[],false,false⟩ = 2 ∧ footprint ⟨[],[],true,true⟩ = 2 := by decide

-- The rule decodes to A, 1, duty, p:File separated by tabs.
def sample : ClausePortfolio.Source :=
  let piece : Clauses.Slice := ⟨11,[.scope],Form.duty "A" .unconditional (Form.fact "File"),[]⟩
  let para : Clauses.Paragraph := ⟨⟨.article 1,some 1,1⟩,"sample",piece,[]⟩
  let part : Clauses.Interval := ⟨0,piece,[32,100,117,116,121,32,105,102,32,88,46]⟩
  ⟨"trial",para,part,Clauses.project para part piece.first 1,Clauses.first_retained para part⟩

def trial : Trial :=
  let ctx : ClausePortfolio.Context := ⟨8,.premise,3,2,1,4⟩
  let now := ClausePortfolio.request sample ctx [] true
  let old := ClausePortfolio.request sample {ctx with review := 3} [] true
  ⟨sample,ctx,[],true,some .close,CachePortfolio.route ⟨now,.close⟩ ⟨old,.close⟩⟩

def duty : Payload := [100,117,116,121]
def startOps : List Action := [.literal 0 [65,9,49,9]]
def endOps : List Action := [.literal 8 [9,112,58,70,105,108,101]]
def backTail : List Action := [.literal 5 [32,105,102,32,88,46]]
def backOps : List Action := [.literal 0 [32],.copy 4 4 1] ++ backTail
def front : Frame := ⟨startOps,endOps,backOps,true,true⟩
def long : Tape := fill front [.literal 4 duty] .forward
def short : Tape := fill front [.copy 1 4 4] .forward

theorem interior_replacement : Saving trial long short := by
  apply replacement trial front .forward (xs := [.literal 4 duty]) (ys := [.copy 1 4 4])
  · intro data seen
    have same : CopyPortfolio.words trial.source = data := Option.some.inj seen
    rw [← same]
    exact ⟨rfl,rfl,rfl⟩
  · exact (CopyCost.copy_cheaper 1 4 duty).mpr (by decide)

theorem grouped_commands_keep_the_cursor :
    Saving trial (fill front [.literal 4 [100,117],.copy 3 2 6] .forward) short ∧
    SourceCopy.render (CopyPortfolio.words sample)
      (startOps ++ [.copy 1 4 5] ++ endOps) = none := by
  refine ⟨?_,rfl⟩
  apply replacement trial front .forward (xs := [.literal 4 [100,117],.copy 3 2 6])
    (ys := [.copy 1 4 4])
  · intro data seen
    have same : CopyPortfolio.words trial.source = data := Option.some.inj seen
    rw [← same]
    exact ⟨rfl,rfl,rfl⟩
  · decide

theorem exact_costs_and_offsets :
    footprint long = 56 ∧ footprint short = 54 ∧
    execute sample short = some (CopyPortfolio.reference sample) := by
  exact ⟨by decide,by decide,rfl⟩

theorem unchanged_paid_trial_improves :
    0 < (price trial long).numerator ∧
    (price trial long).numerator * (price trial short).denominator <
      (price trial short).numerator * (price trial long).denominator := by
  have paid : 0 < (price trial long).numerator := by decide
  exact ⟨paid,interior_replacement.strict.mpr paid⟩

def back : Frame := ⟨[.literal 0 [32]],backTail,short.forward,true,true⟩

theorem return_edit_at_actual_intermediate :
    Saving trial (fill back [.literal 1 duty] .backward) (fill back [.copy 4 4 1] .backward) := by
  apply replacement trial back .backward (xs := [.literal 1 duty]) (ys := [.copy 4 4 1])
  · intro data seen
    have same : CopyPortfolio.wire sample = data := Option.some.inj seen
    rw [← same]
    exact ⟨rfl,rfl,rfl⟩
  · exact (CopyCost.copy_cheaper 4 1 duty).mpr (by decide)

-- An invalid untouched suffix cannot turn a local byte saving into credit.
def broken : Frame := {front with right := [.copy 11 1 8]}
def badLong : Tape := fill broken [.literal 4 duty] .forward
def badShort : Tape := fill broken [.copy 1 4 4] .forward

theorem failed_copy_stays_zero :
    price trial badLong = ⟨0,1⟩ ∧ price trial badShort = ⟨0,1⟩ := by
  have edit : Saving trial badLong badShort := by
    apply replacement trial broken .forward (xs := [.literal 4 duty]) (ys := [.copy 1 4 4])
    · intro data seen
      have same : CopyPortfolio.words trial.source = data := Option.some.inj seen
      rw [← same]
      exact ⟨rfl,rfl,rfl⟩
    · decide
  have rejected : price trial badLong = ⟨0,1⟩ :=
    CopyPortfolio.bad_copy (leg := .forward) (left := [.literal 0 [65,9,49,9],.literal 4 duty])
      (right := []) (start := 11) (count := 1) (offset := 8) rfl (by decide)
  exact edit.failed (congrArg (fun x : USCode.Reward.Fraction => x.numerator) rejected)

-- A shorter, aligned spelling drops the five interior bytes " if X".
def omitted : Tape :=
  {short with backward := [.literal 0 [32],.copy 4 4 1,.literal 5 [46]]}

theorem qualifier_deleted :
    footprint omitted < footprint short ∧ price trial omitted = ⟨0,1⟩ := by
  refine ⟨by decide,?_⟩
  exact CopyCost.omitted_bytes .backward [32,100,117,116,121] [32,105,102,32,88] [46]
    (by decide) rfl rfl

theorem missing_or_unfinished_reverse :
    price trial {short with backward := []} = ⟨0,1⟩ ∧
    price trial {short with reverseEnd := false} = ⟨0,1⟩ :=
  ⟨CopyCost.missing_reverse rfl (by decide),CopyPortfolio.unfinished (Or.inr rfl)⟩

theorem absent_or_rejected_proof :
    price {trial with proof := none} short = ⟨0,1⟩ ∧
    price {trial with proof := some .leaf} short = ⟨0,1⟩ := by
  constructor
  · apply CopyCost.unsupported_trial
    intro p chosen
    cases chosen
  · decide

def noStale : Trial :=
  {trial with offers := fun slot => match slot with
    | .stale => none
    | .cold => trial.offers .cold
    | .current => trial.offers .current}

theorem no_price_without_stale_offer : price noStale short = ⟨0,1⟩ := by
  apply CopyCost.unsupported_trial
  intro p _
  right
  refine ⟨.stale,?_⟩
  rintro ⟨_,found,_⟩
  cases found

end IPFSLogic.Tests.CopyCostCases

#print axioms IPFSLogic.Tests.CopyCostCases.decimal_boundaries
#print axioms IPFSLogic.Tests.CopyCostCases.literal_tie_and_crossover
#print axioms IPFSLogic.Tests.CopyCostCases.two_empty_terminators
#print axioms IPFSLogic.Tests.CopyCostCases.interior_replacement
#print axioms IPFSLogic.Tests.CopyCostCases.grouped_commands_keep_the_cursor
#print axioms IPFSLogic.Tests.CopyCostCases.exact_costs_and_offsets
#print axioms IPFSLogic.Tests.CopyCostCases.unchanged_paid_trial_improves
#print axioms IPFSLogic.Tests.CopyCostCases.return_edit_at_actual_intermediate
#print axioms IPFSLogic.Tests.CopyCostCases.failed_copy_stays_zero
#print axioms IPFSLogic.Tests.CopyCostCases.qualifier_deleted
#print axioms IPFSLogic.Tests.CopyCostCases.missing_or_unfinished_reverse
#print axioms IPFSLogic.Tests.CopyCostCases.absent_or_rejected_proof
#print axioms IPFSLogic.Tests.CopyCostCases.no_price_without_stale_offer
end VerifyCopyCostCases

section VerifyCopyPortfolioCases

/- Synthetic "§ A" and the ordered fields A, 1, duty, p:File. Only A is
   copied. The reverse leg must fetch it from the actual emitted wire. -/
set_option autoImplicit false
set_option maxRecDepth 8192
set_option maxHeartbeats 5000000
namespace IPFSLogic.Tests.CopyPortfolioCases
open Constitution
open Constitution.CopyPortfolio

def exampleTrial : Trial :=
  let slice : Clauses.Slice := ⟨4,[.scope],Form.duty "A" .unconditional (Form.fact "File"),[]⟩
  let para : Clauses.Paragraph := ⟨⟨.article 1,some 1,1⟩,"sample",slice,[]⟩
  let part : Clauses.Interval := ⟨0,slice,[194,167,32,65]⟩
  let src : ClausePortfolio.Source := ⟨"trial",para,part,
    Clauses.project para part slice.first 1,Clauses.first_retained para part⟩
  let ctx : ClausePortfolio.Context := ⟨8,.premise,3,2,1,4⟩
  let t := ClausePortfolio.request src ctx [] true
  let prior := ClausePortfolio.request src {ctx with review := 3} [] true
  ⟨src,ctx,[],true,some .close,CachePortfolio.route ⟨t,.close⟩ ⟨prior,.close⟩⟩

def fieldsAfterA : SourceCopy.Payload := [9,49,9,100,117,116,121,9,112,58,70,105,108,101]

def direct : Tape :=
  ⟨[.copy 3 1 0,.literal 1 fieldsAfterA],[.literal 0 [194,167,32],.copy 0 1 3],true,true⟩

def divided : Tape :=
  {direct with backward := [.literal 0 [194,167],.literal 2 [32],.copy 0 1 3]}

theorem delimiter_payload :
    encodeAction (.literal 0 [0,1,58,67,76,255]) = [76,48,58,54,58,0,1,58,67,76,255] ∧
    encodeAction (.copy 3 12 0) = [67,51,58,49,50,58,48,58] ∧
    serialize ⟨[],[],false,true⟩ = [0,1] := by decide

-- Correct translations need not reproduce the input by concatenating copies.
theorem partial_source_full_output :
    SourceCopy.frontier 0 direct.forward = none ∧
    base exampleTrial direct = ⟨98304,98304⟩ ∧ footprint direct = 44 ∧
    price exampleTrial direct = ⟨98304,4423680⟩ := by decide

-- Splitting the UTF-8 prefix preserves the original award. The extra literal
-- tag, position, length and delimiters cost another five octets.
theorem equivalent_split :
    base exampleTrial divided = base exampleTrial direct ∧
    footprint divided = 49 ∧ price exampleTrial divided = ⟨98304,4915200⟩ := by decide

theorem no_discount_gain_on_zero :
    let q := {exampleTrial with proof := none}
    price q direct = ⟨0,1⟩ ∧ price q divided = ⟨0,1⟩ ∧
    price {exampleTrial with proof := some .leaf} direct = ⟨0,1⟩ ∧
    price {exampleTrial with offers := fun _ => none} direct = ⟨0,1⟩ := by decide

theorem incomplete_eos :
    price exampleTrial {direct with forwardEnd := false} = ⟨0,1⟩ ∧
    price exampleTrial {direct with reverseEnd := false} = ⟨0,1⟩ := by decide

theorem omitted_payload :
    let short := {direct with forward := [.copy 3 1 0,.literal 1 (fieldsAfterA.take 13)]}
    let missing := {direct with backward := [.literal 0 [194,167,32]]}
    price exampleTrial short = ⟨0,1⟩ ∧ price exampleTrial missing = ⟨0,1⟩ := by decide

theorem zero_width_padding :
    let a := {direct with forward := direct.forward ++ [.copy 0 0 15]}
    let b := {direct with backward := direct.backward ++ [.literal 4 []]}
    price exampleTrial a = ⟨0,1⟩ ∧ price exampleTrial b = ⟨0,1⟩ := by decide

theorem invalid_source_or_destination :
    let past := {direct with forward := [.copy 3 2 0,.literal 1 fieldsAfterA]}
    let gap := {direct with backward := [.literal 0 [194,167,32],.copy 0 1 4]}
    price exampleTrial past = ⟨0,1⟩ ∧ price exampleTrial gap = ⟨0,1⟩ := by decide

-- Substituting B must affect both channels. A reverse interpreter that used
-- the canonical wire instead would incorrectly return the last byte 65.
theorem reverse_consumes_submission :
    let changed := {direct with forward := [.literal 0 [66],.literal 1 fieldsAfterA]}
    (execute exampleTrial.source changed).map (fun out => out.wording.data.toList) =
      some [194,167,32,66] ∧ price exampleTrial changed = ⟨0,1⟩ := by decide

-- The last byte of the predicate changes. The A at offset zero still allows
-- the reverse tape to return the exact wording, with no portfolio credit.
theorem exact_return_wrong_rule :
    let altered := fieldsAfterA.take 13 ++ [100]
    let changed := {direct with forward := [.copy 3 1 0,.literal 1 altered]}
    (execute exampleTrial.source changed).map (fun out => out.wording.data.toList) =
      some [194,167,32,65] ∧ price exampleTrial changed = ⟨0,1⟩ := by decide

end IPFSLogic.Tests.CopyPortfolioCases

#print axioms IPFSLogic.Tests.CopyPortfolioCases.delimiter_payload
#print axioms IPFSLogic.Tests.CopyPortfolioCases.partial_source_full_output
#print axioms IPFSLogic.Tests.CopyPortfolioCases.equivalent_split
#print axioms IPFSLogic.Tests.CopyPortfolioCases.no_discount_gain_on_zero
#print axioms IPFSLogic.Tests.CopyPortfolioCases.incomplete_eos
#print axioms IPFSLogic.Tests.CopyPortfolioCases.omitted_payload
#print axioms IPFSLogic.Tests.CopyPortfolioCases.zero_width_padding
#print axioms IPFSLogic.Tests.CopyPortfolioCases.invalid_source_or_destination
#print axioms IPFSLogic.Tests.CopyPortfolioCases.reverse_consumes_submission
#print axioms IPFSLogic.Tests.CopyPortfolioCases.exact_return_wrong_rule
end VerifyCopyPortfolioCases

section VerifyCopyWireCases

/- Independent wire examples. None of these tapes is offered as proof of
   successful source execution or of a completed review. -/
set_option autoImplicit false
set_option maxRecDepth 8192
set_option maxHeartbeats 5000000
namespace IPFSLogic.Tests.CopyWireCases
open Constitution.SourceCopy (Payload)
open Constitution.CopyPortfolio (Tape serialize)
open Constitution.CopyWire

def mixed : Tape :=
  ⟨[.copy 12 3 0,.literal 3 [0,1,58,67,76,255,195,169]],
   [.literal 0 [194,167],.copy 1 2 2],true,false⟩

/-- "C12:3:0:L3:8:" then eight bytes, flag 1, "L0:2:" then two bytes,
    "C1:2:2:" and flag 0. Includes an isolated 0xff and UTF-8 é and §. -/
def mixedBytes : Payload :=
  [67,49,50,58,51,58,48,58,76,51,58,56,58,0,1,58,67,76,255,195,169,1,
   76,48,58,50,58,194,167,67,49,58,50,58,50,58,0]

theorem exact_layout : serialize mixed = mixedBytes := by decide

theorem binary_literal_and_flags : decode mixedBytes = some mixed := by rfl

theorem empty_legs :
    decode [0,1] = some ⟨[],[],false,true⟩ ∧
    decode [1,0] = some ⟨[],[],true,false⟩ := ⟨rfl,rfl⟩

/-- A genuine zero field survives recovery. The execution layer separately
    rejects zero-width commands, even with both EOS flags set. -/
theorem zero_length_preserved :
    decode [76,48,58,48,58,1,1] = some ⟨[.literal 0 []],[],true,true⟩ := by rfl

theorem leading_zero_rejected :
    candidate [67,48,48,58,49,58,48,58,1,1] =
      some (⟨[.copy 0 1 0],[],true,true⟩,[]) ∧
    decode [67,48,48,58,49,58,48,58,1,1] = none := ⟨rfl,rfl⟩

theorem empty_field_rejected :
    candidate [67,58,49,58,48,58,1,1] = some (⟨[.copy 0 1 0],[],true,true⟩,[]) ∧
    decode [67,58,49,58,48,58,1,1] = none := ⟨rfl,rfl⟩

theorem wrong_decimal_or_delimiter :
    decode [67,43,48,58,49,58,48,58,1,1] = none ∧
    decode [67,48,58,49,58,48,1,1] = none ∧
    decode [76,48,58,255,58,1,1] = none := ⟨rfl,rfl,rfl⟩

theorem literal_cut_checks :
    readAction [76,48,58,57,58,255,1,1] = none ∧
    decode [76,48,58,50,58,65,1,1] = none ∧
    decode [76,48,58,49,58,65,66,1,1] = none := ⟨rfl,rfl,rfl⟩

theorem bad_command_or_missing_leg :
    decode [] = none ∧ decode [1] = none ∧ decode [2,1,1] = none ∧
    decode [0,67,48,58,49,58,48,58] = none := ⟨rfl,rfl,rfl,rfl⟩

theorem third_leg_rejected :
    candidate (mixedBytes ++ [0]) = some (mixed,[0]) ∧
    decode (mixedBytes ++ [0]) = none := by
  rw [← exact_layout]
  exact ⟨pair_prefix mixed [0],reject_suffix mixed [0] (by decide)⟩

theorem concatenated_pairs_rejected :
    decode (mixedBytes ++ mixedBytes) = none := by
  rw [← exact_layout]
  exact reject_suffix mixed (serialize mixed) (by decide)

end IPFSLogic.Tests.CopyWireCases

#print axioms IPFSLogic.Tests.CopyWireCases.exact_layout
#print axioms IPFSLogic.Tests.CopyWireCases.binary_literal_and_flags
#print axioms IPFSLogic.Tests.CopyWireCases.empty_legs
#print axioms IPFSLogic.Tests.CopyWireCases.zero_length_preserved
#print axioms IPFSLogic.Tests.CopyWireCases.leading_zero_rejected
#print axioms IPFSLogic.Tests.CopyWireCases.empty_field_rejected
#print axioms IPFSLogic.Tests.CopyWireCases.wrong_decimal_or_delimiter
#print axioms IPFSLogic.Tests.CopyWireCases.literal_cut_checks
#print axioms IPFSLogic.Tests.CopyWireCases.bad_command_or_missing_leg
#print axioms IPFSLogic.Tests.CopyWireCases.third_leg_rejected
#print axioms IPFSLogic.Tests.CopyWireCases.concatenated_pairs_rejected
end VerifyCopyWireCases

section VerifySourceCopyCases

/- All offsets count octets. These invented examples exercise the byte
   interpreter independently of any model, text encoding or legal reading. -/
set_option autoImplicit false
set_option maxRecDepth 4096
set_option maxHeartbeats 2000000
namespace IPFSLogic.Tests.SourceCopyCases
open Constitution.SourceCopy

-- Place brackets around U+00A7, preserving an embedded zero in the source.
theorem bracketed_section :
    let input := block [65,194,167,0]
    let tape : List Action :=
      [.copy 0 1 0,.literal 1 [91],.copy 1 2 2,.literal 4 [93],.copy 3 1 5]
    let output := block [65,91,194,167,93,0]
    score input output tape true = 1 ∧
    (restore 4 tape output).map (fun b => b.data.toList) = some [65,194,167,0] := by decide

-- Adjacent spans may split a scalar. Concatenation must preserve its spelling.
theorem split_utf8 :
    let input := block [195,169,32,65]
    let tape : List Action := [.copy 0 1 0,.copy 1 3 1]
    score input input tape true = 1 ∧ score input input tape false = 0 ∧
    score input (block [101,204,129,32,65]) tape true = 0 := by decide

-- A destination can reorder words without passing the source partition check.
theorem exchange_words :
    let input := block [65,32,66]
    let output := block [66,32,65]
    let tape : List Action := [.copy 2 1 0,.copy 1 1 1,.copy 0 1 2]
    score input output tape true = 1 ∧ (restore 3 tape output).isNone = true := by decide

-- The literal supplies only the changed initial. The remaining bytes still
-- depend on the actual input, and the initial cannot be recovered by copying.
theorem changed_initial :
    let tape : List Action := [.literal 0 [67],.copy 1 4 1]
    let target := block [67,97,102,195,169]
    score (block [99,97,102,195,169]) target tape true = 1 ∧
    score (block [99,97,102,195,168]) target tape true = 0 ∧
    (restore 5 tape target).isNone = true := by decide

-- The repeated byte conceals both a duplicate source position and a gap.
theorem same_bytes_wrong_origin :
    let input := block [65,65,65]
    let tape : List Action := [.copy 0 2 0,.copy 1 1 2]
    score input input tape true = 1 ∧ frontier 0 tape = none ∧
    (restore 3 tape input).isNone = true := by decide

theorem missing_suffix :
    let input := block [65,66,67]
    let part := block [65,66]
    let tape : List Action := [.copy 0 2 0]
    score input input tape true = 0 ∧ score input part tape true = 1 ∧
    (restore 3 tape part).isNone = true ∧ (restore 2 tape part).isSome = true := by decide

-- Ordinary take would silently shorten this first request to the whole input.
theorem invalid_ranges :
    let input := block [65,66,67]
    (render input [.copy 0 4 0]).isNone = true ∧
    (render input [.copy 3 1 0]).isNone = true ∧
    (render input [.copy 1 0 0]).isNone = true ∧
    (render input [.literal 0 []]).isNone = true := by decide

theorem invalid_destinations :
    let input := block [65,66]
    (render input [.copy 0 2 1]).isNone = true ∧
    (render input [.copy 0 1 0,.copy 1 1 0]).isNone = true ∧
    (render input [.copy 0 1 0,.literal 2 [66]]).isNone = true := by decide

theorem damaged_output :
    let tape : List Action := [.copy 0 1 0,.literal 1 [58],.copy 1 1 2]
    (restore 2 tape (block [65,44,66])).isNone = true ∧
    (restore 2 tape (block [65,58])).isNone = true ∧
    (restore 2 tape (block [65,58,66,0])).isNone = true := by decide

-- Changing a copied byte yields a different source. Reversal alone cannot
-- authenticate a particular source without the independent byte comparison.
theorem changed_copy :
    let tape : List Action := [.copy 0 1 0,.literal 1 [58],.copy 1 1 2]
    let altered := block [90,58,66]
    score (block [65,66]) altered tape true = 0 ∧
    (restore 2 tape altered).map (fun b => b.data.toList) = some [90,66] := by decide

end IPFSLogic.Tests.SourceCopyCases

#print axioms IPFSLogic.Tests.SourceCopyCases.bracketed_section
#print axioms IPFSLogic.Tests.SourceCopyCases.split_utf8
#print axioms IPFSLogic.Tests.SourceCopyCases.exchange_words
#print axioms IPFSLogic.Tests.SourceCopyCases.changed_initial
#print axioms IPFSLogic.Tests.SourceCopyCases.same_bytes_wrong_origin
#print axioms IPFSLogic.Tests.SourceCopyCases.missing_suffix
#print axioms IPFSLogic.Tests.SourceCopyCases.invalid_ranges
#print axioms IPFSLogic.Tests.SourceCopyCases.invalid_destinations
#print axioms IPFSLogic.Tests.SourceCopyCases.damaged_output
#print axioms IPFSLogic.Tests.SourceCopyCases.changed_copy
end VerifySourceCopyCases

section VerifyTrainingCollisionsCases

/- Exact wording and proposed wire for the 206 fit rows only.
   Pinned lesson SHA256 5f66fa43fab964920a9b178e3f1b2209104ce49dbfee05959302b08805d345c8.
   Each comment is a zero-based row offset before regrouping.
   This is a collision bound, without an interpretation of these rules. -/
set_option autoImplicit false
set_option maxRecDepth 8192
set_option maxHeartbeats 7000000
namespace IPFSLogic.Tests.TrainingCollisions
open IPFSLogic.Constitution.CollisionBound

def first : List Row := [
  ("Congress shall have power to enforce this article by appropriate legislation.", "Congress\t1\tpower\tp:enforceNineteenthAmendmentByAppropriateLegislation"), -- 16
  ("Congress shall have power to enforce this article by appropriate legislation.", "Congress\t1\tpower\tp:enforceThirteenthAmendmentByAppropriateLegislation") -- 17
]

def second : List Row := [
  ("The Congress shall have power to enforce this article by appropriate legislation.", "Congress\t1\tpower\tp:enforceFifteenthAmendmentByAppropriateLegislation"), -- 73
  ("The Congress shall have power to enforce this article by appropriate legislation.", "Congress\t1\tpower\tp:enforceTwentyFourthAmendmentByAppropriateLegislation"), -- 74
  ("The Congress shall have power to enforce this article by appropriate legislation.", "Congress\t1\tpower\tp:enforceTwentySixthAmendmentByAppropriateLegislation"), -- 75
  ("The Congress shall have power to enforce this article by appropriate legislation.", "Congress\t1\tpower\tp:enforceTwentyThirdAmendmentByAppropriateLegislation") -- 76
]

def inverse : List Row := [
  ("The President of the Senate shall, in the Presence of the Senate and House of Representatives, open all the Certificates, and the Votes shall then be counted. ", "SenatePresident\t1\tduty\tp:openAllCertificatesInPresenceOfBothHouses\nVoteCountingAuthority\tp:certificatesOpened\tduty\tp:countVotesThen"), -- 89
  ("the President of the Senate shall, in the presence of the Senate and House of Representatives, open all the certificates and the votes shall then be counted; -- ", "SenatePresident\t1\tduty\tp:openAllCertificatesInPresenceOfBothHouses\nVoteCountingAuthority\tp:certificatesOpened\tduty\tp:countVotesThen") -- 197
]

def others : List Row := [
  ("A Person charged in any State with Treason, Felony, or other Crime, who shall flee from Justice, and be found in another State, shall on Demand of the executive Authority of the State from which he fled, be delivered up, to be removed to the State having Jurisdiction of the Crime.", "ReceivingStateAuthority\tp:chargedInOtherStateWithTreasonFelonyOrCrime p:fledFromJusticeAndFoundHere p:demandFromExecutiveOfStateFled & &\tduty\tp:deliverForRemovalToStateHavingJurisdiction"), -- 0
  ("A number of electors of President and Vice President equal to the whole number of Senators and Representatives in Congress to which the District would be entitled if it were a State, but in no event more than the least populous State; ", "DistrictElectorCount\t1\tstatus\tp:minimumOfHypotheticalStateCongressionalEntitlementAndLeastPopulousStateElectorCount"), -- 1
  ("After one year from the ratification of this article the manufacture, sale, or transportation of intoxicating liquors within, the importation thereof into, or the exportation thereof from the United States and all territory subject to the jurisdiction thereof for beverage purposes is hereby prohibited.", "AnyActor\tp:oneYearAfterRatificationThresholdPassed p:beveragePurpose p:intoxicatingLiquor & &\tbar\tp:manufactureSaleOrTransportWithinUSOrSubjectTerritory p:importIntoOrExportFromUSOrSubjectTerritory |"), -- 2
  ("All Bills for raising Revenue shall originate in the House of Representatives; ", "RevenueBillOriginator\t1\tduty\tp:originateBillInHouseOfRepresentatives"), -- 3
  ("All legislative Powers herein granted shall be vested in a Congress of the United States, ", "Congress\tp:legislativePowerGrantedHerein\tpower\tp:exerciseLegislativePower"), -- 4
  ("And no Person holding any Office of Profit or Trust under them, shall, without the Consent of the Congress, accept of any present, Emolument, Office, or Title, of any kind whatever, from any King, Prince, or foreign State.", "HolderOfUSOfficeOfProfitOrTrust\tp:congressionalConsent ! p:fromKingPrinceOrForeignState &\tbar\tp:acceptAnyPresentEmolumentOfficeOrTitle"), -- 5
  ("And no Person shall be convicted without the Concurrence of two thirds of the Members present.", "ImpeachmentJudgment\tp:conviction\tstatus\ts:senatorsConcurring:senatorsPresent:ge:2:3"), -- 6
  ("And the Congress may by general Laws prescribe the Manner in which such Acts, Records and Proceedings shall be proved, and the Effect thereof. ", "Congress\tp:otherStatePublicActRecordOrJudicialProceeding\tpower\tp:prescribeProofAndEffectByGeneralLaw"), -- 7
  ("And they shall make a List of all the Persons voted for, and of the Number of Votes for each; which List they shall sign and certify, and transmit sealed to the Seat of the Government of the United States, directed to the President of the Senate. ", "ElectorsOfState\t1\tduty\tp:listAllPersonsVotedForWithIndividualTallies\nElectorsOfState\t1\tduty\tp:signCertifyAndSendListSealedToSenatePresidentAtSeatOfGovernment"), -- 8
  ("Before he enter on the Execution of his Office, he shall take the following Oath or Affirmation:—\"", "President\tp:beforeBeginningExecutionOfOffice\tduty\tp:takePrescribedOath p:makePrescribedAffirmation |"), -- 9
  ("But Congress may by a vote of two-thirds of each House, remove such disability.", "Congress\ts:houseForRemoval:houseRemovalDenominator:ge:2:3 s:senateForRemoval:senateRemovalDenominator:ge:2:3 &\tpower\tp:removeDisability"), -- 10
  ("But in all such Cases the Votes of both Houses shall be determined by yeas and Nays, and the Names of the Persons voting for and against the Bill shall be entered on the Journal of each House respectively. ", "EachHouse\tp:billRepassVote\tduty\tp:voteByYeasAndNays p:journalNamesVotingForAndAgainst &"), -- 11
  ("But in chusing the President, the Votes shall be taken by States, the Representation from each State having one Vote; A quorum for this Purpose shall consist of a Member or Members from two thirds of the States, and a Majority of all the States shall be necessary to a Choice. ", "House\tp:contingentPresidentialElection\tduty\tp:voteByState q:votesPerState:eq:1 &\nHouse\tp:contingentPresidentialQuorum\tstatus\ts:statesRepresented:states:ge:2:3\nHouse\tp:contingentPresidentialChoice\tstatus\ts:statesVotingForChosen:states:gt:1:2"), -- 12
  ("But neither the United States nor any State shall assume or pay any debt or obligation incurred in aid of insurrection or rebellion against the United States, or any claim for the loss or emancipation of any slave; but all such debts, obligations and claims shall be held illegal and void.", "UnitedStatesOrState\tp:obligationInAidOfInsurrectionOrRebellionAgainstUS p:claimForLossOrEmancipationOfEnslavedPerson |\tbar\tp:assumeOrPay\nClaimOrDebt\tp:obligationInAidOfInsurrectionOrRebellionAgainstUS p:claimForLossOrEmancipationOfEnslavedPerson |\tstatus\tp:illegal p:void &"), -- 13
  ("But no person constitutionally ineligible to the office of President shall be eligible to that of Vice-President of the United States.", "Person\tp:constitutionallyEligibleForPresidency !\tstatus\tp:eligibleForVicePresidency !"), -- 14
  ("But this Article shall not apply to any person holding the office of President when this Article was proposed by the Congress, and shall not prevent any person who may be holding the office of President, or acting as President, during the term within which this Article becomes operative from holding the office of President or acting as President during the remainder of such term.", "PresidentAtCongressionalProposal\t1\tstatus\tp:subjectToTwentySecond !\nInterpreter\tp:holdingOrActingDuringTermWhenTwentySecondBecomesOperative\tconstruction\tp:twentySecondBarsCompletionOfTerm !"), -- 15
  ("Congress shall make no law respecting an establishment of religion, or prohibiting the free exercise thereof; ", "Congress\t1\tbar\tp:enactLawRespectingEstablishmentOfReligion\nCongress\t1\tbar\tp:enactLawProhibitingFreeExerciseOfReligion"), -- 18
  ("Each House may determine the Rules of its Proceedings, punish its Members for disorderly Behaviour, and, ", "EachHouse\t1\tpower\tp:determineRulesOfProceedings\nEachHouse\tp:memberDisorderlyBehavior\tpower\tp:punishOwnMember"), -- 19
  ("Each House shall keep a Journal of its Proceedings, and from time to time publish the same, excepting such Parts as may in their Judgment require Secrecy; ", "EachHouse\t1\tduty\tp:keepJournalOfProceedings\nEachHouse\tp:journalPart p:houseJudgesSecrecyRequired ! &\tduty\tp:publishFromTimeToTime"), -- 20
  ("Each State shall appoint, in such Manner as the Legislature thereof may direct, a Number of Electors, equal to the whole Number of Senators and Representatives to which the State may be entitled in the Congress: ", "State\t1\tduty\tp:appointElectorsInLegislativelyDirectedManner p:electorCountEqualsTotalCongressionalEntitlement &\nStateLegislature\t1\tpower\tp:directMannerOfElectorAppointment"), -- 21
  ("Every Bill which shall have passed the House of Representatives and the Senate, shall, before it become a Law, be presented to the President of the United States; ", "Congress\tp:billPassedBothHouses\tduty\tp:presentBillToPresidentBeforeBecomingLaw"), -- 22
  ("Every Order, Resolution, or Vote to which the Concurrence of the Senate and House of Representatives may be necessary (except on a question of Adjournment) shall be presented to the President of the United States; ", "Congress\tp:orderResolutionOrVoteRequiringBothHouses p:adjournmentQuestion ! &\tduty\tp:presentToPresident"), -- 23
  ("Excessive bail shall not be required, nor excessive fines imposed, nor cruel and unusual punishments inflicted. ", "BailAuthority\t1\tbar\tp:requireExcessiveBail\nFiningAuthority\t1\tbar\tp:imposeExcessiveFine\nPunishingAuthority\t1\tbar\tp:inflictCruelAndUnusualPunishment"), -- 24
  ("Full Faith and Credit shall be given in each State to the public Acts, Records, and judicial Proceedings of every other State. ", "State\tp:otherStatePublicActRecordOrJudicialProceeding\tduty\tp:giveFullFaithAndCredit"), -- 25
  ("He shall from time to time give to the Congress Information of the State of the Union, and recommend to their Consideration such Measures as he shall judge necessary and expedient; ", "President\t1\tduty\tp:periodicStateOfUnionInformationToCongress\nPresident\tp:measureJudgedNecessaryAndExpedient\tduty\tp:recommendMeasureToCongress"), -- 26
  ("He shall have Power, by and with the Advice and Consent of the Senate, to make Treaties, provided two thirds of the Senators present concur; ", "President\tp:senateAdviceAndConsent s:senatorsConcurring:senatorsPresent:ge:2:3 &\tpower\tp:makeTreaty"), -- 27
  ("He shall hold his Office during the Term of four Years, and, together with the Vice President, chosen for the same Term, be elected, as follows", "President\t1\tstatus\tq:regularTermYears:eq:4\nVicePresident\t1\tstatus\tq:regularTermYears:eq:4\nPresidentialElectoralProcess\t1\tduty\tp:electPresidentAndVicePresidentUnderSpecifiedProcedure"), -- 28
  ("I do solemnly swear (or affirm) that I will faithfully execute the Office of President of the United States, and will to the best of my Ability, preserve, protect and defend the Constitution of the United States.\" ", "PresidentialUndertaking\t1\tstatus\tp:promiseFaithfulExecution p:promiseBestAbilityToPreserveProtectDefendConstitution &"), -- 29
  ("If a President shall not have been chosen before the time fixed for the beginning of his term, or if the President elect shall have failed to qualify, then the Vice President elect shall act as President until a President shall have qualified; ", "VicePresidentElect\tp:noPresidentChosenBeforeTerm p:presidentElectFailedToQualify | p:presidentQualified ! &\tduty\tp:actAsPresident"), -- 30
  ("If after such Reconsideration two thirds of that House shall agree to pass the Bill, it shall be sent, together with the Objections, to the other House, by which it shall likewise be reconsidered, and if approved by two thirds of that House, it shall become a Law. ", "OriginatingHouse\tp:reconsideredAfterReturn s:repassVotesOrigin:originRepassDenominator:ge:2:3 &\tduty\tp:sendBillAndObjectionsToOtherHouse\nOtherHouse\tp:billAndObjectionsReceivedAfterOriginRepass\tduty\tp:reconsiderBill\nBill\tp:repassAfterReturnInOrder s:repassVotesOrigin:originRepassDenominator:ge:2:3 s:repassVotesOther:otherRepassDenominator:ge:2:3 & &\tstatus\tp:becomesLaw"), -- 31
  ("If any Bill shall not be returned by the President within ten Days (Sundays excepted) after it shall have been presented to him, the Same shall be a Law, in like Manner as if he had signed it, unless the Congress by their Adjournment prevent its Return, in which Case it shall not be a Law.", "Bill\tp:notReturnedWithinTenDaysExcludingSundaysFromPresentation p:congressAdjournmentPreventsReturn ! &\tstatus\tp:becomesLawAsIfSigned\nBill\tp:notReturnedWithinTenDaysExcludingSundaysFromPresentation p:congressAdjournmentPreventsReturn &\tstatus\tp:becomesLaw !"), -- 32
  ("If he approve he shall sign it, ", "President\tp:billPresented p:approvesBill &\tduty\tp:signBill"), -- 33
  ("If the Congress, within twenty-one days after receipt of the latter written declaration, or, if Congress is not in session, within twenty-one days after Congress is required to assemble, determines by two-thirds vote of both Houses that the President is unable to discharge the powers and duties of his office, the Vice President shall continue to discharge the same as Acting President; ", "SectionFourVote\tp:timelyTwoThirdsInabilityDetermination\tstatus\ts:houseForInability:houseInabilityDenominator:ge:2:3 s:senateForInability:senateInabilityDenominator:ge:2:3 &\nSectionFourVote\tp:timelyTwoThirdsInabilityDetermination p:inSession &\tstatus\tq:decisionDaysFromReceipt:le:21\nSectionFourVote\tp:timelyTwoThirdsInabilityDetermination p:inSession ! &\tstatus\tq:decisionDaysFromRequiredAssembly:le:21\nVicePresident\tp:timelySectionFourDispute p:timelyTwoThirdsInabilityDetermination &\tduty\tp:continueAsActingPresident"), -- 34
  ("If, at the time fixed for the beginning of the term of the President, the President elect shall have died, the Vice President elect shall become President. ", "VicePresidentElect\tp:presidentialTermStart p:presidentElectAlreadyDied &\tstatus\tp:becomesPresident"), -- 35
  ("Immediately after they shall be assembled in Consequence of the first Election, they shall be divided as equally as may be into three Classes. ", "Senate\tp:initialAssemblyAfterFirstElection\tduty\tq:classes:eq:3 p:divideImmediatelyAsEquallyAsPossible &"), -- 36
  ("In Case of the Removal of the President from Office, or of his Death, Resignation, or Inability to discharge the Powers and Duties of the said Office, the Same shall devolve on the Vice President, ", "VicePresident\tp:presidentRemoved p:presidentDied p:presidentResigned p:presidentUnableToDischargeOffice | | |\tstatus\tp:originalDevolutionOnVicePresident"), -- 37
  ("In Suits at common law, where the value in controversy shall exceed twenty dollars, the right of trial by jury shall be preserved, ", "Litigant\tp:suitAtCommonLaw q:controversyDollars:gt:20 &\tright\tp:trialByJury"), -- 38
  ("In all criminal prosecutions, the accused shall enjoy the right to a speedy and public trial, by an impartial jury of the State and district wherein the crime shall have been committed, which district shall have been previously ascertained by law, ", "Accused\tp:criminalProsecution\tright\tp:speedyTrial p:publicTrial &\nAccused\tp:criminalProsecution\tright\tp:impartialJuryFromStateAndDistrictOfOffense p:districtPreviouslyAscertainedByLaw &"), -- 39
  ("In case of the removal of the President from office or of his death or resignation, the Vice President shall become President.", "VicePresident\tp:presidentRemoved p:presidentDied p:presidentResigned | |\tstatus\tp:becomesPresident"), -- 40
  ("In every Case, after the Choice of the President, the Person having the greatest Number of Votes of the Electors shall be the Vice President. But if there should remain two or more who have equal Votes, the Senate shall chuse from them by Ballot the Vice President.", "RemainingCandidate\tp:presidentAlreadyChosen p:uniqueHighestRemainingElectoralVote &\tstatus\tp:becomesVicePresident\nSenate\tp:tieAtHighestRemainingElectoralVote\tduty\tp:chooseVicePresidentByBallotFromTiedCandidates"), -- 41
  ("Judgment in Cases of Impeachment shall not extend further than to removal from Office, and disqualification to hold and enjoy any Office of honor, Trust or Profit under the United States: ", "Senate\tp:impeachmentJudgment\tbar\tp:penaltyBeyondRemovalAndDisqualificationFromFederalOfficeOfHonorTrustOrProfit"), -- 42
  ("Neither House, during the Session of Congress, shall, without the Consent of the other, adjourn for more than three days, nor to any other Place than that in which the two Houses shall be sitting.", "EachHouse\tp:duringCongressSession p:otherHouseConsent ! &\tbar\tq:adjournmentDays:gt:3\nEachHouse\tp:duringCongressSession p:otherHouseConsent ! &\tbar\tp:adjournToPlaceOtherThanJointLocation"), -- 43
  ("Neither slavery nor involuntary servitude, except as a punishment for crime whereof the party shall have been duly convicted, shall exist within the United States, or any place subject to their jurisdiction.", "AnyActor\tp:withinUSOrItsJurisdiction p:punishmentForCrime p:dulyConvictedOfThatCrime & ! &\tbar\tp:maintainSlavery\nAnyActor\tp:withinUSOrItsJurisdiction p:punishmentForCrime p:dulyConvictedOfThatCrime & ! &\tbar\tp:maintainInvoluntaryServitude"), -- 44
  ("No Bill of Attainder or ex post facto Law shall be passed.", "Congress\t1\tbar\tp:passBillOfAttainder\nCongress\t1\tbar\tp:passExPostFactoLaw"), -- 45
  ("No Person except a natural born Citizen, or a Citizen of the United States, at the time of the Adoption of this Constitution, shall be eligible to the Office of President; neither shall any Person be eligible to that Office who shall not have attained to the Age of thirty five Years, and been fourteen Years a Resident within the United States.", "Person\tp:eligibleForPresidency\tstatus\tp:naturalBornCitizen p:usCitizenAtAdoption |\nPerson\tp:eligibleForPresidency\tstatus\tq:ageYears:ge:35\nPerson\tp:eligibleForPresidency\tstatus\tq:yearsUSResidence:ge:14"), -- 46
  ("No Person held to Service or Labour in one State, under the Laws thereof, escaping into another, shall, in Consequence of any Law or Regulation therein, be discharged from such Service or Labour, ", "ReceivingStateAuthority\tp:historicalEscapeFromLegallyCompelledServiceInOtherState\tbar\tp:dischargeByReceivingStateLawOrRegulation"), -- 47
  ("No Person shall be a Representative who shall not have attained to the Age of twenty five Years, and been seven Years a Citizen of the United States, and who shall not, when elected, be an Inhabitant of that State in which he shall be chosen.", "Representative\t1\tstatus\tq:ageYears:ge:25\nRepresentative\t1\tstatus\tq:yearsUSCitizenship:ge:7\nRepresentative\t1\tstatus\tp:inhabitantOfChoosingStateWhenElected"), -- 48
  ("No Person shall be a Senator who shall not have attained to the Age of thirty Years, and been nine Years a Citizen of the United States, and who shall not, when elected, be an Inhabitant of that State for which he shall be chosen.", "Senator\t1\tstatus\tq:ageYears:ge:30\nSenator\t1\tstatus\tq:yearsUSCitizenship:ge:9\nSenator\t1\tstatus\tp:inhabitantOfChoosingStateWhenElected"), -- 49
  ("No Preference shall be given by any Regulation of Commerce or Revenue to the Ports of one State over those of another: ", "FederalRegulator\tp:commerceRegulation p:revenueRegulation |\tbar\tp:preferPortsOfOneStateToAnother"), -- 50
  ("No Senator or Representative shall, during the Time for which he was elected, be appointed to any civil Office under the Authority of the United States, which shall have been created, or the Emoluments whereof shall have been encreased during such time; ", "FederalAppointingAuthority\tp:duringLegislatorsElectedTerm p:federalCivilOfficeCreatedDuringTerm p:emolumentsIncreasedDuringTerm | &\tbar\tp:appointThatLegislatorToThatFederalCivilOffice"), -- 51
  ("No State shall enter into any Treaty, Alliance, or Confederation; grant Letters of Marque and Reprisal; coin Money; emit Bills of Credit; make any Thing but gold and silver Coin a Tender in Payment of Debts; pass any Bill of Attainder, ex post facto Law, or Law impairing the Obligation of Contracts, or grant any Title of Nobility.", "State\t1\tbar\tp:enterTreatyAllianceOrConfederation\nState\t1\tbar\tp:grantLettersOfMarqueAndReprisal\nState\t1\tbar\tp:coinMoney\nState\t1\tbar\tp:emitBillsOfCredit\nState\tp:goldOrSilverCoin !\tbar\tp:makeTenderForDebts\nState\t1\tbar\tp:passBillOfAttainder\nState\t1\tbar\tp:passExPostFactoLaw\nState\t1\tbar\tp:passLawImpairingObligationOfContracts\nState\t1\tbar\tp:grantTitleOfNobility"), -- 52
  ("No State shall, without the Consent of Congress, lay any Duty of Tonnage, keep Troops, or Ships of War in time of Peace, enter into any Agreement or Compact with another State, or with a foreign Power, ", "State\tp:congressionalConsent !\tbar\tp:layTonnageDuty\nState\tp:congressionalConsent ! p:peacetime &\tbar\tp:keepTroopsOrWarships\nState\tp:congressionalConsent !\tbar\tp:agreeOrCompactWithAnotherStateOrForeignPower"), -- 53
  ("No State shall, without the Consent of the Congress, lay any Imposts or Duties on Imports or Exports, except what may be absolutely necessary for executing it's inspection Laws: ", "State\tp:congressionalConsent ! p:absolutelyNecessaryForExecutingInspectionLaws ! &\tbar\tp:layImpostsOrDutiesOnImportsOrExports"), -- 54
  ("No Tax or Duty shall be laid on Articles exported from any State.", "Congress\tp:articlesExportedFromAnyState\tbar\tp:layTaxOrDuty"), -- 55
  ("No Title of Nobility shall be granted by the United States: ", "UnitedStates\t1\tbar\tp:grantTitleOfNobility"), -- 56
  ("No law, varying the compensation for the services of the Senators and Representatives, shall take effect, until an election of Representatives shall have intervened.", "CongressionalServiceCompensationChangeLaw\tp:interveningElectionOfRepresentatives !\tstatus\tp:effective !"), -- 57
  ("No person shall be a Senator or Representative in Congress, or elector of President and Vice-President, or hold any office, civil or military, under the United States, or under any State, who, having previously taken an oath, as a member of Congress, or as an officer of the United States, or as a member of any State legislature, or as an executive or judicial officer of any State, to support the Constitution of the United States, shall have engaged in insurrection or rebellion against the same, or given aid or comfort to the enemies thereof. ", "Person\tp:priorConstitutionSupportOathInListedFederalOrStateCapacity p:engagedInInsurrectionOrRebellionAgainstUS p:gaveAidOrComfortToUSEnemies | p:congressionalDisabilityRemoval ! & &\tstatus\tp:eligibleForCongressPresidentialElectorOrCoveredStateOrUSCivilOrMilitaryOffice !"), -- 58
  ("No person shall be elected to the office of the President more than twice, and no person who has held the office of President, or acted as President, for more than two years of a term to which some other person was elected President shall be elected to the office of the President more than once. ", "PresidentialElectionAuthority\tp:heldPresidencyAtCongressionalProposal !\tbar\tq:timesPersonElectedPresident:gt:2\nPresidentialElectionAuthority\tp:heldPresidencyAtCongressionalProposal ! q:yearsHeldOrActedDuringTermOfAnotherElectedPresident:gt:2 &\tbar\tq:timesPersonElectedPresident:gt:1"), -- 59
  ("No person shall be held to answer for a capital, or otherwise infamous crime, unless on a presentment or indictment of a Grand Jury, except in cases arising in the land or naval forces, or in the Militia, when in actual service in time of War or public danger; ", "ProsecutingAuthority\tp:capitalOrOtherwiseInfamousCharge p:caseArisingInLandOrNavalForces p:caseArisingInMilitia p:actualServiceInWarOrPublicDanger & | ! & p:grandJuryPresentmentOrIndictment ! &\tbar\tp:holdPersonToAnswer"), -- 60
  ("Provided that no Amendment which may be made prior to the Year One thousand eight hundred and eight shall in any Manner affect the first and fourth Clauses in the Ninth Section of the first Article; ", "AmendingAuthority\tq:yearMade:lt:1808\tbar\tp:affectArticleISectionNineFirstClause p:affectArticleISectionNineFourthClause |"), -- 61
  ("Provided, That the legislature of any State may empower the executive thereof to make temporary appointments until the people fill the vacancies by election as the legislature may direct.", "StateLegislature\tp:senateVacancyForState\tpower\tp:authorizeTemporaryExecutiveAppointment\nStateExecutive\tp:senateVacancyForState p:legislativeAuthorization &\tpower\tp:appointTemporarilyUntilPopularElectionAsDirected"), -- 62
  ("Representatives and direct Taxes shall be apportioned among the several States which may be included within this Union, according to their respective Numbers, ", "ApportioningAuthority\tp:includedState\tduty\tp:apportionRepresentativesAndDirectTaxesByRespectiveNumbers"), -- 63
  ("Sections 1 and 2 shall take effect on the 15th day of October following the ratification of this article.", "TwentiethSectionsOneAndTwo\tp:twentiethRatified\tstatus\tp:effectiveOctoberFifteenFollowingRatification"), -- 64
  ("The Citizens of each State shall be entitled to all Privileges and Immunities of Citizens in the several States.", "CitizenOfState\t1\tright\tp:privilegesAndImmunitiesOfCitizensInSeveralStates"), -- 65
  ("The Congress and the several States shall have concurrent power to enforce this article by appropriate legislation.", "Congress\t1\tpower\tp:enforceEighteenthAmendmentByAppropriateLegislation\nState\t1\tpower\tp:enforceEighteenthAmendmentByAppropriateLegislation\nCongressAndStates\t1\tstatus\tp:concurrentEighteenthEnforcementPower"), -- 66
  ("The Congress may by law provide for the case of the death of any of the persons from whom the House of Representatives may choose a President whenever the right of choice shall have devolved upon them, and for the case of the death of any of the persons from whom the Senate may choose a Vice President whenever the right of choice shall have devolved upon them.", "Congress\tp:choiceDevolvedOnHouse\tpower\tp:provideByLawForDeathOfPresidentialChoiceCandidate\nCongress\tp:choiceDevolvedOnSenate\tpower\tp:provideByLawForDeathOfVicePresidentialChoiceCandidate"), -- 67
  ("The Congress may determine the Time of chusing the Electors, and the Day on which they shall give their Votes; which Day shall be the same throughout the United States.", "Congress\t1\tpower\tp:determineElectorSelectionTime\nCongress\t1\tpower\tp:determineElectoralVotingDay\nElectoralVotingDay\t1\tstatus\tp:sameThroughoutUS"), -- 68
  ("The Congress shall assemble at least once in every Year, and such Meeting shall be on the first Monday in December, unless they shall by Law appoint a different Day.", "Congress\t1\tduty\tq:assembliesPerYear:ge:1\nCongress\tp:differentDayAppointedByLaw !\tduty\tp:meetFirstMondayDecember\nCongress\t1\tpower\tp:appointDifferentDayByLaw"), -- 69
  ("The Congress shall assemble at least once in every year, and such meeting shall begin at noon on the 3d day of January, unless they shall by law appoint a different day.", "Congress\t1\tduty\tq:assembliesPerYear:ge:1\nCongress\tp:differentDayAppointedByLaw !\tduty\tp:meetAtNoonJanuaryThree\nCongress\t1\tpower\tp:appointDifferentDayByLaw"), -- 70
  ("The Congress shall have Power to declare the Punishment of Treason, ", "Congress\t1\tpower\tp:declareTreasonPunishment"), -- 71
  ("The Congress shall have Power to dispose of and make all needful Rules and Regulations respecting the Territory or other Property belonging to the United States; ", "Congress\tp:territoryOrOtherUSProperty\tpower\tp:disposeOfOrMakeNeedfulRulesAndRegulations"), -- 72
  ("The Congress shall have power to lay and collect taxes on incomes, from whatever source derived, without apportionment among the several States, and without regard to any census or enumeration.", "Congress\t1\tpower\tp:layAndCollectIncomeTaxesFromAnySourceWithoutApportionmentOrCensus"), -- 77
  ("The Congress, whenever two thirds of both Houses shall deem it necessary, shall propose Amendments to this Constitution, ", "Congress\ts:houseDeemingNecessary:houseProposalDenominator:ge:2:3 s:senateDeemingNecessary:senateProposalDenominator:ge:2:3 &\tduty\tp:proposeAmendments"), -- 78
  ("The District constituting the seat of Government of the United States shall appoint in such manner as the Congress may direct:", "SeatOfGovernmentDistrict\t1\tduty\tp:appointPresidentialElectorsAsDirectedByCongress\nCongress\t1\tpower\tp:directDistrictElectorAppointmentManner"), -- 79
  ("The Electors shall meet in their respective States, and vote by Ballot for two Persons, of whom one at least shall not be an Inhabitant of the same State with themselves. ", "Elector\t1\tduty\tp:meetInOwnState\nElector\t1\tduty\tp:voteByBallot q:personsVotedFor:eq:2 q:personsNotInhabitingElectorState:ge:1 & &"), -- 80
  ("The Electors shall meet in their respective states and vote by ballot for President and Vice-President, one of whom, at least, shall not be an inhabitant of the same state with themselves; ", "Elector\t1\tduty\tp:meetInOwnState\nElector\t1\tduty\tp:voteByBallotForPresidentAndVicePresident q:personsNotInhabitingElectorState:ge:1 &"), -- 81
  ("The House of Representatives shall be composed of Members chosen every second Year by the People of the several States, ", "House\t1\tstatus\tp:membersChosenByPeopleOfSeveralStates q:regularElectionIntervalYears:eq:2 &"), -- 82
  ("The House of Representatives shall chuse their Speaker and other Officers; ", "House\t1\tduty\tp:chooseSpeakerAndOtherOfficers"), -- 83
  ("The Judges, both of the supreme and inferior Courts, shall hold their Offices during good Behaviour, and shall, at stated Times, receive for their Services, a Compensation, which shall not be diminished during their Continuance in Office. ", "ArticleIIIJudge\tp:goodBehavior\tright\tp:holdJudicialOffice\nArticleIIIJudge\t1\tright\tp:compensationAtStatedTimes\nCompensationAuthority\tp:judgeContinuesInOffice\tbar\tp:diminishJudicialCompensation"), -- 84
  ("The Judicial power of the United States shall not be construed to extend to any suit in law or equity, commenced or prosecuted against one of the United States by Citizens of another State, or by Citizens or Subjects of any Foreign State.", "JudicialInterpreter\tp:lawOrEquitySuitAgainstState p:broughtOrProsecutedByCitizenOfAnotherState p:broughtOrProsecutedByForeignCitizenOrSubject | &\tconstruction\tp:withinUSJudicialPower !"), -- 85
  ("The Migration or Importation of such Persons as any of the States now existing shall think proper to admit, shall not be prohibited by the Congress prior to the Year one thousand eight hundred and eight, ", "Congress\tq:calendarYear:lt:1808 p:admissionDeemedProperByThenExistingState &\tbar\tp:prohibitMigrationOrImportationOfPersonsInQuestion"), -- 86
  ("The Number of Representatives shall not exceed one for every thirty Thousand, but each State shall have at Least one Representative; ", "House\t1\tstatus\ts:representatives:apportionmentPopulation:le:1:30000\nState\t1\tstatus\tq:representatives:ge:1"), -- 87
  ("The Person having the greatest Number of Votes shall be the President, if such Number be a Majority of the whole Number of Electors appointed; ", "Candidate\tp:uniqueHighestElectoralVote s:electoralVotes:electorsAppointed:gt:1:2 &\tstatus\tp:becomesPresident"), -- 88
  ("The President shall have Power to fill up all Vacancies that may happen during the Recess of the Senate, by granting Commissions which shall expire at the End of their next Session. ", "President\tp:vacancyHappensDuringSenateRecess\tpower\tp:fillByCommission\nRecessCommission\t1\tstatus\tp:expiresAtEndOfNextSenateSession"), -- 90
  ("The President shall, at stated Times, receive for his Services, a Compensation, which shall neither be encreased nor diminished during the Period for which he shall have been elected, ", "President\t1\tright\tp:receiveServiceCompensationAtStatedTimes\nCompensationAuthority\tp:duringElectedPresidentialPeriod\tbar\tp:increasePresidentialCompensation p:decreasePresidentialCompensation |"), -- 91
  ("The President, Vice President and all civil Officers of the United States, shall be removed from Office on Impeachment for, and Conviction of, Treason, Bribery, or other high Crimes and Misdemeanors. ", "PresidentVicePresidentOrUSCivilOfficer\tp:impeachedAndConvictedForSameCause p:treason p:bribery p:otherHighCrimeOrMisdemeanor | | &\tstatus\tp:removalFromOffice"), -- 92
  ("The Privilege of the Writ of Habeas Corpus shall not be suspended, unless when in Cases of Rebellion or Invasion the public Safety may require it.", "SuspendingAuthority\tp:rebellion p:invasion | p:publicSafetyMayRequireSuspension & !\tbar\tp:suspendHabeasCorpusPrivilege"), -- 93
  ("The Seats of the Senators of the first Class shall be vacated at the Expiration of the second Year, of the second Class at the Expiration of the fourth Year, and of the third Class at the Expiration of the sixth Year, so that one third may be chosen every second Year; ", "FirstClassSeat\tp:initialRotation\tstatus\tq:vacateAtEndOfYear:eq:2\nSecondClassSeat\tp:initialRotation\tstatus\tq:vacateAtEndOfYear:eq:4\nThirdClassSeat\tp:initialRotation\tstatus\tq:vacateAtEndOfYear:eq:6\nSenate\t1\tpurpose\tp:oneThirdChosenBiennially"), -- 94
  ("The Senate of the United States shall be composed of two Senators from each State, chosen by the Legislature thereof, for six Years; ", "State\t1\tstatus\tq:senators:eq:2\nSenator\t1\tstatus\tp:chosenByOwnStateLegislature\nSenator\t1\tstatus\tq:regularTermYears:eq:6"), -- 95
  ("The Senate shall chuse their other Officers, and also a President pro tempore, in the Absence of the Vice President, or when he shall exercise the Office of President of the United States.", "Senate\t1\tduty\tp:chooseOtherOfficers\nSenate\tp:vicePresidentAbsent p:vicePresidentExercisesPresidentialOffice |\tduty\tp:choosePresidentProTempore"), -- 96
  ("The Senate shall have the sole Power to try all Impeachments. ", "Senate\t1\tpower\tp:tryImpeachment\nNonSenateBody\t1\tno:power\tp:tryImpeachment"), -- 97
  ("The Senators and Representatives before mentioned, and the Members of the several State Legislatures, and all executive and judicial Officers, both of the United States and of the several States, shall be bound by Oath or Affirmation, to support this Constitution; ", "CongressMemberStateLegislatorOrFederalOrStateExecutiveOrJudicialOfficer\t1\tduty\tp:oathToSupportConstitution p:affirmationToSupportConstitution |"), -- 98
  ("The Senators and Representatives shall receive a Compensation for their Services, to be ascertained by Law, and paid out of the Treasury of the United States. ", "SenatorOrRepresentative\t1\tright\tp:serviceCompensationSetByLawPaidFromUSTreasury"), -- 99
  ("The Times, Places and Manner of holding Elections for Senators and Representatives, shall be prescribed in each State by the Legislature thereof; ", "StateLegislature\tp:congressionalElectionInState\tduty\tp:prescribeTimesPlacesAndManner"), -- 100
  ("The United States shall guarantee to every State in this Union a Republican Form of Government, and shall protect each of them against Invasion; ", "UnitedStates\tp:stateOfUnion\tduty\tp:guaranteeRepublicanGovernment\nUnitedStates\tp:stateOfUnion\tduty\tp:protectAgainstInvasion"), -- 101
  ("The Vice President of the United States shall be President of the Senate, ", "VicePresident\t1\tstatus\tp:presidentOfSenate"), -- 102
  ("The actual Enumeration shall be made within three Years after the first Meeting of the Congress of the United States, and within every subsequent Term of ten Years, in such Manner as they shall by Law direct. ", "EnumerationAuthority\tp:initialEnumeration\tduty\tq:yearsAfterFirstCongressMeeting:le:3\nEnumerationAuthority\tp:subsequentDecennialTerm\tduty\tp:enumerateWithinTerm\nCongress\t1\tpower\tp:directEnumerationMannerByLaw"), -- 103
  ("The enumeration in the Constitution, of certain rights, shall not be construed to deny or disparage others retained by the people. ", "ConstitutionInterpreter\tp:enumerationOfCertainRights\tconstruction\tp:denialOrDisparagementOfOtherRightsRetainedByPeople !"), -- 104
  ("The executive Power shall be vested in a President of the United States of America. ", "President\t1\tstatus\tp:vestedWithUSExecutivePower"), -- 105
  ("The judicial Power of the United States, shall be vested in one supreme Court, and in such inferior Courts as the Congress may from time to time ordain and establish. ", "FederalJudiciary\t1\tstatus\tq:supremeCourts:eq:1\nSupremeCourt\t1\tstatus\tp:vestedWithUSJudicialPower\nCongress\t1\tpower\tp:ordainAndEstablishInferiorCourts\nInferiorCourt\tp:ordainedAndEstablishedByCongress\tstatus\tp:vestedWithUSJudicialPower"), -- 106
  ("The judicial Power shall extend to all Cases, in Law and Equity, arising under this Constitution, the Laws of the United States, and Treaties made, or which shall be made, under their Authority;—", "FederalJudiciary\tp:caseAtLawOrEquityArisingUnderConstitutionFederalLawOrAuthorizedTreaty\tpower\tp:exerciseJudicialPower"), -- 107
  ("The person having the greatest number of votes as Vice-President, shall be the Vice-President, if such number be a majority of the whole number of Electors appointed, ", "Candidate\tp:greatestVicePresidentialElectoralVote s:vicePresidentialElectoralVotes:electorsAppointed:gt:1:2 &\tstatus\tp:becomesVicePresident"), -- 108
  ("The person having the greatest number of votes for President, shall be the President, if such number be a majority of the whole number of Electors appointed; ", "Candidate\tp:greatestPresidentialElectoralVote s:presidentialElectoralVotes:electorsAppointed:gt:1:2 &\tstatus\tp:becomesPresident"), -- 109
  ("The powers not delegated to the United States by the Constitution, nor prohibited by it to the States, are reserved to the States respectively, or to the people.", "Power\tp:delegatedToUSByConstitution ! p:prohibitedToStatesByConstitution ! &\tstatus\tp:reservedToRespectiveStates p:reservedToPeople |"), -- 110
  ("The right of citizens of the United States to vote in any primary or other election for President or Vice President, for electors for President or Vice President, or for Senator or Representative in Congress, shall not be denied or abridged by the United States or any State by reason of failure to pay any poll tax or other tax.", "UnitedStatesOrState\tp:citizenOfUS p:primaryOrOtherElectionForPresidentVicePresidentElectorsSenatorOrRepresentative p:byReasonOfUnpaidPollOrOtherTax & &\tbar\tp:denyOrAbridgeVotingRight"), -- 111
  ("The right of citizens of the United States to vote shall not be denied or abridged by the United States or by any State on account of sex.", "UnitedStatesOrState\tp:citizenOfUS p:onAccountOfSex &\tbar\tp:denyOrAbridgeVotingRight"), -- 112
  ("The right of citizens of the United States, who are eighteen years of age or older, to vote shall not be denied or abridged by the United States or by any State on account of age.", "UnitedStatesOrState\tp:citizenOfUS q:ageYears:ge:18 p:onAccountOfAge & &\tbar\tp:denyOrAbridgeVotingRight"), -- 113
  ("The terms of the President and Vice President shall end at noon on the 20th day of January, and the terms of Senators and Representatives at noon on the 3d day of January, of the years in which such terms would have ended if this article had not been ratified; and the terms of their successors shall then begin.", "PresidentOrVicePresident\tp:otherwiseExpiringTermYear\tstatus\tp:termEndsAtNoonJanuaryTwenty\nSenatorOrRepresentative\tp:otherwiseExpiringTermYear\tstatus\tp:termEndsAtNoonJanuaryThree\nSuccessor\tp:precedingTermEndsAtSpecifiedTime\tstatus\tp:termBeginsThen"), -- 114
  ("The transportation or importation into any State, Territory, or possession of the United States for delivery or use therein of intoxicating liquors, in violation of the laws thereof, is hereby prohibited.", "AnyActor\tp:intoxicatingLiquorForDeliveryOrUseAtDestination p:violationOfDestinationLaw &\tbar\tp:transportOrImportIntoStateTerritoryOrPossession"), -- 115
  ("The validity of the public debt of the United States, authorized by law, including debts incurred for payment of pensions and bounties for services in suppressing insurrection or rebellion, shall not be questioned. ", "DebtReviewingAuthority\tp:usPublicDebtAuthorizedByLaw\tbar\tp:questionDebtValidity\nDebt\tp:authorizedSuppressionServicePensionOrBountyDebt\tstatus\tp:usPublicDebtAuthorizedByLaw"), -- 116
  ("Thereafter, when the President transmits to the President pro tempore of the Senate and the Speaker of the House of Representatives his written declaration that no inability exists, he shall resume the powers and duties of his office unless the Vice President and a majority of either the principal officers of the executive department or of such other body as Congress may by law provide, transmit within four days to the President pro tempore of the Senate and the Speaker of the House of Representatives their written declaration that the President is unable to discharge the powers and duties of his office. ", "President\tp:afterSectionFourDeclaration p:writtenNoInabilitySentToBoth & p:newJointInabilityDeclarationByRequiredPartiesToBoth q:elapsedDaysToRenewedTransmission:le:4 & ! &\tduty\tp:resumePowersAndDuties"), -- 117
  ("Thereupon Congress shall decide the issue, assembling within forty-eight hours for that purpose if not in session. ", "Congress\tp:timelySectionFourDispute\tduty\tp:decidePresidentialInability\nCongress\tp:timelySectionFourDispute p:inSession ! &\tduty\tq:hoursToAssemble:le:48"), -- 118
  ("They shall in all Cases, except Treason, Felony and Breach of the Peace, be privileged from Arrest during their Attendance at the Session of their respective Houses, and in going to and returning from the same; ", "SenatorOrRepresentative\tp:attendingSession p:travelToOrFromSession | p:treason p:felony p:breachOfPeace | | ! &\timmunity\tp:arrest"), -- 119
  ("This amendment shall not be so construed as to affect the election or term of any Senator chosen before it becomes valid as part of the Constitution.", "ConstitutionInterpreter\tp:senatorChosenBeforeAmendmentValid\tconstruction\tp:seventeenthAffectsThatElectionOrTerm !"), -- 120
  ("This article shall be inoperative unless it shall have been ratified as an amendment to the Constitution by conventions in the several States, as provided in the Constitution, within seven years from the date of the submission hereof to the States by the Congress.", "TwentyFirstAmendment\tp:operative\tstatus\tp:constitutionalStateConventionRatification q:ratificationYearsFromCongressionalSubmission:le:7 &"), -- 121
  ("This article shall be inoperative unless it shall have been ratified as an amendment to the Constitution by the legislatures of the several States, as provided in the Constitution, within seven years from the date of the submission hereof to the States by the Congress.", "EighteenthAmendment\tp:operative\tstatus\tp:constitutionalStateLegislatureRatification q:ratificationYearsFromCongressionalSubmission:le:7 &"), -- 122
  ("This article shall be inoperative unless it shall have been ratified as an amendment to the Constitution by the legislatures of three-fourths of the several States within seven years from the date of its submission to the States by the Congress.", "TwentySecondAmendment\tp:operative\tstatus\ts:ratifyingStateLegislatures:states:ge:3:4 q:ratificationYearsFromCongressionalSubmission:le:7 &"), -- 123
  ("This article shall be inoperative unless it shall have been ratified as an amendment to the Constitution by the legislatures of three-fourths of the several States within seven years from the date of its submission.", "TwentiethAmendment\tp:operative\tstatus\ts:ratifyingStateLegislatures:states:ge:3:4 q:ratificationYearsFromSubmission:le:7 &"), -- 124
  ("To borrow Money on the credit of the United States;", "Congress\t1\tpower\tp:borrowOnUSCredit"), -- 125
  ("To coin Money, regulate the Value thereof, and of foreign Coin, and fix the Standard of Weights and Measures;", "Congress\t1\tpower\tp:coinMoney\nCongress\t1\tpower\tp:regulateValueOfDomesticAndForeignCoin\nCongress\t1\tpower\tp:fixWeightsAndMeasuresStandards"), -- 126
  ("To constitute Tribunals inferior to the supreme Court;", "Congress\t1\tpower\tp:constituteTribunalsInferiorToSupremeCourt"), -- 127
  ("To define and punish Piracies and Felonies committed on the high Seas, and Offences against the Law of Nations;", "Congress\t1\tpower\tp:defineAndPunishPiracyAndFeloniesOnHighSeas\nCongress\t1\tpower\tp:defineAndPunishOffensesAgainstLawOfNations"), -- 128
  ("To establish Post Offices and post Roads;", "Congress\t1\tpower\tp:establishPostOffices\nCongress\t1\tpower\tp:establishPostRoads"), -- 129
  ("To establish an uniform Rule of Naturalization, and uniform Laws on the subject of Bankruptcies throughout the United States;", "Congress\t1\tpower\tp:establishUniformNaturalizationRule\nCongress\t1\tpower\tp:establishUniformBankruptcyLawsThroughoutUS"), -- 130
  ("To exercise exclusive Legislation in all Cases whatsoever, over such District (not exceeding ten Miles square) as may, by Cession of particular States, and the Acceptance of Congress, become the Seat of the Government of the United States, ", "Congress\tp:districtUSSeatOfGovernment q:squareDistrictSideMiles:le:10 p:stateCession p:congressionalAcceptance & & &\tpower\tp:exerciseExclusiveLegislationInAllCases"), -- 131
  ("To make Rules for the Government and Regulation of the land and naval Forces;", "Congress\t1\tpower\tp:makeGovernmentAndRegulationRulesForLandAndNavalForces"), -- 132
  ("To make all Laws which shall be necessary and proper for carrying into Execution the foregoing Powers, and all other Powers vested by this Constitution in the Government of the United States, or in any Department or Officer thereof.", "Congress\tp:necessaryAndProper p:executeForegoingPower p:executeConstitutionalPowerOfUSGovernmentDepartmentOrOfficer | &\tpower\tp:makeImplementingLaw"), -- 133
  ("To provide and maintain a Navy;", "Congress\t1\tpower\tp:provideAndMaintainNavy"), -- 134
  ("To provide for calling forth the Militia to execute the Laws of the Union, suppress Insurrections and repel Invasions;", "Congress\tp:executeUnionLaws p:suppressInsurrections p:repelInvasions | |\tpower\tp:provideForMilitiaCall"), -- 135
  ("To provide for organizing, arming, and disciplining, the Militia, and for governing such Part of them as may be employed in the Service of the United States, ", "Congress\t1\tpower\tp:provideForOrganizingArmingAndDiscipliningMilitia\nCongress\tp:militiaPortionInUSService\tpower\tp:provideForGovernmentOfThatPortion"), -- 136
  ("To raise and support Armies, ", "Congress\t1\tpower\tp:raiseAndSupportArmies"), -- 137
  ("To regulate Commerce with foreign Nations, and among the several States, and with the Indian Tribes;", "Congress\t1\tpower\tp:regulateForeignCommerce\nCongress\t1\tpower\tp:regulateInterstateCommerce\nCongress\t1\tpower\tp:regulateCommerceWithIndianTribes"), -- 138
  ("When sitting for that Purpose, they shall be on Oath or Affirmation. ", "Senator\tp:sittingOnImpeachmentTrial\tduty\tp:underOath p:underAffirmation |"), -- 139
  ("When the President of the United States is tried, the Chief Justice shall preside: ", "ChiefJustice\tp:presidentTriedOnImpeachment\tduty\tp:preside"), -- 140
  ("When vacancies happen in the Representation from any State, the Executive Authority thereof shall issue Writs of Election to fill such Vacancies.", "StateExecutive\tp:vacancyInStateHouseRepresentation\tduty\tp:issueElectionWritToFillVacancy"), -- 141
  ("When vacancies happen in the representation of any State in the Senate, the executive authority of such State shall issue writs of election to fill such vacancies: ", "StateExecutive\tp:senateVacancyForState\tduty\tp:issueElectionWritToFillVacancy"), -- 142
  ("Whenever the President transmits to the President pro tempore of the Senate and the Speaker of the House of Representatives his written declaration that he is unable to discharge the powers and duties of his office, and until he transmits to them a written declaration to the contrary, such powers and duties shall be discharged by the Vice President as Acting President.", "VicePresident\tp:presidentialWrittenInabilityTransmittedToSenatePresidentProTemAndSpeaker p:subsequentWrittenContraryDeclarationTransmittedToBoth ! &\tduty\tp:dischargePresidentialPowersAndDutiesAsActingPresident"), -- 143
  ("Whenever the Vice President and a majority of either the principal officers of the executive departments or of such other body as Congress may by law provide, transmit to the President pro tempore of the Senate and the Speaker of the House of Representatives their written declaration that the President is unable to discharge the powers and duties of his office, the Vice President shall immediately assume the powers and duties of the office as Acting President.", "Congress\t1\tpower\tp:provideOtherBodyByLaw\nVicePresident\tp:vpAndGroupTransmitWrittenPresidentialInabilityToSenatePresidentProTemAndSpeaker s:declaringPrincipalOfficers:principalOfficers:gt:1:2 p:otherBodyProvidedByLaw s:declaringOtherMembers:otherBodyMembers:gt:1:2 & | &\tduty\tp:immediatelyAssumeAsActingPresident"), -- 144
  ("Whenever there is a vacancy in the office of the Vice President, the President shall nominate a Vice President who shall take office upon confirmation by a majority vote of both Houses of Congress.", "President\tp:vicePresidentialVacancy\tduty\tp:nominateVicePresident\nNomineeForVicePresidentialVacancy\ts:houseConfirming:houseConfirmationDenominator:gt:1:2 s:senateConfirming:senateConfirmationDenominator:gt:1:2 &\tstatus\tp:takesOfficeUponConfirmation"), -- 145
  ("[And if the House of Representatives shall not choose a President whenever the right of choice shall devolve upon them, before the fourth day of March next following, then the Vice-President shall act as President, as in the case of the death or other constitutional disability of the President. --]* ", "VicePresident\tp:choiceDevolvedOnHouse p:presidentChosenBeforeFollowingMarchFourth ! &\tduty\tp:actAsPresidentUnderDeathOrDisabilityRule"), -- 146
  ("and all such Laws shall be subject to the Revision and Controul of the Congress.", "Congress\tp:suchStateImportOrExportLaw\tpower\tp:reviseAndControl"), -- 147
  ("and before the Same shall take Effect, shall be approved by him, or being disapproved by him, shall be repassed by two thirds of the Senate and House of Representatives, according to the Rules and Limitations prescribed in the Case of a Bill.", "OrderResolutionOrVote\tp:requiresBothHouses p:adjournmentQuestion ! & p:takesEffect &\tstatus\tp:presidentPreviouslyApproved p:disapprovalAndRepassUnderBillRules s:senateRepass:senateRepassDenominator:ge:2:3 s:houseRepass:houseRepassDenominator:ge:2:3 & & |"), -- 148
  ("and each Senator shall have one Vote.", "Senator\t1\tright\tq:votes:eq:1"), -- 149
  ("and for any Speech or Debate in either House, they shall not be questioned in any other Place.", "SenatorOrRepresentative\tp:speechOrDebateInEitherHouse\timmunity\tp:questioningElsewhere"), -- 150
  ("and he shall nominate, and by and with the Advice and Consent of the Senate, shall appoint Ambassadors, other public Ministers and Consuls, Judges of the supreme Court, and all other Officers of the United States, whose Appointments are not herein otherwise provided for, and which shall be established by Law: ", "President\tp:coveredDiplomatSupremeCourtJudgeOrResidualStatutoryOfficer\tduty\tp:nominateOfficer\nPresident\tp:coveredDiplomatSupremeCourtJudgeOrResidualStatutoryOfficer p:senateAdviceAndConsent &\tduty\tp:appointOfficer"), -- 151
  ("and he shall not receive within that Period any other Emolument from the United States, or any of them.", "President\tp:duringElectedPresidentialPeriod\tbar\tp:receiveOtherEmolumentFromUSOrState"), -- 152
  ("and if Vacancies happen by Resignation, or otherwise, during the Recess of the Legislature of any State, the Executive thereof may make temporary Appointments until the next Meeting of the Legislature, which shall then fill such Vacancies.", "StateExecutive\tp:senateVacancyArisesDuringStateLegislativeRecess\tpower\tp:appointTemporarilyUntilNextStateLegislativeMeeting\nStateLegislature\tp:suchSenateVacancy p:nextLegislativeMeeting &\tduty\tp:fillVacancy"), -- 153
  ("and if no Person have a Majority, then from the five highest on the List the said House shall in like Manner chuse the President. ", "House\tp:presidentialMajority !\tduty\tp:choosePresidentImmediatelyByBallot q:chosenElectoralRank:le:5 &"), -- 154
  ("and if no person have a majority, then from the two highest numbers on the list, the Senate shall choose the Vice-President; a quorum for the purpose shall consist of two-thirds of the whole number of Senators, and a majority of the whole number shall be necessary to a choice. ", "Senate\tp:vicePresidentialMajority !\tduty\tp:chooseVicePresident q:chosenVicePresidentialRank:le:2 &\nSenate\tp:contingentVicePresidentialQuorum\tstatus\ts:senatorsPresent:allSenators:ge:2:3\nSenate\tp:contingentVicePresidentialChoice\tstatus\ts:senatorsConcurring:allSenators:gt:1:2"), -- 155
  ("and if no person have such majority, then from the persons having the highest numbers not exceeding three on the list of those voted for as President, the House of Representatives shall choose immediately, by ballot, the President. But in choosing the President, the votes shall be taken by states, the representation from each state having one vote; a quorum for this purpose shall consist of a member or members from two-thirds of the states, and a majority of all the states shall be necessary to a choice. ", "House\tp:presidentialMajority !\tduty\tp:choosePresidentImmediatelyByBallot q:chosenPresidentialRank:le:3 &\nHouse\tp:contingentPresidentialElection\tduty\tp:voteByState q:votesPerState:eq:1 &\nHouse\tp:contingentPresidentialQuorum\tstatus\ts:statesRepresented:states:ge:2:3\nHouse\tp:contingentPresidentialChoice\tstatus\ts:statesVotingForChosen:states:gt:1:2"), -- 156
  ("and if there be more than one who have such Majority, and have an equal Number of Votes, then the House of Representatives shall immediately chuse by Ballot one of them for President; ", "House\tp:tieAtHighestMajority\tduty\tp:choosePresidentImmediatelyByBallotFromTiedCandidates"), -- 157
  ("and no Person holding any Office under the United States, shall be a Member of either House during his Continuance in Office.", "USOfficeHolder\tp:continuesInOffice\tstatus\tp:memberOfEitherHouse !"), -- 158
  ("and no fact tried by a jury, shall be otherwise re-examined in any Court of the United States, than according to the rules of the common law. ", "USCourt\tp:factTriedByJury p:accordingToCommonLawRules ! &\tbar\tp:reexamineFact"), -- 159
  ("and nothing in this Constitution shall be so construed as to Prejudice any Claims of the United States, or of any particular State. ", "ConstitutionInterpreter\t1\tconstruction\tp:prejudiceToUSOrStateClaims !"), -- 160
  ("and on Application of the Legislature, or of the Executive (when the Legislature cannot be convened) against domestic Violence. ", "UnitedStates\tp:stateOfUnion p:stateLegislatureApplies p:stateExecutiveApplies p:stateLegislatureCannotConvene & | &\tduty\tp:protectAgainstDomesticViolence"), -- 161
  ("and shall have the sole Power of Impeachment.", "House\t1\tpower\tp:impeach\nNonHouseBody\t1\tno:power\tp:impeach"), -- 162
  ("and that no State, without its Consent, shall be deprived of its equal Suffrage in the Senate. ", "AmendingAuthority\tp:affectedStateConsent !\tbar\tp:depriveStateOfEqualSenateSuffrage"), -- 163
  ("and the Congress may by Law provide for the Case of Removal, Death, Resignation or Inability, both of the President and Vice President, declaring what Officer shall then act as President, and such Officer shall act accordingly, until the Disability be removed, or a President shall be elected.", "Congress\tp:provisionForDoubleRemovalDeathResignationOrInability\tpower\tp:designateActingOfficerByLaw\nStatutorilyDesignatedOfficer\tp:doubleSuccessionTriggered p:disabilityRemoved p:presidentElected | ! &\tduty\tp:actAsPresident"), -- 164
  ("and the Congress may by law provide for the case wherein neither a President elect nor a Vice President elect shall have qualified, declaring who shall then act as President, or the manner in which one who is to act shall be selected, and such person shall act accordingly until a President or Vice President shall have qualified.", "Congress\tp:provisionForNeitherPresidentNorVicePresidentElectQualified\tpower\tp:declareActingPersonByLaw p:prescribeSelectionMethodByLaw |\nPersonDesignatedUnderTwentieth\tp:neitherPresidentNorVicePresidentQualified p:selectedUnderApplicableLaw &\tduty\tp:actAsPresident"), -- 165
  ("and the Electors in each State shall have the Qualifications requisite for Electors of the most numerous Branch of the State Legislature.", "HouseElector\t1\tstatus\tp:meetsElectorQualificationsForMostNumerousStateLegislativeBranch"), -- 166
  ("and the Yeas and Nays of the Members of either House on any question shall, at the Desire of one fifth of those Present, be entered on the Journal.", "EachHouse\ts:requestingRollCall:membersPresent:ge:1:5\tduty\tp:enterMemberYeasAndNaysOnQuestionInJournal"), -- 167
  ("and the net Produce of all Duties and Imposts, laid by any State on Imports or Exports, shall be for the Use of the Treasury of the United States; ", "ImportOrExportDutyOrImpost\tp:laidByState\tstatus\tp:netProceedsForUSTreasury"), -- 168
  ("and they shall meet in the District and perform such duties as provided by the twelfth article of amendment.", "DistrictElector\t1\tduty\tp:meetInDistrict p:performTwelfthAmendmentDuties &"), -- 169
  ("and to be informed of the nature and cause of the accusation; to be confronted with the witnesses against him; to have compulsory process for obtaining witnesses in his favor, and to have the Assistance of Counsel for his defence. ", "Accused\tp:criminalProsecution\tright\tp:noticeOfNatureAndCauseOfAccusation\nAccused\tp:criminalProsecution\tright\tp:confrontationOfAdverseWitnesses\nAccused\tp:criminalProsecution\tright\tp:compulsoryProcessForFavorableWitnesses\nAccused\tp:criminalProsecution\tright\tp:assistanceOfDefenseCounsel"), -- 170
  ("and to exercise like Authority over all Places purchased by the Consent of the Legislature of the State in which the Same shall be, for the Erection of Forts, Magazines, Arsenals, dock-Yards, and other needful Buildings;—And", "Congress\tp:placePurchasedWithStateLegislativeConsent p:forFortsMagazinesArsenalsDockyardsOrOtherNeedfulBuildings &\tpower\tp:exerciseExclusiveLegislationInAllCases"), -- 171
  ("and until such enumeration shall be made, the State of New Hampshire shall be entitled to chuse three, Massachusetts eight, Rhode-Island and Providence Plantations one, Connecticut five, New-York six, New Jersey four, Pennsylvania eight, Delaware one, Maryland six, Virginia ten, North Carolina five, South Carolina five, and Georgia three.", "NewHampshire\tp:firstEnumerationComplete !\tright\tq:representativesToChoose:eq:3\nMassachusetts\tp:firstEnumerationComplete !\tright\tq:representativesToChoose:eq:8\nRhodeIslandAndProvidencePlantations\tp:firstEnumerationComplete !\tright\tq:representativesToChoose:eq:1\nConnecticut\tp:firstEnumerationComplete !\tright\tq:representativesToChoose:eq:5\nNewYork\tp:firstEnumerationComplete !\tright\tq:representativesToChoose:eq:6\nNewJersey\tp:firstEnumerationComplete !\tright\tq:representativesToChoose:eq:4\nPennsylvania\tp:firstEnumerationComplete !\tright\tq:representativesToChoose:eq:8\nDelaware\tp:firstEnumerationComplete !\tright\tq:representativesToChoose:eq:1\nMaryland\tp:firstEnumerationComplete !\tright\tq:representativesToChoose:eq:6\nVirginia\tp:firstEnumerationComplete !\tright\tq:representativesToChoose:eq:10\nNorthCarolina\tp:firstEnumerationComplete !\tright\tq:representativesToChoose:eq:5\nSouthCarolina\tp:firstEnumerationComplete !\tright\tq:representativesToChoose:eq:5\nGeorgia\tp:firstEnumerationComplete !\tright\tq:representativesToChoose:eq:3"), -- 172
  ("but a Tax or duty may be imposed on such Importation, not exceeding ten dollars for each Person.", "Congress\tp:suchImportation\tpower\tp:imposeTaxOrDuty q:dollarsPerPerson:le:10 &"), -- 173
  ("but if not he shall return it, with his Objections to that House in which it shall have originated, who shall enter the Objections at large on their Journal, and proceed to reconsider it. ", "President\tp:billPresented p:approvesBill ! &\tduty\tp:returnBillWithObjectionsToOriginatingHouse\nOriginatingHouse\tp:billReturnedWithObjections\tduty\tp:enterFullObjectionsInJournal p:reconsiderBill &"), -- 174
  ("but no Appropriation of Money to that Use shall be for a longer Term than two Years;", "Congress\tp:armyAppropriation\tbar\tq:appropriationTermYears:gt:2"), -- 175
  ("but no Attainder of Treason shall work Corruption of Blood, or Forfeiture except during the Life of the Person attainted. ", "TreasonAttainder\t1\tstatus\tp:corruptionOfBlood !\nTreasonAttainder\tp:duringLifeOfAttaintedPerson !\tstatus\tp:forfeiture !"), -- 176
  ("but no Senator or Representative, or Person holding an Office of Trust or Profit under the United States, shall be appointed an Elector.", "State\tp:senatorOrRepresentative p:holderOfFederalOfficeOfTrustOrProfit |\tbar\tp:appointPersonAsElector"), -- 177
  ("but no religious Test shall ever be required as a Qualification to any Office or public Trust under the United States. ", "FederalQualificationAuthority\tp:officeOrPublicTrustUnderUS\tbar\tp:requireReligiousTest"), -- 178
  ("but shall be delivered up on Claim of the Party to whom such Service or Labour may be due. ", "ReceivingStateAuthority\tp:historicalEscapeFromLegallyCompelledServiceInOtherState p:claimByPartyOwedService &\tduty\tp:historicalDeliveryUnderServiceClause"), -- 179
  ("but shall have no Vote, unless they be equally divided.", "VicePresident\tp:senatorsEquallyDivided !\tno:power\tp:voteInSenate"), -- 180
  ("but the Congress may at any time by Law make or alter such Regulations, except as to the Places of chusing Senators.", "Congress\tp:congressionalElectionRegulation p:placeOfChoosingSenators ! &\tpower\tp:makeOrAlterByLawAtAnyTime"), -- 181
  ("but the Congress may by Law vest the Appointment of such inferior Officers, as they think proper, in the President alone, in the Courts of Law, or in the Heads of Departments.", "Congress\tp:inferiorOfficer p:judgedProperByCongress &\tpower\tp:vestAppointmentByLawInPresidentAlone p:vestAppointmentByLawInCourts p:vestAppointmentByLawInDepartmentHeads | |"), -- 182
  ("but the Party convicted shall nevertheless be liable and subject to Indictment, Trial, Judgment and Punishment, according to Law.", "ImpeachmentConvict\t1\tstatus\tp:remainsSubjectToIndictmentTrialJudgmentAndPunishmentAccordingToLaw"), -- 183
  ("but the Senate may propose or concur with Amendments as on other Bills.", "Senate\tp:revenueBill\tpower\tp:proposeAmendmentAsForOtherBills p:concurInAmendmentAsForOtherBills |"), -- 184
  ("he may, on extraordinary Occasions, convene both Houses, or either of them, and in Case of Disagreement between them, with Respect to the Time of Adjournment, he may adjourn them to such Time as he shall think proper; ", "President\tp:extraordinaryOccasion\tpower\tp:conveneBothHouses p:conveneEitherHouse |\nPresident\tp:housesDisagreeOnAdjournmentTime\tpower\tp:adjournToTimeDeemedProper"), -- 185
  ("he shall receive Ambassadors and other public Ministers; he shall take Care that the Laws be faithfully executed, and shall Commission all the Officers of the United States. ", "President\t1\tduty\tp:receiveAmbassadorsAndOtherPublicMinisters\nPresident\t1\tduty\tp:takeCareLawsFaithfullyExecuted\nPresident\t1\tduty\tp:commissionAllUSOfficers"), -- 186
  ("nor be deprived of life, liberty, or property, without due process of law; ", "DeprivingAuthority\tp:dueProcessOfLaw !\tbar\tp:deprivePersonOfLifeLibertyOrProperty"), -- 187
  ("nor shall Vessels bound to, or from, one State, be obliged to enter, clear, or pay Duties in another.", "FederalRegulator\tp:vesselBoundToOrFromOneState\tbar\tp:obligeEntryClearanceOrDutiesInAnotherState"), -- 188
  ("nor shall any person be subject for the same offence to be twice put in jeopardy of life or limb; ", "ProsecutingAuthority\tp:sameOffense\tbar\tp:twicePutPersonInJeopardyOfLifeOrLimb"), -- 189
  ("nor shall be compelled in any criminal case to be a witness against himself, ", "CompellingAuthority\tp:criminalCase\tbar\tp:compelPersonToWitnessAgainstSelf"), -- 190
  ("nor shall private property be taken for public use, without just compensation. ", "TakingAuthority\tp:justCompensation !\tbar\tp:takePrivatePropertyForPublicUse"), -- 191
  ("or abridging the freedom of speech, or of the press; or the right of the people peaceably to assemble, and to petition the Government for a redress of grievances. ", "Congress\t1\tbar\tp:enactLawAbridgingSpeech\nCongress\t1\tbar\tp:enactLawAbridgingPress\nCongress\t1\tbar\tp:enactLawAbridgingPeaceableAssemblyRight\nCongress\t1\tbar\tp:enactLawAbridgingPetitionForGovernmentRedress"), -- 192
  ("or engage in War, unless actually invaded, or in such imminent Danger as will not admit of delay. ", "State\tp:congressionalConsent ! p:actuallyInvaded p:imminentDangerPermittingNoDelay | ! &\tbar\tp:engageInWar"), -- 193
  ("or, on the Application of the Legislatures of two thirds of the several States, shall call a Convention for proposing Amendments, ", "Congress\ts:applyingStateLegislatures:states:ge:2:3\tduty\tp:callConventionForProposingAmendments"), -- 194
  ("otherwise, the President shall resume the powers and duties of his office.", "President\tp:sectionFourDecisionOrDeadline p:timelyTwoThirdsInabilityDetermination ! &\tduty\tp:resumePowersAndDuties"), -- 195
  ("reserving to the States respectively, the Appointment of the Officers, and the Authority of training the Militia according to the discipline prescribed by Congress;", "State\t1\tpower\tp:appointMilitiaOfficers\nState\t1\tpower\tp:trainMilitiaAccordingToCongressionalDiscipline"), -- 196
  ("they shall be in addition to those appointed by the States, but they shall be considered, for the purposes of the election of President and Vice President, to be electors appointed by a State; ", "DistrictElector\t1\tstatus\tp:additionalToStateElectors\nDistrictElector\tp:presidentialAndVicePresidentialElection\tstatus\tp:treatedAsAppointedByState"), -- 198
  ("they shall name in their ballots the person voted for as President, and in distinct ballots the person voted for as Vice-President, and they shall make distinct lists of all persons voted for as President, and of all persons voted for as Vice-President, and of the number of votes for each, which lists they shall sign and certify, and transmit sealed to the seat of the government of the United States, directed to the President of the Senate; -- ", "Elector\t1\tduty\tp:nameChoicesOnDistinctPresidentialAndVicePresidentialBallots\nElectorsOfState\t1\tduty\tp:makeSeparateListsOfAllCandidatesAndTheirCountsForEachOffice\nElectorsOfState\t1\tduty\tp:signCertifyAndTransmitBothListsSealedToSenatePresidentAtGovernmentSeat"), -- 199
  ("to Controversies to which the United States shall be a Party;—to Controversies between two or more States;— between a State and Citizens of another State,—between Citizens of different States,—between Citizens of the same State claiming Lands under Grants of different States, and between a State, or the Citizens thereof, and foreign States, Citizens or Subjects.", "FederalJudiciary\tp:controversyWithUSAsParty\tpower\tp:exerciseJudicialPower\nFederalJudiciary\tp:controversyBetweenTwoOrMoreStates\tpower\tp:exerciseJudicialPower\nFederalJudiciary\tp:controversyBetweenStateAndCitizenOfAnotherState\tpower\tp:exerciseJudicialPower\nFederalJudiciary\tp:controversyBetweenCitizensOfDifferentStates\tpower\tp:exerciseJudicialPower\nFederalJudiciary\tp:sameStateCitizensClaimLandUnderDifferentStatesGrants\tpower\tp:exerciseJudicialPower\nFederalJudiciary\tp:stateOrCitizensAgainstForeignStateCitizenOrSubject\tpower\tp:exerciseJudicialPower"), -- 200
  ("to all Cases affecting Ambassadors, other public Ministers and Consuls;—to all Cases of admiralty and maritime Jurisdiction;—", "FederalJudiciary\tp:caseAffectingAmbassadorPublicMinisterOrConsul\tpower\tp:exerciseJudicialPower\nFederalJudiciary\tp:admiraltyOrMaritimeCase\tpower\tp:exerciseJudicialPower"), -- 201
  ("which shall be determined by adding to the whole Number of free Persons, including those bound to Service for a Term of Years, and excluding Indians not taxed, three fifths of all other Persons. ", "OriginalApportionmentCount\t1\tstatus\tp:wholeFreeIncludingFixedTermServiceExcludingUntaxedIndians\nOriginalApportionmentCount\t1\tstatus\tp:addThreeFifthsOfOtherPersons"), -- 202
  ("which shall consist of a Senate and House of Representatives.", "Congress\t1\tstatus\tp:bicameralSenateAndHouse"), -- 203
  ("which, in either Case, shall be valid to all Intents and Purposes, as Part of this Constitution, when ratified by the Legislatures of three fourths of the several States, or by Conventions in three fourths thereof, as the one or the other Mode of Ratification may be proposed by the Congress; ", "Congress\t1\tpower\tp:designateStateLegislatures p:designateStateConventions |\nProposedAmendment\tp:articleVOriginAndLimitsSatisfied p:ratificationByDesignatedMode s:ratifyingStates:states:ge:3:4 & &\tstatus\tp:validAsPartOfConstitutionForAllPurposes"), -- 204
  ("with the Concurrence of two thirds, expel a Member.", "EachHouse\ts:concurrences:expulsionDenominator:ge:2:3\tpower\tp:expelOwnMember") -- 205
]

def withheld := first ++ second ++ inverse
def grouped := withheld ++ others

theorem overlap : check first second inverse others = true := by decide +kernel
/-- This ledger selects occurrences by their checked group assignment.
    Each of the three groups is charged zero, even on a lucky guess. -/
def paid (score : Row → Nat) : Nat :=
  tally (fun _ => 0) withheld + tally score others

theorem cleared (score : Row → Nat) : paid score = tally score others := by
  unfold paid
  rw [tally_zero, Nat.zero_add]

theorem raw_count (f g : Decoder) : grouped.length = 206 ∧ countBoth f g grouped ≤ 201 :=
  split_cap f g (List.Perm.refl (first ++ second ++ inverse ++ others)) overlap

theorem eligible (f g : Decoder) : withheld.length = 8 ∧
    paid (fun _ => 1) = 198 ∧ paid (both f g) ≤ 198 := by
  have extent : others.length = 198 := by decide +kernel
  rw [cleared, cleared, tally_length, extent]
  exact ⟨by decide, rfl, Nat.le_trans (count_le_length f g others) (Nat.le_of_eq extent)⟩

end IPFSLogic.Tests.TrainingCollisions

#print axioms IPFSLogic.Tests.TrainingCollisions.overlap
#print axioms IPFSLogic.Tests.TrainingCollisions.cleared
#print axioms IPFSLogic.Tests.TrainingCollisions.raw_count
#print axioms IPFSLogic.Tests.TrainingCollisions.eligible
end VerifyTrainingCollisionsCases

section VerifyPassageCoverageCases

/- Synthetic records with opaque IDs. No source or legal authority. -/
set_option autoImplicit false
set_option maxRecDepth 16384
set_option maxHeartbeats 4000000
namespace IPFSLogic.Tests.PassageCoverage
open USCode.Surface (w Text)
open USCode.PassageCoverage
open USCode.PassageBank (Block classify segments represent)
open USCode.StatuteIndex (Source)

/-- Even when every digest is identical, equal lengths or addresses
    alone do not pass the literal data and alternative checks. -/
def blank (_ : Text) := ""
def sample : Source := ⟨"a","s",w "\tX!\r\nQ?\u00a0"⟩
def bs := represent (segments sample.material)
def rs := rows sample blank

theorem byte_widths :
    rs.map (fun x => (x.piece.first,x.piece.stop,x.fragment.ordinal,x.piece.topic)) =
      [(0,1,0,0),(1,3,0,1),(3,5,1,0),(5,7,1,1),(7,9,2,0)] := by decide

theorem canonical : agrees sample blank bs rs = true := by decide

theorem complete :
    SourcePartition.complete (document sample blank) (pieces rs) :=
  accepted_partition canonical

theorem one_owner :
    ∃ u ∈ pieces rs, SourcePartition.contains u 8 ∧ u.document = document sample blank ∧
      ∀ v ∈ pieces rs, SourcePartition.contains v 8 → v = u :=
  covers canonical (by decide)

theorem all_padding :
    (rows ⟨"a","s",w " \t"⟩ blank).map (fun x => (x.piece.stop,x.piece.topic)) =
      [(2,0)] := by decide

theorem reject_packet :
    agrees sample blank bs.reverse rs = false ∧
    agrees sample blank bs.tail rs = false := by decide

theorem reject_partial :
    agrees sample blank bs rs.tail = false ∧
    agrees sample blank bs (rs.take 4) = false := by decide

theorem reject_duplicate :
    agrees sample blank bs (rs ++ rs) = false ∧
    agrees sample blank bs rs.reverse = false := by decide

theorem reject_binding :
    agrees {sample with edition := "b"} blank bs rs = false ∧
    agrees {sample with physical := "t"} blank bs rs = false := by decide

def wrongLiteral (x : Row) : Row :=
  {x with fragment := {x.fragment with data := w " "}}
def wrongStop (x : Row) : Row :=
  {x with piece := {x.piece with stop := x.piece.stop + 1}}

theorem reject_rewrite :
    agrees sample blank bs (rs.modify 0 wrongLiteral) = false ∧
    agrees sample blank bs (rs.modify 2 wrongStop) = false := by decide

def ambiguous : Source := ⟨"v","p",w "“part” means disk and sleeve."⟩
def alternativeLoss : Bool :=
  let table := rows ambiguous blank
  match (classify ambiguous.material).all with
  | [p,q] =>
    let test := fun b => agrees ambiguous blank [⟨[],b⟩] table
    test (.terms p [q]) && !test (.terms p []) && !test (.terms q [p]) &&
      !test (.terms p [p]) && !test (.unresolved ambiguous.material)
  | _ => false

#guard alternativeLoss

/-- Any claimed alternative vector for an accepted body equals the
    complete ordered vector. This covers missing, added and permuted
    alternatives whenever they change the list. -/
theorem all_or_none {d : Source} {hash : Text → String} {blocks : List Block}
    {table : List Row} {r : Row} {c : USCode.PassageBank.Content}
    {candidates : List USCode.Passage.Form} (h : agrees d hash blocks table = true)
    (m : r ∈ table) (e : r.fragment.payload = some c)
    (different : candidates ≠ USCode.PassageBank.proposals r.fragment.data) :
    c.all ≠ candidates := by
  intro same
  exact different (same.symm.trans (all_options h m e))

end IPFSLogic.Tests.PassageCoverage

#print axioms IPFSLogic.Tests.PassageCoverage.byte_widths
#print axioms IPFSLogic.Tests.PassageCoverage.canonical
#print axioms IPFSLogic.Tests.PassageCoverage.complete
#print axioms IPFSLogic.Tests.PassageCoverage.one_owner
#print axioms IPFSLogic.Tests.PassageCoverage.all_padding
#print axioms IPFSLogic.Tests.PassageCoverage.reject_packet
#print axioms IPFSLogic.Tests.PassageCoverage.reject_partial
#print axioms IPFSLogic.Tests.PassageCoverage.reject_duplicate
#print axioms IPFSLogic.Tests.PassageCoverage.reject_binding
#print axioms IPFSLogic.Tests.PassageCoverage.reject_rewrite
#print axioms IPFSLogic.Tests.PassageCoverage.all_or_none
end VerifyPassageCoverageCases

section VerifyProvisionReader

/- Four-field proposals and controlled prose. The checks do not consult a register. -/
set_option autoImplicit false
namespace IPFSLogic.Tests.ProvisionReader
open IPFSLogic.Provision.Prose

theorem repeat_back {s t : String} {sentences : List String}
    (h : rows explain [s,t,s] = some sentences) :
    rows transcribe sentences = some [s,t,s] :=
  rows_back h

theorem distinct_order {s t : String} {sentences : List String}
    (h : rows explain [s,t] = some sentences)
    (k : rows explain [t,s] = some sentences) : s = t := by
  have e := unique_program h k
  exact (List.cons.inj e).1

theorem preserves_program_length {program sentences : List String}
    (h : rows explain program = some sentences) :
    sentences.length = program.length := by
  induction program generalizing sentences with
  | nil =>
    cases h
    rfl
  | cons s rest ih =>
    rw [rows] at h
    cases e : explain s with
    | none => rw [e] at h; cases h
    | some sentence =>
      rw [e] at h
      cases f : rows explain rest with
      | none => rw [f] at h; cases h
      | some more =>
        rw [f] at h
        cases h
        exact congrArg Nat.succ (ih f)

#guard explain "Board\t1\tpermit\tp:issue" == some "For role Board when applicable and ( true ) then the permission is ( fact issue holds ) ."
#guard transcribe "For role Board when applicable and ( true ) then the permission is ( fact issue holds ) ." == some "Board\t1\tpermit\tp:issue"
#guard explain "Panel1\tp:open p:held ! &\tno:immunity\ts:yes:total:ge:2:3 q:hours:lt:10 |" == some "For role Panel1 when applicable and ( both ( fact open holds ) and ( it is false that ( fact held holds ) ) ) then the bearer lacks an immunity concerning ( either ( the ratio of yes to total is at least 2 over 3 ) or ( measure hours is below 10 ) ) ."
#guard transcribe "For role Panel1 when applicable and ( both ( fact open holds ) and ( it is false that ( fact held holds ) ) ) then the bearer lacks an immunity concerning ( either ( the ratio of yes to total is at least 2 over 3 ) or ( measure hours is below 10 ) ) ." == some "Panel1\tp:open p:held ! &\tno:immunity\ts:yes:total:ge:2:3 q:hours:lt:10 |"
#guard explain "Seat\t1\tno:power\tp:act ! !" == some "For role Seat when applicable and ( true ) then the bearer lacks a power concerning ( it is false that ( it is false that ( fact act holds ) ) ) ."
#guard transcribe "For role Seat when applicable and ( true ) then the bearer lacks a power concerning ( it is false that ( it is false that ( fact act holds ) ) ) ." == some "Seat\t1\tno:power\tp:act ! !"
#guard explain "Board\tp:ready !\tbar\ts:x:y:eq:0:3" == some "For role Board when applicable and ( it is false that ( fact ready holds ) ) then the prohibition is ( the ratio of x to y is exactly 0 over 3 ) ."
#guard transcribe "For role Board when applicable and ( it is false that ( fact ready holds ) ) then the prohibition is ( the ratio of x to y is exactly 0 over 3 ) ." == some "Board\tp:ready !\tbar\ts:x:y:eq:0:3"
#guard explain "Panel\tq:days:ge:0\tsupererogation\ts:x:y:le:3:3" == some "For role Panel when applicable and ( measure days is at least 0 ) then the bearer has a supererogatory option concerning ( the ratio of x to y is at most 3 over 3 ) ."
#guard transcribe "For role Panel when applicable and ( measure days is at least 0 ) then the bearer has a supererogatory option concerning ( the ratio of x to y is at most 3 over 3 ) ." == some "Panel\tq:days:ge:0\tsupererogation\ts:x:y:le:3:3"
#guard explain "Board\tp:a p:b & !\tbar\tp:x" == some "For role Board when applicable and ( it is false that ( both ( fact a holds ) and ( fact b holds ) ) ) then the prohibition is ( fact x holds ) ."
#guard transcribe "For role Board when applicable and ( it is false that ( both ( fact a holds ) and ( fact b holds ) ) ) then the prohibition is ( fact x holds ) ." == some "Board\tp:a p:b & !\tbar\tp:x"
#guard explain "Board\tp:a p:b ! &\tbar\tp:x" == some "For role Board when applicable and ( both ( fact a holds ) and ( it is false that ( fact b holds ) ) ) then the prohibition is ( fact x holds ) ."
#guard transcribe "For role Board when applicable and ( both ( fact a holds ) and ( it is false that ( fact b holds ) ) ) then the prohibition is ( fact x holds ) ." == some "Board\tp:a p:b ! &\tbar\tp:x"

#guard (explain "").isNone
#guard (explain "Panel1\tp:open p:held ! &\tno:immunity\ts:yes:total:ge:2:3 q:hours:lt:10 |\t").isNone
#guard (explain "Panel1\tp:open p:held ! &\tno:immunity\ts:yes:total:ge:2:3 q:hours:lt:10 |\n").isNone
#guard (explain "\tp:open p:held ! &\tno:immunity\ts:yes:total:ge:2:3 q:hours:lt:10 |").isNone
#guard (explain "Pαnel1\tp:open p:held ! &\tno:immunity\ts:yes:total:ge:2:3 q:hours:lt:10 |").isNone
#guard (explain "Panel_1\tp:open p:held ! &\tno:immunity\ts:yes:total:ge:2:3 q:hours:lt:10 |").isNone
#guard (explain "Panel\t1\tp:open p:held ! &\tno:immunity\ts:yes:total:ge:2:3 q:hours:lt:10 |").isNone
#guard (explain "Panel1\tp: p:held ! &\tno:immunity\ts:yes:total:ge:2:3 q:hours:lt:10 |").isNone
#guard (explain "Panel1\tp:open  p:held ! &\tno:immunity\ts:yes:total:ge:2:3 q:hours:lt:10 |").isNone
#guard (explain "Panel1\tp:open p:he:ld ! &\tno:immunity\ts:yes:total:ge:2:3 q:hours:lt:10 |").isNone
#guard (explain "Panel1\t! p:open p:held ! &\tno:immunity\ts:yes:total:ge:2:3 q:hours:lt:10 |").isNone
#guard (explain "Panel1\tp:open p:held !\tno:immunity\ts:yes:total:ge:2:3 q:hours:lt:10 |").isNone
#guard (explain "Panel1\tp:open p:held ! & |\tno:immunity\ts:yes:total:ge:2:3 q:hours:lt:10 |").isNone
#guard (explain "Panel1\tp:open p:held ! &\tmay\ts:yes:total:ge:2:3 q:hours:lt:10 |").isNone
#guard (explain "Panel1\tp:open p:held ! &\tno:permit\ts:yes:total:ge:2:3 q:hours:lt:10 |").isNone
#guard (explain "Panel1\tp:open p:held ! &\tno:immunity\ts:total:total:ge:2:3 q:hours:lt:10 |").isNone
#guard (explain "Panel1\tp:open p:held ! &\tno:immunity\ts:yes:total:gte:2:3 q:hours:lt:10 |").isNone
#guard (explain "Panel1\tp:open p:held ! &\tno:immunity\ts:yes:total:ge:4:3 q:hours:lt:10 |").isNone
#guard (explain "Panel1\tp:open p:held ! &\tno:immunity\ts:yes:total:ge:0:0 q:hours:lt:10 |").isNone
#guard (explain "Panel1\tp:open p:held ! &\tno:immunity\ts:yes:total:ge:02:3 q:hours:lt:10 |").isNone
#guard (explain "Panel1\tp:open p:held ! &\tno:immunity\ts:yes:total:ge:2:3 q:hours:lt:+10 |").isNone
#guard (explain "Panel1\tp:open p:held ! &\tno:immunity\ts:yes:total:ge:2:3 q:hours:lt:010 |").isNone
#guard (explain "Panel1\tp:open p:held ! &\tno:immunity\ts:yes:total:ge:2:3 q:hours:lt:1.0 |").isNone
#guard (explain "Panel1\tp:open p:held ! &\tno:immunity\ts:yes:total:ge:2:3 q:hours:lt:-10 |").isNone
#guard (explain "Panel1\tp:open p:held ! &\tno:immunity\ts:yes:total:ge:2:3 q:hours:lt:10").isNone
#guard (explain "Panel1\tp:open p:held ! &\tno:immunity\ts:yes:total:ge:2:3 q:hours:lt:10 | &").isNone
#guard (explain "Board\t\tpermit\tp:issue").isNone
#guard (explain "Board\t1\tpermit\t1").isNone
#guard (explain "Board\t1\tpermit\tp:issue ").isNone
#guard (explain "Panel1\r\tp:open p:held ! &\tno:immunity\ts:yes:total:ge:2:3 q:hours:lt:10 |").isNone
#guard (explain "Panel1\tp:open p:held\t ! &\tno:immunity\ts:yes:total:ge:2:3 q:hours:lt:10 |").isNone

#guard (transcribe "").isNone
#guard (transcribe "For role Panel1 when applicable and ( both ( fact open holds ) and ( it is false that ( fact held holds ) ) ) then the bearer lacks an immunity concerning ( either ( the ratio of yes to total is at least 2 over 3 ) or ( measure hours is below 10 ) ) . ").isNone
#guard (transcribe "For role Panel1 when applicable and ( both ( fact open holds ) and ( it is false that ( fact held holds ) ) ) then the bearer lacks an immunity concerning ( either ( the ratio of yes to total is at least 2 over 3 ) or ( measure hours is below 10 ) ) . .").isNone
#guard (transcribe "For role  Panel1 when applicable and ( both ( fact open holds ) and ( it is false that ( fact held holds ) ) ) then the bearer lacks an immunity concerning ( either ( the ratio of yes to total is at least 2 over 3 ) or ( measure hours is below 10 ) ) .").isNone
#guard (transcribe "For role Pαnel1 when applicable and ( both ( fact open holds ) and ( it is false that ( fact held holds ) ) ) then the bearer lacks an immunity concerning ( either ( the ratio of yes to total is at least 2 over 3 ) or ( measure hours is below 10 ) ) .").isNone
#guard (transcribe "For role Panel1 when applicable and ( both ( fact open holds ) and ( it is false that ( fact held holds ) ) ) then the bearer lacks an immunity concerning ( both ( the ratio of yes to total is at least 2 over 3 ) or ( measure hours is below 10 ) ) .").isNone
#guard (transcribe "For role Panel1 when applicable and ( both ( fact open holds ) or ( it is false that ( fact held holds ) ) ) then the bearer lacks an immunity concerning ( either ( the ratio of yes to total is at least 2 over 3 ) or ( measure hours is below 10 ) ) .").isNone
#guard (transcribe "For role Panel1 when applicable and ( both ( fact open holds ) and ( it is false that ( fact held holds ) ) ) then the bearer has immunity concerning ( either ( the ratio of yes to total is at least 2 over 3 ) or ( measure hours is below 10 ) ) .").isNone
#guard (transcribe "For role Panel1 when applicable and ( both ( fact open holds ) and ( it is false that ( fact held holds ) ) ) then the bearer lacks an immunity concerning ( either ( the ratio of yes to total is at least 02 over 3 ) or ( measure hours is below 10 ) ) .").isNone
#guard (transcribe "For role Panel1 when applicable and ( both ( fact open holds ) and ( it is false that ( fact held holds ) ) ) then the bearer lacks an immunity concerning ( either ( the ratio of yes to total is at least 4 over 3 ) or ( measure hours is below 10 ) ) .").isNone
#guard (transcribe "For role Panel1 when applicable and ( both ( fact open holds ) and ( it is false that ( fact held holds ) ) ) then the bearer lacks an immunity concerning ( either ( the ratio of yes to total is at least 0 over 0 ) or ( measure hours is below 10 ) ) .").isNone
#guard (transcribe "For role Panel1 when applicable and ( both ( fact open holds ) and ( it is false that ( fact held holds ) ) ) then the bearer lacks an immunity concerning ( either ( the ratio of yes to total is at least 2 over 3 ) or ( measure hours is below -10 ) ) .").isNone
#guard (transcribe "For role Panel1 when applicable and ( both ( fact open holds ) and ( it is false that ( fact held holds ) ) ) then the bearer lacks an immunity concerning ( either ( the ratio of yes to yes is at least 2 over 3 ) or ( measure hours is below 10 ) ) .").isNone
#guard (transcribe "For role Board when applicable and ( true ) then the permission is ( true ) .").isNone
#guard (transcribe "For role Board when applicable and ( true ) then the permission is ( fact issue ) .").isNone
#guard (transcribe "For role Board when applicable and ( true ) then the permission is ( fact issue! holds ) .").isNone

#guard rows explain ["Board\t1\tpermit\tp:issue","Panel1\tp:open p:held ! &\tno:immunity\ts:yes:total:ge:2:3 q:hours:lt:10 |","Board\t1\tpermit\tp:issue"] == some ["For role Board when applicable and ( true ) then the permission is ( fact issue holds ) .","For role Panel1 when applicable and ( both ( fact open holds ) and ( it is false that ( fact held holds ) ) ) then the bearer lacks an immunity concerning ( either ( the ratio of yes to total is at least 2 over 3 ) or ( measure hours is below 10 ) ) .","For role Board when applicable and ( true ) then the permission is ( fact issue holds ) ."]
#guard rows transcribe ["For role Board when applicable and ( true ) then the permission is ( fact issue holds ) .","For role Panel1 when applicable and ( both ( fact open holds ) and ( it is false that ( fact held holds ) ) ) then the bearer lacks an immunity concerning ( either ( the ratio of yes to total is at least 2 over 3 ) or ( measure hours is below 10 ) ) .","For role Board when applicable and ( true ) then the permission is ( fact issue holds ) ."] == some ["Board\t1\tpermit\tp:issue","Panel1\tp:open p:held ! &\tno:immunity\ts:yes:total:ge:2:3 q:hours:lt:10 |","Board\t1\tpermit\tp:issue"]
#guard (rows explain ["Board\t1\tpermit\tp:issue","","Panel1\tp:open p:held ! &\tno:immunity\ts:yes:total:ge:2:3 q:hours:lt:10 |"]).isNone
#guard (rows transcribe ["For role Board when applicable and ( true ) then the permission is ( fact issue holds ) .","For role Panel1 when applicable and ( both ( fact open holds ) and ( it is false that ( fact held holds ) ) ) then the bearer lacks an immunity concerning ( either ( the ratio of yes to total is at least 2 over 3 ) or ( measure hours is below 10 ) ) . ","For role Panel1 when applicable and ( both ( fact open holds ) and ( it is false that ( fact held holds ) ) ) then the bearer lacks an immunity concerning ( either ( the ratio of yes to total is at least 2 over 3 ) or ( measure hours is below 10 ) ) ."]).isNone

end IPFSLogic.Tests.ProvisionReader

#print axioms IPFSLogic.Tests.ProvisionReader.repeat_back
#print axioms IPFSLogic.Tests.ProvisionReader.distinct_order
#print axioms IPFSLogic.Tests.ProvisionReader.preserves_program_length
end VerifyProvisionReader

section VerifyDefinitionComparison

/- Constructed examples. In particular, agreement of the sentences need
   not imply agreement of the text, direction marker or source position. -/
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 6000000
namespace IPFSLogic.Tests.DefinitionComparison
open USCode USCode.Surface USCode.DefinitionBook USCode.DefinitionBody
open USCode.DefinitionComparison (comparePair separate holds entails)
open USCode.DefinitionAssertion (Facts)

def localGoal (r : Definition.Rule Text) : Goal := .simple ⟨0,.period,false,r⟩
def eqn := localGoal (.equivalent (w "x") (.literal (w "y")))
def incl := localGoal (.includesClass (w "x") (.literal (w "y")))
def excl := localGoal (.excludesClass (w "x") (.literal (w "y")))
def loopEq := localGoal (.equivalent (w "x") (.literal (w "x")))
def loopEx := localGoal (.excludesClass (w "x") (.literal (w "x")))
def loopIn := localGoal (.includesClass (w "x") (.literal (w "x")))
def both := localGoal (.equivalent (w "x") (.bothOf (w "y") (w "z")))
def either := localGoal (.equivalent (w "x") (.eitherOf (w "y") (w "z")))
def swapped := localGoal (.equivalent (w "x") (.eitherOf (w "z") (w "y")))
def repeatY := localGoal (.equivalent (w "x") (.bothOf (w "y") (w "y")))
def inclAll := localGoal (.includesClass (w "x") (.bothOf (w "y") (w "z")))
def inclAny := localGoal (.includesClass (w "x") (.eitherOf (w "y") (w "z")))
def exclAll := localGoal (.excludesClass (w "x") (.bothOf (w "y") (w "z")))
def exclAny := localGoal (.excludesClass (w "x") (.eitherOf (w "y") (w "z")))
def marker : Goal := .simple ⟨15,.semicolon,true,.equivalent (w "x") (.literal (w "y"))⟩
def xx : Label := .localTerm (w "x")
def yy : Label := .localTerm (w "y")
def zz : Label := .localTerm (w "z")
def row : DefinitionList.Site :=
  ⟨0,⟨⟨.equivalent,false,w "x",w "these",.colon⟩,
    [⟨w "(1)",w "y",.joint⟩,⟨w "(2)",w "z",.stop⟩]⟩⟩
def allRows : Goal := .series row .conjunctive
def someRow : Goal := .series row .disjunctive
def blockRow : Goal := .series row .undivided
def noRows : DefinitionList.Site := ⟨0,⟨row.row.stem,[]⟩⟩
def registry : List Goal := [eqn,incl,excl,loopEq,loopEx,loopIn,both,either,swapped,
   repeatY,inclAll,inclAny,exclAll,exclAny,marker,allRows,someRow,blockRow]

theorem reduced : separate eqn incl = none := by decide
theorem strictly_weaker : separate incl eqn = some [xx] := by decide
theorem positive_semantics : entails eqn incl :=
  USCode.DefinitionComparison.implication.mp reduced
theorem material_witness : holds [xx] incl ∧ ¬ holds [xx] eqn :=
  USCode.DefinitionComparison.countermodel strictly_weaker
theorem arrow : ¬ entails incl eqn :=
  USCode.DefinitionComparison.rejected strictly_weaker
theorem opposing : comparePair eqn excl = ⟨some [xx,yy],some [xx]⟩ := by decide
theorem invertible : comparePair either swapped = ⟨none,none⟩ := by decide
theorem all_to_either : comparePair both either = ⟨some [yy],some [yy,xx]⟩ := by decide
theorem alias : comparePair eqn repeatY = ⟨none,none⟩ := by decide
theorem metadata_preserved : prose eqn ≠ prose marker := by decide
theorem no_text_collapse : comparePair eqn marker = ⟨none,none⟩ := by decide
theorem body_order : comparePair inclAll inclAny = ⟨some [yy],none⟩ := by decide
theorem negative_order : comparePair exclAll exclAny = ⟨some [xx,yy],none⟩ := by decide
theorem reflexive_dependency : comparePair loopEq loopIn = ⟨none,none⟩ := by decide
theorem negative_loop : comparePair loopIn loopEx = ⟨some [xx,xx],none⟩ := by decide
theorem self_refuting_subject : separate loopEx excl = none := by decide
theorem do_not_conflate : (separate eqn allRows).isSome = true := by decide
theorem explicit_name : (separate allRows eqn).isSome = true := by decide
theorem list_split : (separate allRows someRow).isSome = true := by decide
theorem list_merge : (separate someRow allRows).isSome = true := by decide
theorem block_independent : (separate allRows blockRow).isSome = true := by decide
theorem no_substitution : (separate blockRow someRow).isSome = true := by decide
theorem empty_connectives : separate (.series noRows .disjunctive) (.series noRows .conjunctive)
    = some [] := by decide
theorem empty_positive : (separate (.series noRows .conjunctive)
    (.series noRows .disjunctive)).isSome = true := by decide
theorem one_way : separate inclAll eqn = some [xx] := by decide

end IPFSLogic.Tests.DefinitionComparison

#print axioms IPFSLogic.Tests.DefinitionComparison.reduced
#print axioms IPFSLogic.Tests.DefinitionComparison.strictly_weaker
#print axioms IPFSLogic.Tests.DefinitionComparison.positive_semantics
#print axioms IPFSLogic.Tests.DefinitionComparison.material_witness
#print axioms IPFSLogic.Tests.DefinitionComparison.arrow
#print axioms IPFSLogic.Tests.DefinitionComparison.opposing
#print axioms IPFSLogic.Tests.DefinitionComparison.invertible
#print axioms IPFSLogic.Tests.DefinitionComparison.all_to_either
#print axioms IPFSLogic.Tests.DefinitionComparison.alias
#print axioms IPFSLogic.Tests.DefinitionComparison.metadata_preserved
#print axioms IPFSLogic.Tests.DefinitionComparison.no_text_collapse
#print axioms IPFSLogic.Tests.DefinitionComparison.body_order
#print axioms IPFSLogic.Tests.DefinitionComparison.negative_order
#print axioms IPFSLogic.Tests.DefinitionComparison.reflexive_dependency
#print axioms IPFSLogic.Tests.DefinitionComparison.negative_loop
#print axioms IPFSLogic.Tests.DefinitionComparison.self_refuting_subject
#print axioms IPFSLogic.Tests.DefinitionComparison.do_not_conflate
#print axioms IPFSLogic.Tests.DefinitionComparison.explicit_name
#print axioms IPFSLogic.Tests.DefinitionComparison.list_split
#print axioms IPFSLogic.Tests.DefinitionComparison.list_merge
#print axioms IPFSLogic.Tests.DefinitionComparison.block_independent
#print axioms IPFSLogic.Tests.DefinitionComparison.no_substitution
#print axioms IPFSLogic.Tests.DefinitionComparison.empty_connectives
#print axioms IPFSLogic.Tests.DefinitionComparison.empty_positive
#print axioms IPFSLogic.Tests.DefinitionComparison.one_way
end VerifyDefinitionComparison

section VerifyDefinitionCertificates

/- Fictional predicates, source addresses and observations. -/
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 6000000
namespace IPFSLogic.Tests.DefinitionCertificates
open USCode USCode.Surface USCode.DefinitionMention
open USCode.DefinitionBook (Goal)
open USCode.DefinitionAlternatives (eligible pairs earlier)
open USCode.DefinitionCertificate (restore issue)
open USCode.DefinitionComparison (holds)
open USCode.DefinitionBody (Label)

def eqn : Goal := .simple ⟨0,.period,false,.equivalent (w "p") (.literal (w "q"))⟩
def incl : Goal := .simple ⟨0,.period,false,.includesClass (w "p") (.literal (w "q"))⟩
def excl : Goal := .simple ⟨0,.period,false,.excludesClass (w "p") (.literal (w "q"))⟩
def misc : Goal := .simple ⟨0,.period,false,.equivalent (w "r") (.literal (w "s"))⟩
def a : Offer := ⟨⟨⟨"r1","doc",0,20⟩,0⟩,incl⟩
def b : Offer := ⟨⟨⟨"r1","doc",0,20⟩,1⟩,eqn⟩
def c : Offer := ⟨⟨⟨"r1","doc",21,60⟩,0⟩,excl⟩
def width : Offer := ⟨⟨⟨"r1","doc",0,34⟩,0⟩,incl⟩
def hidden : Offer := ⟨c.address,misc⟩
def older : Offer := ⟨⟨⟨"r0","doc",21,60⟩,0⟩,excl⟩
def other : Offer := ⟨⟨⟨"r1","doc2",21,60⟩,0⟩,excl⟩
def p : Label := .localTerm (w "p")
def q : Label := .localTerm (w "q")

theorem search_ledger : issue incl eqn = some [true,false,true,false] := by decide
theorem entailment : issue eqn incl = none := by decide
theorem both : issue eqn excl = some [true,true,true,true] := by decide
theorem accepted : restore incl eqn [true,false,true,false] = some [p,p] := by decide
theorem actual_gap : holds [p,p] incl ∧ ¬ holds [p,p] eqn :=
  (USCode.DefinitionCertificate.checked accepted).2
theorem all_true : restore eqn excl [true,true,true,true] = some [p,q,p,q] := by decide
theorem missing_subject : restore incl eqn [false,false,false,false] = none := by decide
theorem changed_subject : restore incl eqn [false,false,true,false] = none := by decide
theorem changed_body : restore incl eqn [true,true,true,false] = none := by decide
theorem false_header : restore incl eqn [true,false,false,false] = none := by decide
theorem false_tail : restore incl eqn [true,false,true,true] = none := by decide
theorem short : restore incl eqn [true,false,true] = none := by decide
theorem padding : restore incl eqn [true,false,true,false,false] = none := by decide
theorem empty : restore incl eqn [] = none := by decide
theorem swap : restore eqn incl [true,false,true,false] = none := by decide
theorem no_applicability : restore incl eqn [false,true,false,true] = none := by decide
theorem earlier_slot : eligible a b := by decide
theorem slot_is_identity : ¬ eligible b a := by decide
theorem fixed_stop : eligible a width := by decide
theorem later : eligible c a → False := by decide
theorem no_self_pair : ¬ eligible a a := by decide
theorem same_address : ¬ eligible a ⟨a.address,eqn⟩ := by decide
theorem wrong_term : ¬ eligible a hidden := by decide
theorem no_crossover : ¬ eligible a older := by decide
theorem no_other : ¬ eligible a other := by decide
theorem exhaustive :
    pairs [a,b,c] = [(a,b),(a,c),(b,c)] := by decide
theorem no_spill_loss :
    pairs [c,b,a] = [(b,c),(a,c),(a,b)] := by decide
theorem no_labels : pairs [] = [] := by decide
theorem restricted : pairs [a,hidden,other,older] = [] := by decide
theorem exact_fields :
    (DefinitionCertificate.slots eqn incl) = [p,q,p,q] := by decide
theorem label_order : DefinitionMask.read [p,q,p,q] [false,true,false,true] = some [q,q] :=
  by decide

end IPFSLogic.Tests.DefinitionCertificates

#print axioms IPFSLogic.Tests.DefinitionCertificates.search_ledger
#print axioms IPFSLogic.Tests.DefinitionCertificates.entailment
#print axioms IPFSLogic.Tests.DefinitionCertificates.both
#print axioms IPFSLogic.Tests.DefinitionCertificates.accepted
#print axioms IPFSLogic.Tests.DefinitionCertificates.actual_gap
#print axioms IPFSLogic.Tests.DefinitionCertificates.all_true
#print axioms IPFSLogic.Tests.DefinitionCertificates.missing_subject
#print axioms IPFSLogic.Tests.DefinitionCertificates.changed_subject
#print axioms IPFSLogic.Tests.DefinitionCertificates.changed_body
#print axioms IPFSLogic.Tests.DefinitionCertificates.false_header
#print axioms IPFSLogic.Tests.DefinitionCertificates.false_tail
#print axioms IPFSLogic.Tests.DefinitionCertificates.short
#print axioms IPFSLogic.Tests.DefinitionCertificates.padding
#print axioms IPFSLogic.Tests.DefinitionCertificates.empty
#print axioms IPFSLogic.Tests.DefinitionCertificates.swap
#print axioms IPFSLogic.Tests.DefinitionCertificates.no_applicability
#print axioms IPFSLogic.Tests.DefinitionCertificates.earlier_slot
#print axioms IPFSLogic.Tests.DefinitionCertificates.slot_is_identity
#print axioms IPFSLogic.Tests.DefinitionCertificates.fixed_stop
#print axioms IPFSLogic.Tests.DefinitionCertificates.later
#print axioms IPFSLogic.Tests.DefinitionCertificates.no_self_pair
#print axioms IPFSLogic.Tests.DefinitionCertificates.same_address
#print axioms IPFSLogic.Tests.DefinitionCertificates.wrong_term
#print axioms IPFSLogic.Tests.DefinitionCertificates.no_crossover
#print axioms IPFSLogic.Tests.DefinitionCertificates.no_other
#print axioms IPFSLogic.Tests.DefinitionCertificates.exhaustive
#print axioms IPFSLogic.Tests.DefinitionCertificates.no_spill_loss
#print axioms IPFSLogic.Tests.DefinitionCertificates.no_labels
#print axioms IPFSLogic.Tests.DefinitionCertificates.restricted
#print axioms IPFSLogic.Tests.DefinitionCertificates.exact_fields
#print axioms IPFSLogic.Tests.DefinitionCertificates.label_order
end VerifyDefinitionCertificates

section VerifyDefinitionLanguages

/- Fictional terms and a concrete separating interpretation. -/
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 32000
namespace IPFSLogic.Tests.DefinitionLanguages
open USCode USCode.Surface
open USCode.DefinitionBook (Goal)
open USCode.DefinitionProjection (send sentence back)
open USCode.DefinitionWitness (sample implies)
open Description (Concept)
open Fragments (accepts)

def prop : Goal := .simple ⟨0,.period,true,.equivalent (w "p") (.literal (w "q"))⟩
def incl : Goal := .simple ⟨0,.period,false,.includesClass (w "p") (.literal (w "q"))⟩
def word : Goal := .simple ⟨0,.period,false,.excludesClass (w "p") (.eitherOf (w "q") (w "r"))⟩
def row : DefinitionList.Site :=
  ⟨0,⟨⟨.equivalent,false,w "stone",[],.dash⟩,
     [⟨w "A",w "basalt",.joint⟩,⟨w "B",w "pumice",.stop⟩]⟩⟩
def both : Goal := .series row .conjunctive
def one : Goal := .series row .disjunctive
def whole : Goal := .series row .undivided
def exampleConcept : Concept Nat Nat :=
  .and (.atLeast 2 0 (.name 1))
    (.or (.atMost 1 3 (.all 4 (.not .bottom))) (.some 7 .top))

theorem counted : USCode.DefinitionFirstOrder.Plain
    (Description.translate exampleConcept (.here : Description.Var [.object])) :=
  USCode.DefinitionFirstOrder.concept _ _

theorem counted_exclusion : USCode.DefinitionFirstOrder.Plain
    (Description.exclusion (.name 3) exampleConcept) :=
  USCode.DefinitionFirstOrder.exclusion _ _

theorem ordinary : accepts .fol (send .fol both).term = true := by decide
theorem deontic : accepts .dfol (send .dfol one).term = true := by decide
theorem temporal : accepts .tfol (send .tfol whole).term = true := by decide
theorem combined : accepts .tdfol (send .tdfol incl).term = true := by decide
theorem event : accepts .cec (send .cec word).term = true := by decide
theorem cognitive : accepts .dcec (send .dcec prop).term = true := by decide
theorem shall_is_neutral : accepts .fol (send .dcec prop).term = true := by decide
theorem future_outside :
    accepts .dfol (.unary .next (send .dcec prop).term) = false := by decide
theorem duty_outside :
    accepts .cec (.unary .obligatory (send .dcec prop).term) = false := by decide
theorem duty_is_deontic :
    accepts .dfol (.unary .obligatory (send .dcec prop).term) = true := by decide
theorem maybe_future :
    accepts .tfol (.unary .eventually (send .dcec prop).term) = true := by decide
theorem meaning_survives (family : Fragments.Family) :
    (back prop (send family prop).term).bind DefinitionBook.read = some prop :=
  USCode.DefinitionProjection.readback _ _
theorem list_survives (family : Fragments.Family) :
    (back both (send family both).term).bind DefinitionBook.read = some both :=
  USCode.DefinitionProjection.readback _ _
theorem never_choose_by_title : DefinitionBook.translate both ≠ DefinitionBook.translate one :=
  fun e => (by decide : both ≠ one) (DefinitionBook.faithful e)

def model : DefinitionAssertion.Facts := [.localTerm (w "p"),.localTerm (w "p")]
theorem separation :
    DefinitionCertificate.restore incl prop [true,false,true,false] = some model := by decide
theorem all_languages (f k : Fragments.Family) : sample model incl f ∧ ¬ sample model prop k :=
  USCode.DefinitionWitness.separates separation f k
theorem cross : implies .cec .dcec prop incl :=
  (USCode.DefinitionWitness.iff_certified _ _).mpr (by decide)
theorem reverse_cross : ¬ implies .dcec .cec incl prop :=
  USCode.DefinitionWitness.refutes separation _ _
theorem split_target : sample model incl .fol ∧ ¬ sample model prop .tdfol :=
  all_languages _ _
theorem split_projection : sample model incl .tfol ∧ ¬ sample model prop .dfol :=
  all_languages _ _

end IPFSLogic.Tests.DefinitionLanguages

#print axioms IPFSLogic.Tests.DefinitionLanguages.counted
#print axioms IPFSLogic.Tests.DefinitionLanguages.counted_exclusion
#print axioms IPFSLogic.Tests.DefinitionLanguages.ordinary
#print axioms IPFSLogic.Tests.DefinitionLanguages.deontic
#print axioms IPFSLogic.Tests.DefinitionLanguages.temporal
#print axioms IPFSLogic.Tests.DefinitionLanguages.combined
#print axioms IPFSLogic.Tests.DefinitionLanguages.event
#print axioms IPFSLogic.Tests.DefinitionLanguages.cognitive
#print axioms IPFSLogic.Tests.DefinitionLanguages.shall_is_neutral
#print axioms IPFSLogic.Tests.DefinitionLanguages.future_outside
#print axioms IPFSLogic.Tests.DefinitionLanguages.duty_outside
#print axioms IPFSLogic.Tests.DefinitionLanguages.duty_is_deontic
#print axioms IPFSLogic.Tests.DefinitionLanguages.maybe_future
#print axioms IPFSLogic.Tests.DefinitionLanguages.meaning_survives
#print axioms IPFSLogic.Tests.DefinitionLanguages.list_survives
#print axioms IPFSLogic.Tests.DefinitionLanguages.never_choose_by_title
#print axioms IPFSLogic.Tests.DefinitionLanguages.separation
#print axioms IPFSLogic.Tests.DefinitionLanguages.all_languages
#print axioms IPFSLogic.Tests.DefinitionLanguages.cross
#print axioms IPFSLogic.Tests.DefinitionLanguages.reverse_cross
#print axioms IPFSLogic.Tests.DefinitionLanguages.split_target
#print axioms IPFSLogic.Tests.DefinitionLanguages.split_projection
end VerifyDefinitionLanguages

section VerifyDefinitionPrices

/- All evidence is synthetic. Keep the two readings and two directions
   separate even when the text, term or assignment can be shared. -/
set_option autoImplicit false
set_option maxHeartbeats 12000000
set_option maxRecDepth 32000
namespace IPFSLogic.Tests.DefinitionPrices
open USCode USCode.Surface
open USCode.DefinitionBook (Goal)
open USCode.DefinitionMention (Offer)
open USCode.DefinitionAlternatives (Pair)
open USCode.DefinitionAnswer (replay make)
open USCode.DefinitionPremium (Record produce price size)
open USCode.DefinitionParallel (unpack share loss render)
open USCode.DefinitionReplay (batch)

def eqn : Goal := .simple ⟨0,.period,false,.equivalent (w "p") (.literal (w "q"))⟩
def incl : Goal := .simple ⟨0,.period,false,.includesClass (w "p") (.literal (w "q"))⟩
def a : Offer := ⟨⟨⟨"r1","doc",0,20⟩,0⟩,incl⟩
def b : Offer := ⟨⟨⟨"r1","doc",21,40⟩,0⟩,eqn⟩
def older : Offer := ⟨⟨⟨"r0","doc",21,40⟩,0⟩,eqn⟩
def q : Pair := (a,b)
def fast := produce q true true
def full := produce q false false

theorem packed : make incl eqn true = .shared [true,false] := by decide
theorem expanded : make incl eqn false = .full [true,false,true,false] := by decide
theorem dual : make eqn incl true = .implication := by decide
theorem positive : replay incl eqn (.shared [true,false]) = true := by decide
theorem all_false : replay incl eqn (.shared [false,false]) = false := by decide
theorem no_short : replay incl eqn (.shared [true]) = false := by decide
theorem no_empty : replay incl eqn (.shared []) = false := by decide
theorem no_extra : replay incl eqn (.shared [true,false,false]) = false := by decide
theorem no_reverse : replay eqn incl (.shared [true,false]) = false := by decide
theorem no_forged : replay incl eqn .implication = false := by decide
theorem inconsistent : replay incl eqn (.full [true,false,true,true]) = false := by decide
theorem exact_fast : (price q fast).isSome = true := by decide
theorem exact_long : (price q full).isSome = true := by decide
theorem cheaper_proof : (size fast).proof < (size full).proof := by decide
theorem unit : (price q fast).map (fun z => z.numerator == z.denominator) = some true := by decide
theorem longer : (price q full).map (fun z => decide (z.numerator < z.denominator)) = some true := by decide
theorem wrong_scope : price (a,older) (produce (a,older) true true) = none := by decide
theorem swapped_docket : price (b,a) (produce (b,a) false true) = none := by decide
theorem missing_forward : price q {fast with forward := .implication} = none := by decide
theorem wrong_reverse : price q {fast with reverse := .shared [true,false]} = none := by decide
theorem stale : price q {fast with key := (a,older)} = none := by decide
theorem missing_row : batch [q,q] [fast] = none := by decide
theorem extra_row : batch [q] [fast,fast] = none := by decide
theorem empty : batch [] [] = some [] := by decide

def x := DefinitionTicket.reference incl
def y := DefinitionTicket.reference eqn
def changed (a' b' : DefinitionTicket.Line) : Record := {fast with text := .separate a' b'}
theorem erased_source : price q (changed {x with prose := []} y) = none := by decide
theorem erased_term : price q (changed {x with term := []} y) = none := by decide
theorem via_term : price q (changed x {y with viaTerm := []}) = none := by decide
theorem via_text : price q (changed x {y with viaProse := []}) = none := by decide
theorem wrong_start : price q (changed {x with atByte := 1} y) = none := by decide
theorem same_side : price q (changed x x) = none := by decide
theorem not_shared : share x y = .separate x y := by decide

def row : DefinitionList.Site :=
  ⟨0,⟨⟨.equivalent,false,w "s",[],.dash⟩,
      [⟨w "A",w "t",.joint⟩,⟨w "B",w "u",.stop⟩]⟩⟩
def first : Offer := ⟨⟨⟨"v","doc",0,45⟩,0⟩,.series row .conjunctive⟩
def second : Offer := ⟨⟨⟨"v","doc",0,45⟩,1⟩,.series row .disjunctive⟩
def twin := (first,second)
def both := produce twin true true
def longerClause := produce twin true false
theorem two_terms : first.reading ≠ second.reading := by decide
theorem one_surface : DefinitionBook.prose first.reading = DefinitionBook.prose second.reading := by decide
theorem retained : unpack both.text = unpack longerClause.text := by decide
theorem less_text : (size both).clause < (size longerClause).clause := by decide
theorem priced_joint : (price twin both).isSome = true := by decide
theorem priced_separately : (price twin longerClause).isSome = true := by decide
theorem strict_clause :
    (price twin longerClause).map (fun z => decide (z.numerator < z.denominator)) = some true := by decide
theorem misordered : batch [q,twin] [both,fast] = none := by decide
theorem two_records : (batch [q,twin] [fast,both]).map List.length = some 2 := by decide

end IPFSLogic.Tests.DefinitionPrices

#print axioms IPFSLogic.Tests.DefinitionPrices.packed
#print axioms IPFSLogic.Tests.DefinitionPrices.expanded
#print axioms IPFSLogic.Tests.DefinitionPrices.dual
#print axioms IPFSLogic.Tests.DefinitionPrices.positive
#print axioms IPFSLogic.Tests.DefinitionPrices.all_false
#print axioms IPFSLogic.Tests.DefinitionPrices.no_short
#print axioms IPFSLogic.Tests.DefinitionPrices.no_empty
#print axioms IPFSLogic.Tests.DefinitionPrices.no_extra
#print axioms IPFSLogic.Tests.DefinitionPrices.no_reverse
#print axioms IPFSLogic.Tests.DefinitionPrices.no_forged
#print axioms IPFSLogic.Tests.DefinitionPrices.inconsistent
#print axioms IPFSLogic.Tests.DefinitionPrices.exact_fast
#print axioms IPFSLogic.Tests.DefinitionPrices.exact_long
#print axioms IPFSLogic.Tests.DefinitionPrices.cheaper_proof
#print axioms IPFSLogic.Tests.DefinitionPrices.unit
#print axioms IPFSLogic.Tests.DefinitionPrices.longer
#print axioms IPFSLogic.Tests.DefinitionPrices.wrong_scope
#print axioms IPFSLogic.Tests.DefinitionPrices.swapped_docket
#print axioms IPFSLogic.Tests.DefinitionPrices.missing_forward
#print axioms IPFSLogic.Tests.DefinitionPrices.wrong_reverse
#print axioms IPFSLogic.Tests.DefinitionPrices.stale
#print axioms IPFSLogic.Tests.DefinitionPrices.missing_row
#print axioms IPFSLogic.Tests.DefinitionPrices.extra_row
#print axioms IPFSLogic.Tests.DefinitionPrices.empty
#print axioms IPFSLogic.Tests.DefinitionPrices.erased_source
#print axioms IPFSLogic.Tests.DefinitionPrices.erased_term
#print axioms IPFSLogic.Tests.DefinitionPrices.via_term
#print axioms IPFSLogic.Tests.DefinitionPrices.via_text
#print axioms IPFSLogic.Tests.DefinitionPrices.wrong_start
#print axioms IPFSLogic.Tests.DefinitionPrices.same_side
#print axioms IPFSLogic.Tests.DefinitionPrices.not_shared
#print axioms IPFSLogic.Tests.DefinitionPrices.two_terms
#print axioms IPFSLogic.Tests.DefinitionPrices.one_surface
#print axioms IPFSLogic.Tests.DefinitionPrices.retained
#print axioms IPFSLogic.Tests.DefinitionPrices.less_text
#print axioms IPFSLogic.Tests.DefinitionPrices.priced_joint
#print axioms IPFSLogic.Tests.DefinitionPrices.priced_separately
#print axioms IPFSLogic.Tests.DefinitionPrices.strict_clause
#print axioms IPFSLogic.Tests.DefinitionPrices.misordered
#print axioms IPFSLogic.Tests.DefinitionPrices.two_records
end VerifyDefinitionPrices

section VerifyDefinitionAgents

/- Synthetic passage. "applicable" is a test assumption. It supplies no
   scope decision about a statute. -/
set_option autoImplicit false
set_option maxHeartbeats 10000000
set_option maxRecDepth 32000
namespace IPFSLogic.Tests.DefinitionAgents
open USCode USCode.Surface USCode.DefinitionMention
open USCode.DefinitionEviction (Basis Cached reuse)
open USCode.DefinitionReplay (questions)
open USCode.DefinitionScopeFrame (Derivable)
open USCode.DefinitionRevision (start revised)

def passage (lo : Nat) (s : String) : View :=
  ⟨⟨"example","source",lo,lo+s.utf8ByteSize⟩,w s⟩
def left := passage 0 "“x” means y."
def use := passage (left.place.stopByte+1) "x."
def right := passage (use.place.stopByte+1) "“x” means z."
def input := [left,use,right]
def statute : StatuteIndex.Source :=
  ⟨"example","source",left.body ++ w " " ++ use.body ++ w " " ++ right.body⟩
def task : DefinitionConsensus.Question := ⟨⟨use.place,0,w "x"⟩,1,2,3,4⟩
def review : DefinitionDispatch.Review :=
  ⟨statute,input.map View.place,input,task,fun _ _ => .applicable⟩
def offer (v : View) (body : String) : Offer :=
  ⟨⟨v.place,0⟩,.simple ⟨0,.period,false,.equivalent (w "x") (.literal (w body))⟩⟩
def x := offer left "y"
def y := offer right "z"
def keys : Basis := ⟨"policy-v1","TRAIN",input⟩
def fresh := start [some true]
def edit : DefinitionRevision.Edit := ⟨0,0,some true,none⟩
def newer := revised fresh edit
def item := DefinitionPremium.produce (x,y) true true
def saved : Cached := ⟨keys,0,[item]⟩

theorem coverage : questions input = [(x,y)] := by decide
theorem given_left : Derivable [] review ⟨task.site,x⟩ :=
  DefinitionScopeFrame.compiled.mpr (DefinitionScopeFrame.visible_iff.mp (.head _))
theorem given_right : Derivable [] review ⟨task.site,y⟩ :=
  DefinitionScopeFrame.compiled.mpr (DefinitionScopeFrame.visible_iff.mp (.tail _ (.head _)))
theorem linked : (x,y) ∈ questions input :=
  DefinitionPeer.linked (r := review) (x := x) (y := y) given_left given_right
    (Or.inl (by decide))
theorem unresolved :
    ¬ Derivable [] {review with scope := fun _ _ => .pending} ⟨task.site,x⟩ := by
  intro p
  have k := (DefinitionScopeFrame.compiled.mp p).2
  cases k
theorem first_task : (reuse fresh keys saved).map List.length = some 1 := by decide
theorem bad_split : reuse fresh {keys with split := "DEV"} saved = none := by decide
theorem bad_policy : reuse fresh {keys with policy := "policy-v2"} saved = none := by decide
theorem changed_view : reuse fresh {keys with views := [left,right]} saved = none := by decide
theorem no_views :
    reuse fresh {keys with views := []} ⟨{keys with views := []},0,[]⟩ = none := by decide
theorem no_pairs :
    reuse fresh {keys with views := [left]} ⟨{keys with views := [left]},0,[]⟩ = none := by decide
theorem no_policy : reuse fresh {keys with policy := ""} ⟨{keys with policy := ""},0,[item]⟩ = none :=
  by decide
theorem no_role : reuse fresh {keys with split := ""} ⟨{keys with split := ""},0,[item]⟩ = none :=
  by decide
theorem missed_answer : reuse fresh keys {saved with answers := []} = none := by decide
theorem repeated_answer : reuse fresh keys {saved with answers := [item,item]} = none := by decide
theorem false_implication :
    reuse fresh keys {saved with answers := [{item with forward := .implication}]} = none := by decide
theorem later_version : reuse newer keys saved = none := by decide
theorem restored_value :
    reuse (revised newer ⟨1,0,none,some true⟩) keys saved = none := by decide
theorem no_rollback {r : DefinitionRevision.Run} {n t : Nat}
    (h : (r.atStep t).revision = 0)
    (event : DefinitionRevision.history.happens edit r t) (later : t+1 ≤ n) :
    reuse (r.atStep n) keys saved = none :=
  DefinitionEviction.expired r (c := saved) (t := t) h.symm ⟨edit,event⟩ later

end IPFSLogic.Tests.DefinitionAgents

#print axioms IPFSLogic.Tests.DefinitionAgents.coverage
#print axioms IPFSLogic.Tests.DefinitionAgents.given_left
#print axioms IPFSLogic.Tests.DefinitionAgents.given_right
#print axioms IPFSLogic.Tests.DefinitionAgents.linked
#print axioms IPFSLogic.Tests.DefinitionAgents.unresolved
#print axioms IPFSLogic.Tests.DefinitionAgents.first_task
#print axioms IPFSLogic.Tests.DefinitionAgents.bad_split
#print axioms IPFSLogic.Tests.DefinitionAgents.bad_policy
#print axioms IPFSLogic.Tests.DefinitionAgents.changed_view
#print axioms IPFSLogic.Tests.DefinitionAgents.no_views
#print axioms IPFSLogic.Tests.DefinitionAgents.no_pairs
#print axioms IPFSLogic.Tests.DefinitionAgents.no_policy
#print axioms IPFSLogic.Tests.DefinitionAgents.no_role
#print axioms IPFSLogic.Tests.DefinitionAgents.missed_answer
#print axioms IPFSLogic.Tests.DefinitionAgents.repeated_answer
#print axioms IPFSLogic.Tests.DefinitionAgents.false_implication
#print axioms IPFSLogic.Tests.DefinitionAgents.later_version
#print axioms IPFSLogic.Tests.DefinitionAgents.restored_value
#print axioms IPFSLogic.Tests.DefinitionAgents.no_rollback
end VerifyDefinitionAgents

section VerifyJointCreditCases

/- Synthetic single-rule examples only. No transcription or model premise. -/
set_option autoImplicit false
set_option maxRecDepth 8192
set_option maxHeartbeats 5000000
namespace IPFSLogic.Tests.JointCreditCases
open IPFSLogic.Constitution
open IPFSLogic.Constitution.JointCredit
open IPFSLogic.Constitution.CopyPortfolio (Trial Tape words wire base)

def sample : ClausePortfolio.Source :=
  let piece : Clauses.Slice := ⟨11,[.scope],Form.duty "A" .unconditional (Form.fact "File"),[]⟩
  let para : Clauses.Paragraph := ⟨⟨.article 1,some 1,1⟩,"sample",piece,[]⟩
  let part : Clauses.Interval := ⟨0,piece,[32,100,117,116,121,32,105,102,32,88,46]⟩
  ⟨"trial",para,part,Clauses.project para part piece.first 1,Clauses.first_retained para part⟩

def trial : Trial :=
  let ctx : ClausePortfolio.Context := ⟨8,.premise,3,2,1,4⟩
  let now := ClausePortfolio.request sample ctx [] true
  let old := ClausePortfolio.request sample {ctx with review := 3} [] true
  ⟨sample,ctx,[],true,some .close,CachePortfolio.route ⟨now,.close⟩ ⟨old,.close⟩⟩

def key : CollisionBound.Row := (" duty if X.","A\t1\tduty\tp:File")

def toWire : List SourceCopy.Action :=
  [.literal 0 [65,9,49,9],.copy 1 4 4,.literal 8 [9,112,58,70,105,108,101]]

def toWords : List SourceCopy.Action :=
  [.literal 0 [32],.copy 4 4 1,.literal 5 [32,105,102,32,88,46]]

def first : Tape := ⟨toWire,toWords,true,true⟩
def second : Tape := ⟨toWords,toWire,true,true⟩

def panel (q : Trial) (left right : Tape) : Panel :=
  ⟨fun _ => some left,fun _ => some right,fun _ => some q⟩

def good : Panel := panel trial first second

theorem full_pair : Qualified [key] good key :=
  hit_iff.mp (show hit [key] good key = 1 from rfl)

theorem combined_cost :
    amount [key] good key = ⟨(base trial first).numerator,(base trial first).denominator * 109⟩ :=
  rfl

theorem absent_independent_prediction :
    total [key] {good with byWire := fun _ => none} = 0 := rfl

theorem absent_review :
    total [key] {good with review := fun _ => none} = 0 := rfl

theorem each_end_required :
    total [key] (panel trial {first with forwardEnd := false} second) = 0 ∧
    total [key] (panel trial {first with reverseEnd := false} second) = 0 ∧
    total [key] (panel trial first {second with forwardEnd := false}) = 0 ∧
    total [key] (panel trial first {second with reverseEnd := false}) = 0 :=
  ⟨rfl,rfl,rfl,rfl⟩

theorem omitted_return :
    total [key] (panel trial first {second with backward := []}) = 0 := rfl

/-- Both first passes agree. The second return uses the actual shorter
    wording, so a copy valid only on the original wire goes out of bounds. -/
theorem cannot_reuse_original :
    SourceCopy.render (wire sample) [.copy 0 15 0] = some (wire sample) ∧
    SourceCopy.render (words sample) [.copy 0 15 0] = none ∧
    total [key] (panel trial first {second with backward := [.copy 0 15 0]}) = 0 :=
  ⟨rfl,rfl,rfl⟩

def echo : Tape := ⟨[.copy 0 15 0],[.copy 0 15 0],true,true⟩

theorem return_alone :
    SourceCopy.render (wire sample) echo.forward = some (wire sample) ∧
    SourceCopy.render (wire sample) echo.backward = some (wire sample) ∧
    total [key] (panel trial first echo) = 0 := ⟨rfl,rfl,rfl⟩

theorem omitted_proof :
    amount [key] (panel {trial with proof := none} first second) key = ⟨0,1⟩ := rfl

def noStale : CachePortfolio.Offers
  | .stale => none
  | .cold => trial.offers .cold
  | .current => trial.offers .current

theorem missing_scenario :
    amount [key] (panel {trial with offers := noStale} first second) key = ⟨0,1⟩ := rfl

theorem repeated_occurrences : total [key,key] good = 0 := rfl

theorem forward_conflict :
    total [key,(key.1,"different")] good = 0 := rfl

theorem reverse_conflict :
    total [("different",key.2),key] good = 0 := rfl

def onlyKey : Panel :=
  {good with review := fun r => if r = key then some trial else none}

theorem unsubmitted_peer_still_conflicts :
    total [key,(key.1,"different")] onlyKey = 0 := rfl

theorem unsubmitted_row_still_counted :
    total [key,("other","different")] onlyKey = 1 ∧
    total [key,("other","different")] onlyKey < 2 := ⟨rfl,Nat.lt_succ_self 1⟩

theorem wrong_review_binding :
    total [("other",key.2)] good = 0 ∧ total [(key.1,"different")] good = 0 := ⟨rfl,rfl⟩

end IPFSLogic.Tests.JointCreditCases

#print axioms IPFSLogic.Tests.JointCreditCases.full_pair
#print axioms IPFSLogic.Tests.JointCreditCases.combined_cost
#print axioms IPFSLogic.Tests.JointCreditCases.absent_independent_prediction
#print axioms IPFSLogic.Tests.JointCreditCases.absent_review
#print axioms IPFSLogic.Tests.JointCreditCases.each_end_required
#print axioms IPFSLogic.Tests.JointCreditCases.omitted_return
#print axioms IPFSLogic.Tests.JointCreditCases.cannot_reuse_original
#print axioms IPFSLogic.Tests.JointCreditCases.return_alone
#print axioms IPFSLogic.Tests.JointCreditCases.omitted_proof
#print axioms IPFSLogic.Tests.JointCreditCases.missing_scenario
#print axioms IPFSLogic.Tests.JointCreditCases.repeated_occurrences
#print axioms IPFSLogic.Tests.JointCreditCases.forward_conflict
#print axioms IPFSLogic.Tests.JointCreditCases.reverse_conflict
#print axioms IPFSLogic.Tests.JointCreditCases.unsubmitted_peer_still_conflicts
#print axioms IPFSLogic.Tests.JointCreditCases.unsubmitted_row_still_counted
#print axioms IPFSLogic.Tests.JointCreditCases.wrong_review_binding
end VerifyJointCreditCases

section VerifyEvidenceCreditCases

/- A fictional one-byte source and a single content probe. The retained
   records below are generated test data, with no outside authority. -/
set_option autoImplicit false
set_option maxRecDepth 8192
set_option maxHeartbeats 5000000
namespace IPFSLogic.Tests.EvidenceCreditCases
open IPFSLogic.Constitution
open IPFSLogic.Constitution.EvidenceCredit
open IPFSLogic.Constitution.CopyPortfolio (Trial Tape serialize)

def fragment : Clauses.Slice :=
  ⟨1,[.scope],Form.duty "A" .unconditional (Form.fact "F"),[]⟩

def paragraph : Clauses.Paragraph := ⟨⟨.article 1,some 1,1⟩,"demo",fragment,[]⟩
def part : Clauses.Interval := ⟨0,fragment,[70]⟩
def entry : Register.Joined := ⟨paragraph,⟨paragraph.ref,"demo",[70]⟩,[part]⟩

def source : ClausePortfolio.Source :=
  ⟨"trial",paragraph,part,Clauses.project paragraph part fragment.first 1,
    Clauses.first_retained paragraph part⟩

def context : ClausePortfolio.Context := ⟨8,.content,3,2,1,4⟩
def report (ctx : ClausePortfolio.Context) (b : Bool) :=
  PremiseReport.ask (ClausePortfolio.focus source ctx) (Conditions.Probe.fact "F") b

def trial (db : CaseReview.Table) (b : Bool) : Trial :=
  let prior := {context with review := 3}
  let now := ClausePortfolio.request source context db b
  let old := ClausePortfolio.request source prior [report prior b] b
  ⟨source,context,db,b,some .leaf,CachePortfolio.route ⟨now,.leaf⟩ ⟨old,.leaf⟩⟩

def yes := trial [report context true] true
def no := trial [report context false] false
def key : CollisionBound.Row := ("F","A\t1\tduty\tp:F")

def encode : List SourceCopy.Action :=
  [.literal 0 "A\t1\tduty\tp:".toUTF8.data.toList,.copy 0 1 11]
def decode : List SourceCopy.Action := [.copy 11 1 0]
def left : Tape := ⟨encode,decode,true,true⟩
def right : Tape := ⟨decode,encode,true,true⟩

def panel (q : Trial) : JointCredit.Panel :=
  ⟨fun _ => some left,fun _ => some right,fun _ => some q⟩

def ticket (q : Trial) : JointCredit.Ticket := ⟨q,left,right⟩

def review (q : Trial) : Review :=
  ⟨task q,"trial",entry,
    fun generation => if generation = 4 then [CharterIndex.one "trial" source.selected] else [],
    fun d => some (receipt key (ticket q) d)⟩

def baseline := review yes

def score (v : Review) (q : Trial) := amount [key] v (panel q) key

theorem affirmative : 0 < (score baseline yes).numerator :=
  paid_iff.mpr ⟨JointCredit.hit_iff.mp (show JointCredit.hit [key] (panel yes) key = 1 from rfl),rfl⟩

theorem negative : 0 < (score (review no) no).numerator :=
  paid_iff.mpr ⟨JointCredit.hit_iff.mp (show JointCredit.hit [key] (panel no) key = 1 from rfl),rfl⟩

theorem signed_testimony {f : Conditions.Probe → Prop}
    (good : GateReports.Trusted (task yes).point (task yes).reports f) :
    f (.fact "F") :=
  trusted (v := baseline) (rows := [key]) (p := panel yes) (r := key) good affirmative

theorem signed_refutation {f : Conditions.Probe → Prop}
    (good : GateReports.Trusted (task no).point (task no).reports f) :
    ¬f (.fact "F") :=
  trusted (v := review no) (rows := [key]) (p := panel no) (r := key) good negative

theorem opposite_record :
    score baseline no = ⟨0,1⟩ ∧ score (review no) yes = ⟨0,1⟩ := ⟨rfl,rfl⟩

def unknown := trial [] true
def clash := trial [report context true,report context false] true

theorem warning_or_wait :
    ballot (task clash) = .warn ∧ ballot (task unknown) = .wait ∧
    score (review clash) clash = ⟨0,1⟩ ∧ score (review unknown) unknown = ⟨0,1⟩ :=
  ⟨rfl,rfl,rfl,rfl⟩

theorem wrong_sign :
    ballot (task (trial [report context false] true)) = .prove false .leaf ∧
    score (review (trial [report context false] true)) (trial [report context false] true) =
      ⟨0,1⟩ := ⟨rfl,rfl⟩

theorem wrong_generation_or_edition :
    score {baseline with current := fun n => if n = 3 then checks baseline else []} yes = ⟨0,1⟩ ∧
    score {baseline with edition := "other"} yes = ⟨0,1⟩ := ⟨rfl,rfl⟩

theorem detached_paragraph :
    score {baseline with entry := {entry with source := {entry.source with content := [71]}}} yes =
      ⟨0,1⟩ := rfl

def changeReverse (alter : Receipt → Receipt) : Review :=
  {baseline with retained := fun
    | .forward => baseline.retained .forward
    | .reverse => some (alter (receipt key (ticket yes) .reverse))}

theorem missing_or_reused :
    score {baseline with retained := fun
      | .forward => baseline.retained .forward
      | .reverse => none} yes = ⟨0,1⟩ ∧
    score {baseline with retained := fun _ => baseline.retained .forward} yes = ⟨0,1⟩ :=
  ⟨rfl,rfl⟩

/-- Exact reverse bytes with a forward tag still belong to the wrong leg. -/
theorem direction_matters :
    score (changeReverse (fun x => {x with program := .byWords (serialize right)})) yes = ⟨0,1⟩ :=
  rfl

theorem altered_record :
    score (changeReverse (fun x => {x with row := ("G",key.2)})) yes = ⟨0,1⟩ ∧
    score (changeReverse (fun x => {x with decision := .warn})) yes = ⟨0,1⟩ ∧
    score (changeReverse (fun x => {x with submitted := some .close})) yes = ⟨0,1⟩ ∧
    score (changeReverse (fun x => {x with stale := none})) yes = ⟨0,1⟩ :=
  ⟨rfl,rfl,rfl,rfl⟩

def alternative : Tape := {left with forward := [.literal 0 key.2.toUTF8.data.toList]}
def secondPanel : JointCredit.Panel := {panel yes with byWords := fun _ => some alternative}

/-- Replacing the program by an independently successful one changes
    the submitted bytes and the price. Prior observations cannot pay it. -/
theorem same_text_new_program :
    JointCredit.hit [key] secondPanel key = 1 ∧
    amount [key] baseline secondPanel key = ⟨0,1⟩ := ⟨rfl,rfl⟩

def deriveAgain : Trial :=
  {yes with offers := fun
    | .current => some ⟨some ⟨task yes,.leaf⟩,.derive⟩
    | .cold => yes.offers .cold
    | .stale => yes.offers .stale}

theorem changed_action :
    JointCredit.hit [key] (panel deriveAgain) key = 1 ∧
    score baseline deriveAgain = ⟨0,1⟩ ∧ agrees (review deriveAgain) (panel deriveAgain) key = true :=
  ⟨rfl,rfl,rfl⟩

/-- Agreement on a failed cache attempt cannot produce classified credit.
    The offered derivation itself is valid but the current row is invalid. -/
def badCache : Trial :=
  {yes with offers := fun
    | .current => some ⟨some ⟨task yes,.close⟩,.derive⟩
    | .cold => yes.offers .cold
    | .stale => yes.offers .stale}

theorem current_requires_replay :
    agrees (review badCache) (panel badCache) key = true ∧
    score (review badCache) badCache = ⟨0,1⟩ := ⟨rfl,rfl⟩

def extra := trial [report context true,report {context with review := 3} false] true

/-- The additional old report leaves the current gate and proposed
    answer unchanged. Even matching new receipts cannot change the task. -/
theorem ordered_table_pinned :
    JointCredit.hit [key] (panel extra) key = 1 ∧
    score {(review extra) with expected := task yes} extra = ⟨0,1⟩ := ⟨rfl,rfl⟩

theorem occurrence_scope :
    amount [key,key] baseline (panel yes) key = ⟨0,1⟩ ∧
    amount [key,(key.1,"other")] baseline (panel yes) key = ⟨0,1⟩ ∧
    amount [("other",key.2),key] baseline (panel yes) key = ⟨0,1⟩ :=
  ⟨rfl,rfl,rfl⟩

end IPFSLogic.Tests.EvidenceCreditCases

#print axioms IPFSLogic.Tests.EvidenceCreditCases.affirmative
#print axioms IPFSLogic.Tests.EvidenceCreditCases.negative
#print axioms IPFSLogic.Tests.EvidenceCreditCases.signed_testimony
#print axioms IPFSLogic.Tests.EvidenceCreditCases.signed_refutation
#print axioms IPFSLogic.Tests.EvidenceCreditCases.opposite_record
#print axioms IPFSLogic.Tests.EvidenceCreditCases.warning_or_wait
#print axioms IPFSLogic.Tests.EvidenceCreditCases.wrong_sign
#print axioms IPFSLogic.Tests.EvidenceCreditCases.wrong_generation_or_edition
#print axioms IPFSLogic.Tests.EvidenceCreditCases.detached_paragraph
#print axioms IPFSLogic.Tests.EvidenceCreditCases.missing_or_reused
#print axioms IPFSLogic.Tests.EvidenceCreditCases.direction_matters
#print axioms IPFSLogic.Tests.EvidenceCreditCases.altered_record
#print axioms IPFSLogic.Tests.EvidenceCreditCases.same_text_new_program
#print axioms IPFSLogic.Tests.EvidenceCreditCases.changed_action
#print axioms IPFSLogic.Tests.EvidenceCreditCases.current_requires_replay
#print axioms IPFSLogic.Tests.EvidenceCreditCases.ordered_table_pinned
#print axioms IPFSLogic.Tests.EvidenceCreditCases.occurrence_scope
end VerifyEvidenceCreditCases

section VerifyElectionLimitCases

/- Synthetic dates, rolls, persons and service credits. These probes
   exercise the conditional interpretation, without historical claims. -/
set_option autoImplicit false
namespace IPFSLogic.Tests.ElectionLimitCases
open Constitution Constitution.ElectionLimit

def clock : Repeal.Calendar :=
  ⟨fun t => 1900+t,fun t => t+7,fun t => t+1,Nat.lt_succ_self⟩

def chamber : Ratification.Vote := ⟨[1,2,3],[1,2]⟩

def ballot : Ratification.Docket :=
  ⟨[1,2,3,4],.congress chamber chamber,true,.legislatures,.legislatures,
    [1,2,3],1908,false,false,[],[]⟩

def adoption : Adoption :=
  ⟨clock,⟨1,8,ballot⟩,0,9,fun q => if q = .fact "operative" then .yes else .unknown⟩

theorem at_deadline :
    Certified adoption ∧
    Ratification.distinct ballot.ratifiers * 4 = Ratification.distinct ballot.states * 3 ∧
    adoption.filing.ratification = clock.lastInSevenYears adoption.filing.submitted :=
  ⟨⟨⟨chamber,chamber,rfl⟩,by decide,by decide,by decide,rfl⟩,rfl,rfl⟩

theorem reached : Reached adoption 10 := ⟨at_deadline.1,by decide⟩

theorem necessity_only :
    Repeal.timely clock adoption.filing .legislatures ∧
    ¬Certified {adoption with status := fun _ => .unknown} ∧ ¬Reached adoption 8 :=
  ⟨at_deadline.1.timely,(fun h => nomatch h.reported),fun h => (by decide : ¬9 ≤ 8) h.2⟩

theorem too_late :
    let f : Repeal.Filing := ⟨1,9,{ballot with yearMade := 1909}⟩
    Ratification.check f.vote = true ∧ ¬Certified {adoption with filing := f} :=
  ⟨by decide,fun h => (by decide : ¬9 ≤ 8) h.timely.2.2.2.2⟩

theorem conventions :
    let f : Repeal.Filing :=
      ⟨1,8,{ballot with designated := .conventions,observed := .conventions}⟩
    Repeal.timely clock f .conventions ∧ ¬Certified {adoption with filing := f} :=
  ⟨by decide,fun h => nomatch h.timely.2.1⟩

def edge : Credit := ⟨2,0⟩
def extra : Credit := ⟨2,1⟩

def measure (d : Credit) (person term t : Nat) : Option Credit :=
  if person = 7 ∧ term < 2 ∧ 10 + 8 * term ≤ t then some d else none

def sample (atProposal mode : Capacity) (winner prior : Nat) (d : Credit) : History where
  term := fun i => ⟨4 + 8*i,12 + 8*i,some winner⟩
  serves := fun person role u => person = 7 ∧
    (if u = 0 then role = atProposal
     else ((6 ≤ u ∧ u < 12) ∨ (14 ≤ u ∧ u < 20)) ∧ role = mode)
  credit := measure d
  priorElections := fun _ _ => prior

theorem acting_at_proposal (mode : Capacity) (winner prior : Nat) (d : Credit) :
    (sample .acting mode winner prior d).serves 7 .acting adoption.proposal ∧
    ¬(sample .acting mode winner prior d).serves 7 .holding adoption.proposal :=
  ⟨⟨rfl,rfl⟩,fun h => nomatch (show Capacity.holding = .acting from h.2)⟩

theorem served (mode : Capacity) (winner prior : Nat) (d : Credit) :
    Served (sample .acting mode winner prior d) 7 0 10 :=
  ⟨8,mode,(by decide : 4 ≤ 8 ∧ 8 < 12),by decide,
    ⟨rfl,⟨.inl (by decide : 6 ≤ 8 ∧ 8 < 12),rfl⟩⟩⟩

theorem strict_boundary (mode : Capacity) (t : Nat) :
    ¬LongService (sample .acting mode 3 1 edge) 7 t := by
  rintro ⟨i,_,d,_,_,_,record,more⟩
  change measure edge 7 i t = some d at record
  unfold measure at record
  split at record
  · have same := Option.some.inj record
    rw [← same] at more
    exact (by decide : ¬((2 : Nat) < 2 ∨ ((2 : Nat) = 2 ∧ 0 < (0 : Nat)))) more
  · cases record

theorem cannot_pool :
    let h := sample .acting .acting 3 1 edge
    h.credit 7 0 18 = some edge ∧ h.credit 7 1 18 = some edge ∧
    2 < edge.years + edge.years ∧ ¬LongService h 7 18 :=
  ⟨rfl,rfl,by decide,strict_boundary .acting 18⟩

theorem own_term (mode : Capacity) :
    ¬LongService (sample .acting mode 7 1 extra) 7 10 := by
  rintro ⟨_,other,_,winner,different,_⟩
  have same : (7 : Nat) = other := Option.some.inj winner
  exact different same.symm

theorem fraction_over (mode : Capacity) :
    LongService (sample .acting mode 3 1 extra) 7 10 :=
  ⟨0,3,extra,rfl,by decide,served mode 3 1 extra,rfl,.inr ⟨rfl,by decide⟩⟩

/-- Supplying only completed years at this probe loses a material fraction. -/
theorem truncated_years :
    let report : Conditions.Record := ⟨fun _ => .unknown,fun k =>
      if k = serviceKey then some extra.years else none⟩
    Conditions.inspect report (.quantity serviceKey .above 2) = .no ∧
    LongService (sample .acting .acting 3 1 extra) 7 10 :=
  ⟨rfl,fraction_over .acting⟩

theorem second_election (mode : Capacity) :
    ¬Exceeds adoption (sample .acting mode 3 1 edge) 7 10 .election ∧
    Exceeds adoption (sample .acting mode 3 1 extra) 7 10 .election ∧
    ¬Exceeds adoption (sample .acting mode 7 1 extra) 7 10 .election := by
  refine ⟨?_,election_iff.mpr ⟨reached,(acting_at_proposal mode 3 1 extra).2,
      .inr ⟨fraction_over mode,Nat.le_refl 1⟩⟩,?_⟩
  · intro hit
    exact (election_iff.mp hit).2.2.elim (by decide : ¬2 ≤ 1)
      (fun h => strict_boundary mode 10 h.1)
  · intro hit
    exact (election_iff.mp hit).2.2.elim (by decide : ¬2 ≤ 1)
      (fun h => own_term mode h.1)

theorem first_and_third :
    ¬Exceeds adoption (sample .acting .holding 3 0 extra) 7 10 .election ∧
    Exceeds adoption (sample .acting .holding 3 2 edge) 7 10 .election := by
  refine ⟨?_,election_iff.mpr ⟨reached,(acting_at_proposal .holding 3 2 edge).2,
    .inl (Nat.le_refl 2)⟩⟩
  intro hit
  exact (election_iff.mp hit).2.2.elim (by decide : ¬2 ≤ 0)
    (fun h => (by decide : ¬1 ≤ 0) h.2)

theorem actual_holder (a : Action) (t : Nat) (prior : Nat) :
    ¬Exceeds adoption (sample .holding .acting 3 prior extra) 7 t a :=
  proposal_holder ⟨rfl,rfl⟩

theorem continuation_is_not_election (role : Capacity) :
    let h := sample .acting .acting 3 1 extra
    Remainder adoption h 7 10 (.serve 0 role) ∧
    ¬Exceeds adoption h 7 10 (.serve 0 role) ∧
    Exceeds adoption h 7 10 .election ∧ ¬Remainder adoption h 7 10 .election := by
  have rest : Remainder adoption (sample .acting .acting 3 1 extra) 7 10 (.serve 0 role) :=
    ⟨reached,⟨by decide,by decide⟩,served .acting 3 1 extra,⟨by decide,by decide⟩⟩
  exact ⟨rest,separate rest,(second_election .acting).2.1,fun impossible => impossible⟩

theorem remainder_ends (role : Capacity) :
    let h := sample .acting .acting 3 1 extra
    ¬Remainder adoption h 7 12 (.serve 0 role) ∧
    ¬Remainder adoption h 7 18 (.serve 1 role) :=
  ⟨end_of_term (Nat.le_refl 12),fun rest => (by decide : ¬12 ≤ 9) rest.2.1.1⟩

/-- Service in the term need not coincide with the date of operation. -/
theorem acting_later :
    let h := {sample .acting .acting 3 1 edge with
      serves := fun person role u => person = 7 ∧ role = .acting ∧ u = 10,
      credit := fun _ _ _ => none}
    ¬h.serves 7 .acting adoption.operative ∧
    Remainder adoption h 7 10 (.serve 0 .holding) ∧ ¬LongService h 7 10 := by
  refine ⟨fun atStart => (by decide : (9 : Nat) ≠ 10) atStart.2.2,?_,?_⟩
  · exact ⟨reached,⟨by decide,by decide⟩,
      ⟨10,.acting,⟨by decide,by decide⟩,Nat.le_refl _,⟨rfl,rfl,rfl⟩⟩,⟨by decide,by decide⟩⟩
  · rintro ⟨_,_,_,_,_,_,credit,_⟩
    cases credit

theorem unresolved_service :
    let o : Conditions.Probe → Norms.Observation :=
      fun q => if q = .fact holderKey then .no else .unknown
    Conditions.evaluate o (rule .general).antecedent = .yes ∧
    Conditions.evaluate o (rule .afterService).antecedent = .unknown :=
  ⟨rfl,rfl⟩

theorem retained_without_review {xs : List Register.Joined}
    (read : Transcription.read Transcription.paragraphs = some xs)
    (s : Part) (p : Clauses.Proposed) (here : p ∈ readings s) :
    ReviewClauses.chosen ⟨Transcription.witnessId,xs,[]⟩
      (CharterIndex.one Transcription.witnessId p) ≠ true :=
  fun yes => nomatch (review_required read here []).mp yes

end IPFSLogic.Tests.ElectionLimitCases

#print axioms IPFSLogic.Tests.ElectionLimitCases.at_deadline
#print axioms IPFSLogic.Tests.ElectionLimitCases.reached
#print axioms IPFSLogic.Tests.ElectionLimitCases.necessity_only
#print axioms IPFSLogic.Tests.ElectionLimitCases.too_late
#print axioms IPFSLogic.Tests.ElectionLimitCases.conventions
#print axioms IPFSLogic.Tests.ElectionLimitCases.acting_at_proposal
#print axioms IPFSLogic.Tests.ElectionLimitCases.served
#print axioms IPFSLogic.Tests.ElectionLimitCases.strict_boundary
#print axioms IPFSLogic.Tests.ElectionLimitCases.cannot_pool
#print axioms IPFSLogic.Tests.ElectionLimitCases.own_term
#print axioms IPFSLogic.Tests.ElectionLimitCases.fraction_over
#print axioms IPFSLogic.Tests.ElectionLimitCases.truncated_years
#print axioms IPFSLogic.Tests.ElectionLimitCases.second_election
#print axioms IPFSLogic.Tests.ElectionLimitCases.first_and_third
#print axioms IPFSLogic.Tests.ElectionLimitCases.actual_holder
#print axioms IPFSLogic.Tests.ElectionLimitCases.continuation_is_not_election
#print axioms IPFSLogic.Tests.ElectionLimitCases.remainder_ends
#print axioms IPFSLogic.Tests.ElectionLimitCases.acting_later
#print axioms IPFSLogic.Tests.ElectionLimitCases.unresolved_service
#print axioms IPFSLogic.Tests.ElectionLimitCases.retained_without_review
end VerifyElectionLimitCases

section VerifyIntervalCreditCases

/- Fictional two-rule interval. The evaluator's requests, review table
   and archived attempts are specified independently of submitted trials.
   Neither the observations nor their provenance have outside authority. -/
set_option autoImplicit false
set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace IPFSLogic.Tests.IntervalCreditCases
open IPFSLogic.Constitution
open IPFSLogic.Constitution.IntervalCredit
open IPFSLogic.Constitution.CopyPortfolio (Trial Tape serialize)
open IPFSLogic.Constitution.EvidenceCredit (Review Receipt)
open IPFSLogic.Constitution.CachePortfolio (Request)

def ruleF := Form.duty "A" .unconditional (Form.fact "F")
def ruleG := Form.duty "B" .unconditional (Form.fact "G")
def fragment : Clauses.Slice := ⟨2,[.scope],ruleF,[ruleG]⟩
def paragraph : Clauses.Paragraph := ⟨⟨.article 1,some 1,1⟩,"demo",fragment,[]⟩
def part : Clauses.Interval := ⟨0,fragment,[70,71]⟩
def entry : Register.Joined := ⟨paragraph,⟨paragraph.ref,"demo",[70,71]⟩,[part]⟩
def key : CollisionBound.Row := ("FG","A\t1\tduty\tp:F\nB\t1\tduty\tp:G")
def fixed : Scope := ⟨"trial",entry,part,[key],key⟩

def first := Clauses.project paragraph part ruleF 1
def second := Clauses.project paragraph part ruleG 2
def sourceF : ClausePortfolio.Source :=
  ⟨"trial",paragraph,part,first,Clauses.first_retained paragraph part⟩
def sourceG : ClausePortfolio.Source :=
  ⟨"trial",paragraph,part,second,.tail _ (.head _)⟩

def now : ClausePortfolio.Context := ⟨8,.content,3,2,1,4⟩
def prior : ClausePortfolio.Context := {now with review := 3}
def reportsF (ctx : ClausePortfolio.Context) : CaseReview.Table :=
  [PremiseReport.ask (ClausePortfolio.focus sourceF ctx) (.fact "F") true]
def reportsG (ctx : ClausePortfolio.Context) : CaseReview.Table :=
  [PremiseReport.ask (ClausePortfolio.focus sourceG ctx) (.fact "G") false]
def askF (ctx : ClausePortfolio.Context) := ClausePortfolio.request sourceF ctx (reportsF ctx) true
def askG (ctx : ClausePortfolio.Context) := ClausePortfolio.request sourceG ctx (reportsG ctx) false

def encode : List SourceCopy.Action :=
  [.literal 0 "A\t1\tduty\tp:".toUTF8.data.toList,.copy 0 1 11,
   .literal 12 "\nB\t1\tduty\tp:".toUTF8.data.toList,.copy 1 1 24]
def decode : List SourceCopy.Action := [.copy 11 1 0,.copy 24 1 1]
def left : Tape := ⟨encode,decode,true,true⟩
def right : Tape := ⟨decode,encode,true,true⟩

def archive (asked old : Request) (d : CollisionBound.Direction) : Receipt :=
  ⟨key,asked,.prove asked.want .leaf,some .leaf,
    some (none,⟨.derive .leaf,[],asked.reference,[]⟩),
    some (some ⟨asked,.leaf⟩,⟨.load,[],asked.reference,[]⟩),
    some (some ⟨old,.leaf⟩,⟨.derive .leaf,[],asked.reference,[]⟩),
    match d with
    | .forward => .byWords (serialize left)
    | .reverse => .byWire (serialize right)⟩

def board (generation : Nat) : List CharterIndex.Item :=
  if generation = 4 then [CharterIndex.one "trial" first,CharterIndex.one "trial" second] else []

def reviewF : Review :=
  ⟨askF now,"trial",entry,board,fun d => some (archive (askF now) (askF prior) d)⟩
def reviewG : Review :=
  ⟨askG now,"trial",entry,board,fun d => some (archive (askG now) (askG prior) d)⟩
def reviews := [reviewF,reviewG]

def programs : Programs := ⟨fun _ => some left,fun _ => some right⟩
def trialF : Trial :=
  ⟨sourceF,now,reportsF now,true,some .leaf,
    CachePortfolio.route ⟨askF now,.leaf⟩ ⟨askF prior,.leaf⟩⟩
def trialG : Trial :=
  ⟨sourceG,now,reportsG now,false,some .leaf,
    CachePortfolio.route ⟨askG now,.leaf⟩ ⟨askG prior,.leaf⟩⟩
def trials := [trialF,trialG]
def bill := [value fixed programs reviewF trialF,value fixed programs reviewG trialG]

theorem exact_interval :
    required fixed = [first,second] ∧
    EvidenceCredit.ballot (askF now) = .prove true .leaf ∧
    EvidenceCredit.ballot (askG now) = .prove false .leaf ∧
    prices fixed reviews programs trials = some bill := ⟨rfl,rfl,rfl,rfl⟩

theorem both_prices :
    0 < (value fixed programs reviewF trialF).numerator ∧
    0 < (value fixed programs reviewG trialG).numerator := by
  have paid := prices_iff.mp exact_interval.2.2.2
  cases paid with
  | cons ok rest =>
    cases rest with
    | cons next _ => exact ⟨ok.2,next.2⟩

/-- The entire wire and both cycles are already right at the first
    rule. It earns its own credit but cannot pay the interval alone. -/
theorem no_prefix :
    0 < (value fixed programs reviewF trialF).numerator ∧
    prices fixed [reviewF] programs [trialF] = none ∧
    prices fixed reviews programs [trialF] = none ∧
    prices fixed [reviewF] programs trials = none ∧
    prices fixed [] programs [] = none := ⟨both_prices.1,rfl,rfl,rfl,rfl⟩

theorem no_surplus :
    prices fixed [reviewF,reviewG,reviewF] programs trials = none ∧
    prices fixed reviews programs [trialF,trialG,trialF] = none ∧
    prices fixed [reviewF,reviewG,reviewF] programs [trialF,trialG,trialF] = none :=
  ⟨rfl,rfl,rfl⟩

theorem no_permutation :
    prices fixed [reviewG,reviewF] programs trials = none ∧
    prices fixed reviews programs [trialG,trialF] = none ∧
    prices fixed [reviewG,reviewF] programs [trialG,trialF] = none ∧
    prices fixed [reviewF,reviewF] programs [trialF,trialF] = none :=
  ⟨rfl,rfl,rfl,rfl⟩

/-- The same rule at a different ordinal cannot replace this review. -/
def otherOrdinal : Review :=
  let ask := askG now
  let other := CharterIndex.one "trial" (Clauses.project paragraph part ruleG 1)
  {reviewG with expected := {ask with point := {ask.point with
    source := {ask.point.source with item := other}}}}

theorem ordinal_required :
    (EvidenceCredit.item otherOrdinal).reading = (EvidenceCredit.item reviewG).reading ∧
    prices fixed [reviewF,otherOrdinal] programs trials = none := ⟨rfl,rfl⟩

theorem fixed_source :
    prices {fixed with edition := "other"} reviews programs trials = none ∧
    prices {fixed with part := {part with words := [71,70]}} reviews programs trials = none ∧
    prices {fixed with entry := {entry with source := {entry.source with content := [71,70]}}}
      reviews programs trials = none := ⟨rfl,rfl,rfl⟩

theorem no_ambiguous_population :
    prices {fixed with population := []} reviews programs trials = none ∧
    prices {fixed with population := [key,key]} reviews programs trials = none ∧
    prices {fixed with population := [key,(key.1,"else")]} reviews programs trials = none ∧
    prices {fixed with population := [("else",key.2),key]} reviews programs trials = none :=
  ⟨rfl,rfl,rfl,rfl⟩

theorem second_needs_review :
    prices fixed [reviewF,{reviewG with current := fun _ => [CharterIndex.one "trial" first]}]
      programs trials = none ∧
    prices fixed reviews programs [trialF,{trialG with proof := none}] = none := ⟨rfl,rfl⟩

theorem each_observation :
    prices fixed [reviewF,{reviewG with retained := fun
      | .forward => none
      | .reverse => reviewG.retained .reverse}] programs trials = none ∧
    prices fixed [reviewF,{reviewG with retained := fun
      | .forward => reviewG.retained .forward
      | .reverse => none}] programs trials = none ∧
    prices fixed [reviewF,{reviewG with retained := reviewF.retained}] programs trials = none :=
  ⟨rfl,rfl,rfl⟩

theorem both_predictors :
    prices fixed reviews {programs with byWords := fun _ => none} trials = none ∧
    prices fixed reviews {programs with byWire := fun _ => none} trials = none ∧
    prices fixed reviews {programs with byWire := fun _ => some {right with backward := []}}
      trials = none := ⟨rfl,rfl,rfl⟩

theorem all_scenarios :
    prices fixed reviews programs [trialF,{trialG with offers := fun
      | .cold => none
      | .current => trialG.offers .current
      | .stale => trialG.offers .stale}] = none ∧
    prices fixed reviews programs [trialF,{trialG with offers := fun
      | .cold => trialG.offers .cold
      | .current => none
      | .stale => trialG.offers .stale}] = none ∧
    prices fixed reviews programs [trialF,{trialG with offers := fun
      | .cold => trialG.offers .cold
      | .current => trialG.offers .current
      | .stale => none}] = none := ⟨rfl,rfl,rfl⟩

/-- An archive can faithfully record an invalid load. Reusing the first
    proof cache on the second task still fails independent classification. -/
def crossed : Trial :=
  {trialG with offers := CachePortfolio.route ⟨askF now,.leaf⟩ ⟨askG prior,.leaf⟩}
def crossedReview : Review :=
  {reviewG with retained := fun d => some {(archive (askG now) (askG prior) d) with current := some (some ⟨askF now,.leaf⟩,⟨.load,[],(askG now).reference,[]⟩)}}

theorem independent_cache_replay :
    EvidenceCredit.agrees crossedReview (panel programs crossed) key = true ∧
    prices fixed [reviewF,crossedReview] programs [trialF,crossed] = none := ⟨rfl,rfl⟩

end IPFSLogic.Tests.IntervalCreditCases

#print axioms IPFSLogic.Tests.IntervalCreditCases.exact_interval
#print axioms IPFSLogic.Tests.IntervalCreditCases.both_prices
#print axioms IPFSLogic.Tests.IntervalCreditCases.no_prefix
#print axioms IPFSLogic.Tests.IntervalCreditCases.no_surplus
#print axioms IPFSLogic.Tests.IntervalCreditCases.no_permutation
#print axioms IPFSLogic.Tests.IntervalCreditCases.ordinal_required
#print axioms IPFSLogic.Tests.IntervalCreditCases.fixed_source
#print axioms IPFSLogic.Tests.IntervalCreditCases.no_ambiguous_population
#print axioms IPFSLogic.Tests.IntervalCreditCases.second_needs_review
#print axioms IPFSLogic.Tests.IntervalCreditCases.each_observation
#print axioms IPFSLogic.Tests.IntervalCreditCases.both_predictors
#print axioms IPFSLogic.Tests.IntervalCreditCases.all_scenarios
#print axioms IPFSLogic.Tests.IntervalCreditCases.independent_cache_replay
end VerifyIntervalCreditCases

section VerifyCompensationCases

/- Fictional dockets on a discrete clock. Every negative in the complete
   journals below is an explicit fixture observation. -/
set_option autoImplicit false
set_option maxRecDepth 4096
set_option maxHeartbeats 1000000
namespace IPFSLogic.Tests.CompensationCases
open Constitution.Compensation

def quiet : Journal := fun _ _ => .no

def onlyPoll (kind : Contest) (day : Nat) : Journal :=
  fun k i => if k = kind ∧ i = day then .yes else .no

def service (office : Office) : Docket where
  actor := 7
  capacity := .recipient
  beneficiary := 7
  office := office
  matter := .service
  covered := fun _ => .yes
  instant := 5
  electedPeriod := some ⟨3,6⟩
  continuance := some ⟨2,8⟩
  enactment := none
  elections := fun _ _ => .unknown
  rates := none
  received := .yes
  setByLaw := .yes
  fromTreasury := .yes
  statedTime := fun i => if i = 5 then .yes else .no
  payer := .unitedStates
  effective := .unknown

def adjustment (office : Office) (newRate : Nat) : Docket :=
  {service office with actor := 8, capacity := .compensationAuthority, rates := some ⟨100,newRate⟩}

def law (j : Journal) : Docket :=
  {adjustment .senator 110 with actor := 20, capacity := .law, enactment := some 2, elections := j}

def extra (p : Payer) : Docket :=
  {service .president with matter := .otherEmolument, payer := p}

theorem retained_only (rows : List Constitution.Register.Joined) (k : Slot) :
    Constitution.ReviewClauses.chosen ⟨Constitution.Transcription.witnessId,rows,[]⟩
      (item k) ≠ true :=
  Constitution.ReviewClauses.need_review ⟨Constitution.Transcription.witnessId,rows,[]⟩
    Constitution.Transcription.witnessId (proposal k)
    (fun h => nomatch h)

theorem independent_ordinals :
    (proposal .presidentPay).location.stop = (proposal .presidentChange).location.stop ∧
    (proposal .presidentPay).location.ordinal = 1 ∧
    (proposal .presidentChange).location.ordinal = 2 ∧
    (proposal .judgePay).location.ordinal = 2 ∧
    (proposal .judgeCut).location.ordinal = 3 ∧
    (proposal .intervention).rule.force = .constitutive :=
  ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩

theorem chamber_rights :
    result (service .senator) .memberPay = .active ∧
    result (service .representative) .memberPay = .active ∧
    body (service .representative) .memberPay = .yes ∧
    result (service .senator) .intervention = .inactive :=
  ⟨rfl,rfl,rfl,rfl⟩

theorem law_and_treasury_separate :
    body {service .senator with setByLaw := .unknown} .memberPay = .unknown ∧
    body {service .senator with fromTreasury := .no} .memberPay = .no ∧
    body {service .senator with received := .no} .memberPay = .no ∧
    result {service .senator with received := .no} .memberPay = .active :=
  ⟨rfl,rfl,rfl,rfl⟩

theorem actor_and_service :
    result {service .senator with actor := 8} .memberPay = .inactive ∧
    result (service .president) .presidentChange = .inactive ∧
    result (adjustment .president 90) .presidentPay = .inactive ∧
    result {service .president with matter := .other} .presidentPay = .inactive ∧
    result (service .other) .judgePay = .inactive :=
  ⟨rfl,rfl,rfl,rfl,rfl⟩

theorem no_takings_route (k : Slot) :
    result {law quiet with matter := .taking} k = .inactive ∧
    result {service .senator with matter := .taking} k = .inactive ∧
    result {adjustment .supremeJudge 80 with matter := .taking} k = .inactive := by
  cases k <;> exact ⟨rfl,rfl,rfl⟩

theorem unrelated_probes :
    evidence (adjustment .president 90) .presidentChange
      (.fact "diminishJudicialCompensation") = .unknown ∧
    evidence (adjustment .inferiorJudge 90) .judgeCut
      (.fact "decreasePresidentialCompensation") = .unknown ∧
    evidence (law quiet) .intervention
      (.fact "serviceCompensationSetByLawPaidFromUSTreasury") = .unknown ∧
    evidence (service .senator) .memberPay
      (.fact "interveningElectionOfRepresentatives") = .unknown :=
  ⟨rfl,rfl,rfl,rfl⟩

theorem wrong_body :
    body (adjustment .president 90) .judgeCut = .unknown ∧
    body (adjustment .inferiorJudge 90) .presidentChange = .unknown ∧
    body {service .senator with actor := 8} .memberPay = .unknown ∧
    body (service .president) .otherEmolument = .unknown ∧
    body {law quiet with matter := .taking, effective := .yes} .intervention = .unknown :=
  ⟨rfl,rfl,rfl,rfl,rfl⟩

theorem takings_no_payment_report (k : Slot) :
    body {service .senator with matter := .taking} k = .unknown := by
  apply outside_body
  cases k <;> rfl

theorem payment_clock :
    result (service .president) .presidentPay = .active ∧
    body (service .president) .presidentPay = .yes ∧
    body {service .president with instant := 4} .presidentPay = .no ∧
    result (service .supremeJudge) .judgePay = .active ∧
    result (service .inferiorJudge) .judgePay = .active ∧
    body {service .inferiorJudge with statedTime := fun _ => .unknown} .judgePay = .unknown :=
  ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩

theorem asymmetric_changes :
    result (adjustment .president 110) .presidentChange = .active ∧
    body (adjustment .president 110) .presidentChange = .yes ∧
    body (adjustment .president 90) .presidentChange = .yes ∧
    body (adjustment .president 100) .presidentChange = .no ∧
    result (adjustment .supremeJudge 110) .judgeCut = .active ∧
    body (adjustment .supremeJudge 110) .judgeCut = .no ∧
    body (adjustment .inferiorJudge 90) .judgeCut = .yes :=
  ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩

theorem different_office_clocks :
    result {adjustment .president 90 with instant := 3} .presidentChange = .active ∧
    result {adjustment .president 90 with instant := 6} .presidentChange = .inactive ∧
    result {adjustment .inferiorJudge 90 with instant := 6} .judgeCut = .active ∧
    result {adjustment .inferiorJudge 90 with instant := 8} .judgeCut = .inactive :=
  ⟨rfl,rfl,rfl,rfl⟩

theorem missing_and_bad_dates :
    result {adjustment .president 110 with electedPeriod := none} .presidentChange = .undecided ∧
    result {adjustment .supremeJudge 90 with continuance := some ⟨3,3⟩} .judgeCut = .undecided ∧
    result {adjustment .inferiorJudge 90 with continuance := some ⟨6,2⟩} .judgeCut = .undecided :=
  ⟨rfl,rfl,rfl⟩

theorem other_emolument :
    result (extra .state) .otherEmolument = .active ∧
    body (extra .state) .otherEmolument = .yes ∧
    body (extra .unitedStates) .otherEmolument = .yes ∧
    body (extra .other) .otherEmolument = .no ∧
    body (extra .unknown) .otherEmolument = .unknown ∧
    result (service .president) .otherEmolument = .inactive ∧
    result {extra .state with instant := 6} .otherEmolument = .inactive :=
  ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩

theorem both_directions :
    result (law quiet) .intervention = .active ∧
    result {law quiet with office := .representative, rates := some ⟨100,90⟩}
      .intervention = .active ∧
    result {law quiet with rates := some ⟨100,100⟩} .intervention = .inactive ∧
    result {law quiet with rates := none} .intervention = .undecided :=
  ⟨rfl,rfl,rfl,rfl⟩

theorem coverage_matters :
    result {law quiet with covered := fun _ => .unknown} .intervention = .undecided ∧
    result {law quiet with covered := fun _ => .no} .intervention = .inactive ∧
    result {law quiet with office := .president} .intervention = .inactive ∧
    result {law quiet with office := .inferiorJudge} .intervention = .inactive ∧
    result {service .senator with covered := fun _ => .unknown} .memberPay = .undecided :=
  ⟨rfl,rfl,rfl,rfl,rfl⟩

theorem contest_matters :
    result (law (onlyPoll .senators 3)) .intervention = .active ∧
    result (law (onlyPoll .other 3)) .intervention = .active ∧
    result (law (onlyPoll .representatives 3)) .intervention = .inactive :=
  ⟨rfl,rfl,rfl⟩

theorem strict_endpoints :
    result (law (onlyPoll .representatives 2)) .intervention = .active ∧
    result (law (onlyPoll .representatives 5)) .intervention = .active ∧
    result (law (onlyPoll .representatives 6)) .intervention = .active ∧
    result {law quiet with enactment := some 5} .intervention = .undecided ∧
    result {law quiet with enactment := some 6} .intervention = .undecided ∧
    result {law quiet with enactment := none} .intervention = .undecided :=
  ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩

def missingOne : Journal :=
  fun k i => if k = .representatives ∧ i = 4 then .unknown else .no

def observedOne : Journal :=
  fun k i => if k = .representatives ∧ i = 4 then .yes else .unknown

theorem unobserved_is_open :
    result (law missingOne) .intervention = .undecided ∧
    result (law (fun _ _ => .unknown)) .intervention = .undecided ∧
    result (law quiet) .intervention = .active :=
  ⟨rfl,rfl,rfl⟩

theorem one_interior_witness :
    result (law observedOne) .intervention = .inactive ∧
    intervention observedOne (some 2) 8 = .yes :=
  ⟨intervened (law observedOne) (s := 2) (i := 4) rfl (by decide) (by decide) rfl,
   later_witness (j := observedOne) (s := 2) (t := 5) (u := 8) rfl (by decide)⟩

theorem effectiveness_observed_separately :
    result {law observedOne with effective := .yes} .intervention = .inactive ∧
    result {law observedOne with effective := .no} .intervention = .inactive ∧
    body {law observedOne with effective := .yes} .intervention = .no ∧
    body {law observedOne with effective := .no} .intervention = .yes ∧
    body (law quiet) .intervention = .unknown :=
  ⟨rfl,rfl,rfl,rfl,rfl⟩

/-- With an intervening election the same constitutive implication
    permits either assignment to effectiveness, even constructively. -/
theorem no_converse (effect : Prop) :
    ∃ f : Conditions.Probe → Prop,
      f (.fact "interveningElectionOfRepresentatives") ∧
      (Conditions.truth f (proposal .intervention).rule.antecedent →
        Conditions.truth f (proposal .intervention).rule.content) ∧
      (f (.fact "effective") ↔ effect) := by
  let f : Conditions.Probe → Prop := fun p =>
    p = .fact "interveningElectionOfRepresentatives" ∨ (p = .fact "effective" ∧ effect)
  have seen : f (.fact "interveningElectionOfRepresentatives") := .inl rfl
  have different : Conditions.Probe.fact "effective" ≠
      .fact "interveningElectionOfRepresentatives" := by decide
  exact ⟨f,seen,fun absent => False.elim (absent seen),
    fun h => h.elim (fun bad => False.elim (different bad)) And.right,
    fun h => .inr ⟨rfl,h⟩⟩

theorem right_without_receipt :
    ∃ m : DCEC.Mind Unit Nat, ∃ p : Claim Unit,
      m.position .right 7 p () 5 ∧ ¬p () 5 :=
  ⟨⟨fun _ _ _ _ _ => True,fun _ _ _ _ => True,fun _ _ _ _ _ => True⟩,
   fun _ _ => False,True.intro,fun h => h⟩

end IPFSLogic.Tests.CompensationCases

#print axioms IPFSLogic.Tests.CompensationCases.retained_only
#print axioms IPFSLogic.Tests.CompensationCases.independent_ordinals
#print axioms IPFSLogic.Tests.CompensationCases.chamber_rights
#print axioms IPFSLogic.Tests.CompensationCases.law_and_treasury_separate
#print axioms IPFSLogic.Tests.CompensationCases.actor_and_service
#print axioms IPFSLogic.Tests.CompensationCases.no_takings_route
#print axioms IPFSLogic.Tests.CompensationCases.unrelated_probes
#print axioms IPFSLogic.Tests.CompensationCases.wrong_body
#print axioms IPFSLogic.Tests.CompensationCases.takings_no_payment_report
#print axioms IPFSLogic.Tests.CompensationCases.payment_clock
#print axioms IPFSLogic.Tests.CompensationCases.asymmetric_changes
#print axioms IPFSLogic.Tests.CompensationCases.different_office_clocks
#print axioms IPFSLogic.Tests.CompensationCases.missing_and_bad_dates
#print axioms IPFSLogic.Tests.CompensationCases.other_emolument
#print axioms IPFSLogic.Tests.CompensationCases.both_directions
#print axioms IPFSLogic.Tests.CompensationCases.coverage_matters
#print axioms IPFSLogic.Tests.CompensationCases.contest_matters
#print axioms IPFSLogic.Tests.CompensationCases.strict_endpoints
#print axioms IPFSLogic.Tests.CompensationCases.unobserved_is_open
#print axioms IPFSLogic.Tests.CompensationCases.one_interior_witness
#print axioms IPFSLogic.Tests.CompensationCases.effectiveness_observed_separately
#print axioms IPFSLogic.Tests.CompensationCases.no_converse
#print axioms IPFSLogic.Tests.CompensationCases.right_without_receipt
end VerifyCompensationCases

section VerifyCompleteCreditCases

/- Two fictional source intervals on one evaluator's board. The first
   requires both F and G. The second has only H. Stored receipts are built
   independently of the offered trials. No legal authority is asserted. -/
set_option autoImplicit false
set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
namespace IPFSLogic.Tests.CompleteCreditCases
open IPFSLogic.Constitution
open IPFSLogic.Constitution.CompleteCredit
open IPFSLogic.Constitution.CopyPortfolio (Trial Tape serialize footprint)
open IPFSLogic.Constitution.ClausePortfolio (Context Source)
open IPFSLogic.Constitution.CachePortfolio (Request)

def ruleF := Form.duty "A" .unconditional (Form.fact "F")
def ruleG := Form.duty "B" .unconditional (Form.fact "G")
def ruleH := Form.duty "C" .unconditional (Form.fact "H")
def doubleSlice : Clauses.Slice := ⟨2,[.scope],ruleF,[ruleG]⟩
def singleSlice : Clauses.Slice := ⟨1,[.scope],ruleH,[]⟩
def paragraph : Clauses.Paragraph := ⟨⟨.article 1,some 1,1⟩,"demo",doubleSlice,[]⟩
def other : Clauses.Paragraph := ⟨⟨.article 1,some 1,2⟩,"other",singleSlice,[]⟩
def part : Clauses.Interval := ⟨0,doubleSlice,[70,71]⟩
def piece : Clauses.Interval := ⟨0,singleSlice,[72]⟩
def entry : Register.Joined := ⟨paragraph,⟨paragraph.ref,"demo",[70,71]⟩,[part]⟩
def nextEntry : Register.Joined := ⟨other,⟨other.ref,"other",[72]⟩,[piece]⟩
def key : CollisionBound.Row := ("FG","A\t1\tduty\tp:F\nB\t1\tduty\tp:G")
def smallKey : CollisionBound.Row := ("H","C\t1\tduty\tp:H")

def first := Clauses.project paragraph part ruleF 1
def second := Clauses.project paragraph part ruleG 2
def third := Clauses.project other piece ruleH 1
def sourceF : Source := ⟨"trial",paragraph,part,first,Clauses.first_retained paragraph part⟩
def sourceG : Source := ⟨"trial",paragraph,part,second,.tail _ (.head _)⟩
def sourceH : Source := ⟨"trial",other,piece,third,Clauses.first_retained other piece⟩
def now : Context := ⟨8,.content,3,2,1,4⟩
def prior : Context := {now with review := 3}
def reports (s : Source) (ctx : Context) (atom : String) (sign : Bool) : CaseReview.Table :=
  [PremiseReport.ask (ClausePortfolio.focus s ctx) (.fact atom) sign]
def ask (s : Source) (ctx : Context) (atom : String) (sign : Bool) : Request :=
  ClausePortfolio.request s ctx (reports s ctx atom sign) sign

def encode : List SourceCopy.Action :=
  [.literal 0 "A\t1\tduty\tp:".toUTF8.data.toList,.copy 0 1 11,
   .literal 12 "\nB\t1\tduty\tp:".toUTF8.data.toList,.copy 1 1 24]
def decode : List SourceCopy.Action := [.copy 11 1 0,.copy 24 1 1]
def shortEncode : List SourceCopy.Action :=
  [.literal 0 "C\t1\tduty\tp:".toUTF8.data.toList,.copy 0 1 11]
def shortDecode : List SourceCopy.Action := [.copy 11 1 0]
def left : Tape := ⟨encode,decode,true,true⟩
def right : Tape := ⟨decode,encode,true,true⟩
def smallLeft : Tape := ⟨shortEncode,shortDecode,true,true⟩
def smallRight : Tape := ⟨shortDecode,shortEncode,true,true⟩

def archive (r : CollisionBound.Row) (l u : Tape) (asked old : Request)
    (d : CollisionBound.Direction) : EvidenceCredit.Receipt :=
  ⟨r,asked,.prove asked.want .leaf,some .leaf,
    some (none,⟨.derive .leaf,[],asked.reference,[]⟩),
    some (some ⟨asked,.leaf⟩,⟨.load,[],asked.reference,[]⟩),
    some (some ⟨old,.leaf⟩,⟨.derive .leaf,[],asked.reference,[]⟩),
    match d with
    | .forward => .byWords (serialize l)
    | .reverse => .byWire (serialize u)⟩

def evidence (r : CollisionBound.Row) (l u : Tape) (s : Source) (atom : String)
    (sign : Bool) : Record :=
  ⟨ask s now atom sign,fun d =>
    some (archive r l u (ask s now atom sign) (ask s prior atom sign) d)⟩
def recordF := evidence key left right sourceF "F" true
def recordG := evidence key left right sourceG "G" false
def recordH := evidence smallKey smallLeft smallRight sourceH "H" true
def two : Case := ⟨entry,part,key,[recordF,recordG]⟩
def one : Case := ⟨nextEntry,piece,smallKey,[recordH]⟩
def board (generation : Nat) : List CharterIndex.Item :=
  if generation = 4 then
    [CharterIndex.one "trial" first,CharterIndex.one "trial" second,CharterIndex.one "trial" third]
  else []
def fixed : Docket := ⟨"trial",board,two,[one]⟩

def programs : IntervalCredit.Programs :=
  ⟨fun words => some (if words.size = 1 then smallLeft else left),
   fun wire => some (if wire.size = 12 then smallRight else right)⟩
def submit (s : Source) (atom : String) (sign : Bool) : Trial :=
  ⟨s,now,reports s now atom sign,sign,some .leaf,
   CachePortfolio.route ⟨ask s now atom sign,.leaf⟩ ⟨ask s prior atom sign,.leaf⟩⟩
def trialF := submit sourceF "F" true
def trialG := submit sourceG "G" false
def trialH := submit sourceH "H" true
def longAnswer : Answer := ⟨key,[trialF,trialG]⟩
def shortAnswer : Answer := ⟨smallKey,[trialH]⟩
def complete := [longAnswer,shortAnswer]
def longOnly : List Answer := [longAnswer,⟨smallKey,[]⟩]
def shortOnly : List Answer := [⟨key,[]⟩,shortAnswer]
def firstOnly : List Answer := [⟨key,[trialF]⟩,shortAnswer]

def priceF := IntervalCredit.value (scope fixed two) programs (review fixed two recordF) trialF
def priceG := IntervalCredit.value (scope fixed two) programs (review fixed two recordG) trialG
def priceH := IntervalCredit.value (scope fixed one) programs (review fixed one recordH) trialH

theorem two_bills :
    bill fixed programs two [trialF,trialG] = some [priceF,priceG] ∧
    bill fixed programs one [trialH] = some [priceH] := ⟨rfl,rfl⟩

theorem all_three_rules :
    Full fixed programs (casesOf fixed) complete ∧
    coverage fixed programs complete = ⟨2,2⟩ :=
  ⟨.cons two_bills.1 (.cons two_bills.2 .nil),rfl⟩

theorem measured :
    footprint left = 70 ∧ footprint right = 70 ∧
    footprint smallLeft = 35 ∧ footprint smallRight = 35 ∧
    fee trialF .cold = units (CachePortfolio.tariff .leaf (ClausePortfolio.pair sourceF) .derive) ∧
    fee trialG .current = units (CachePortfolio.tariff .leaf (ClausePortfolio.pair sourceG) .load) ∧
    fee trialH .stale = units (CachePortfolio.tariff .leaf (ClausePortfolio.pair sourceH) .derive) :=
  ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩

def longCost := cost programs key [trialF,trialG]
def shortCost := cost programs smallKey [trialH]

theorem same_coverage :
    grade fixed programs shortOnly = ⟨1,shortCost⟩ ∧
    grade fixed programs longOnly = ⟨1,longCost⟩ ∧
    grade fixed programs complete = ⟨2,shortCost + longCost⟩ := ⟨rfl,rfl,rfl⟩

theorem more_first :
    Prefers fixed programs complete programs shortOnly ∧
    ¬ Prefers fixed programs shortOnly programs complete := by
  unfold Prefers
  rw [same_coverage.2.2,same_coverage.1]
  exact strict_coverage (by decide)

theorem shorter_second :
    Prefers fixed programs shortOnly programs longOnly ∧
    ¬ Prefers fixed programs longOnly programs shortOnly := by
  unfold Prefers
  rw [same_coverage.1,same_coverage.2.1]
  exact strict_cost rfl (Nat.succ_pos _) (by decide)

theorem no_row_filter :
    coverage fixed programs longOnly = ⟨1,2⟩ ∧
    coverage fixed programs [longAnswer] = ⟨0,2⟩ ∧
    grade fixed programs [] = zero ∧
    grade fixed programs [longAnswer,shortAnswer,longAnswer] = zero ∧
    grade fixed programs [shortAnswer,longAnswer] = zero ∧
    grade fixed programs [longAnswer,longAnswer] = zero := ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩

theorem no_trial_filter :
    bill fixed programs two [trialF] = none ∧
    bill fixed programs two [trialG,trialF] = none ∧
    bill fixed programs two [trialF,trialG,trialF] = none ∧
    grade fixed programs firstOnly = grade fixed programs shortOnly ∧
    ¬ Prefers fixed programs firstOnly programs complete := by
  refine ⟨rfl,rfl,rfl,rfl,?_⟩
  exact missing_trial (d := fixed) (p := programs) (c := two) (front := []) (before := [])
    (cs := [one]) (xs := [shortAnswer]) (ts := [trialF]) (us := [trialF,trialG])
    rfl rfl (fun eq => (by decide : (1 : Nat) ≠ 2) (congrArg List.length eq))

theorem common_context :
    grade {fixed with edition := "other"} programs complete = zero ∧
    grade {fixed with current := fun _ => []} programs complete = zero ∧
    coverage {fixed with current := fun _ =>
      [CharterIndex.one "trial" first,CharterIndex.one "trial" third]}
      programs complete = ⟨1,2⟩ ∧
    grade {fixed with rest := [two]} programs [longAnswer,longAnswer] = zero :=
  ⟨rfl,rfl,rfl,rfl⟩

theorem no_substitute :
    coverage {fixed with first := {two with records := [recordG,recordF]}}
      programs complete = ⟨1,2⟩ ∧
    coverage {fixed with first := {two with records := [recordF]}}
      programs complete = ⟨1,2⟩ ∧
    grade fixed {programs with byWire := fun _ => none} complete = zero ∧
    grade fixed {programs with byWords := fun _ => none} complete = zero ∧
    bill fixed programs two [trialF,{trialG with proof := none}] = none :=
  ⟨rfl,rfl,rfl,rfl,rfl⟩

end IPFSLogic.Tests.CompleteCreditCases

#print axioms IPFSLogic.Tests.CompleteCreditCases.two_bills
#print axioms IPFSLogic.Tests.CompleteCreditCases.all_three_rules
#print axioms IPFSLogic.Tests.CompleteCreditCases.measured
#print axioms IPFSLogic.Tests.CompleteCreditCases.same_coverage
#print axioms IPFSLogic.Tests.CompleteCreditCases.more_first
#print axioms IPFSLogic.Tests.CompleteCreditCases.shorter_second
#print axioms IPFSLogic.Tests.CompleteCreditCases.no_row_filter
#print axioms IPFSLogic.Tests.CompleteCreditCases.no_trial_filter
#print axioms IPFSLogic.Tests.CompleteCreditCases.common_context
#print axioms IPFSLogic.Tests.CompleteCreditCases.no_substitute
end VerifyCompleteCreditCases

section VerifyPassageOccurrenceCases

/- All IDs, intervals and labels here are fictional fixtures. -/
set_option autoImplicit false
set_option maxRecDepth 16384
set_option maxHeartbeats 4000000
namespace IPFSLogic.Tests.PassageOccurrence
open USCode.PassageOccurrence
open USCode.PassageOccurrenceViews
open USCode.PassageOccurrencePartition (pairs batch Pair)
open USCode.PassageOccurrenceTrace (languages projectAll)

def block : Component := ⟨[1,9],[4,8]⟩
def emptySite : Component := ⟨[],[5]⟩
def given : Tables := ⟨[⟨1,[4,8]⟩,⟨9,[4,8]⟩],[⟨4,[1,9]⟩,⟨8,[1,9]⟩]⟩

theorem accepts_block : check block given = true := by decide

theorem retains_site :
    check emptySite ⟨[],[⟨5,[]⟩]⟩ = true ∧ check emptySite ⟨[],[]⟩ = false := by decide

theorem rejects_degree :
    degree [1] [4,8] = .multiple ∧ degree [1,9] [4] = .multiple ∧
    degree [1] [4] = .unique ∧ degree [] [4] = .missing := by decide

theorem rejects_bad_order :
    check ⟨[9,1],[4,8]⟩ (expand ⟨[9,1],[4,8]⟩) = false ∧
    check ⟨[9,9],[4]⟩ (expand ⟨[9,9],[4]⟩) = false ∧
    check ⟨[],[]⟩ (expand ⟨[],[]⟩) = false := by decide

theorem retains_all_edges :
    batch [block,emptySite] = [⟨1,4⟩,⟨9,4⟩,⟨1,8⟩,⟨9,8⟩] := by decide

theorem refuses_omission :
    check block {given with byRecord := [⟨1,[4,8]⟩,⟨9,[4]⟩]} = false ∧
    check block {given with bySite := [⟨4,[1,9]⟩]} = false := by decide

def v : View := ⟨1,5,.terms (.basic .modal) [.basic .definition]⟩
def gap : View := ⟨6,8,.unresolved⟩
def large : View := ⟨9,8310,.outside⟩
def views := [v,gap,large]
def rows : List Entry :=
  [⟨v,⟨2,6,.contiguous⟩⟩,⟨gap,⟨7,11,.nonspace⟩⟩,⟨large,⟨12,8312,.unicode⟩⟩]
def owner : Header := ⟨1,8,.multiple⟩
def links := number owner 0 rows

theorem accepts_views :
    accept block 1 8 views rows links = true ∧
    reverseLinks links = number ⟨8,1,.multiple⟩ 0 rows := by decide

theorem rejects_alias :
    accept block 9 8 views rows links = false ∧
    accept block 1 4 views rows links = false ∧
    accept block 1 8 views rows (number ⟨1,8,.unique⟩ 0 rows) = false := by decide

theorem rejects_foreign :
    accept block 2 8 views rows (number ⟨2,8,.multiple⟩ 0 rows) = false ∧
    accept block 1 3 views rows (number ⟨1,3,.multiple⟩ 0 rows) = false := by decide

theorem rejects_gaps :
    accept block 1 8 [v,large] rows links = false ∧
    accept block 1 8 [v,gap] rows links = false ∧
    accept block 1 8 [] [] [] = false := by decide

theorem rejects_alternatives :
    accept block 1 8 [⟨1,5,.terms (.basic .modal) []⟩,gap,large] rows links = false ∧
    accept block 1 8 [⟨1,5,.terms (.basic .definition) [.basic .modal]⟩,gap,large]
      rows links = false := by decide

theorem rejects_ordinal :
    accept block 1 8 views rows (number owner 1 rows) = false ∧
    accept block 1 8 views rows (links ++ links) = false ∧
    accept block 1 8 views rows links.reverse = false := by decide

theorem rejects_extents :
    orderedViews 0 0 [⟨v,⟨2,7,.contiguous⟩⟩] = false ∧
    orderedViews 0 0 [⟨v,⟨2,2,.nonspace⟩⟩] = false ∧
    orderedViews 0 0 [⟨v,⟨2,6,.contiguous⟩⟩,⟨gap,⟨5,8,.unicode⟩⟩] = false ∧
    orderedViews 0 0 [⟨gap,⟨2,6,.nonspace⟩⟩,⟨v,⟨7,9,.unicode⟩⟩] = false := by decide

theorem distinct_status :
    languages .unresolved = [] ∧ languages .outside = [] ∧
    languages v.grammar = [.basic .modal,.basic .definition] := by decide

def source : USCode.StatuteIndex.Source := ⟨"v","i",USCode.Surface.w "\tX!\r\nQ?\u00a0"⟩
def projected := projectAll (USCode.PassageCoverage.rows source (fun _ => ""))

theorem gaps_after_layout :
    projected = [⟨1,3,.unresolved⟩,⟨5,7,.unresolved⟩] := by decide

end IPFSLogic.Tests.PassageOccurrence

#print axioms IPFSLogic.Tests.PassageOccurrence.accepts_block
#print axioms IPFSLogic.Tests.PassageOccurrence.retains_site
#print axioms IPFSLogic.Tests.PassageOccurrence.rejects_degree
#print axioms IPFSLogic.Tests.PassageOccurrence.rejects_bad_order
#print axioms IPFSLogic.Tests.PassageOccurrence.retains_all_edges
#print axioms IPFSLogic.Tests.PassageOccurrence.refuses_omission
#print axioms IPFSLogic.Tests.PassageOccurrence.accepts_views
#print axioms IPFSLogic.Tests.PassageOccurrence.rejects_alias
#print axioms IPFSLogic.Tests.PassageOccurrence.rejects_foreign
#print axioms IPFSLogic.Tests.PassageOccurrence.rejects_gaps
#print axioms IPFSLogic.Tests.PassageOccurrence.rejects_alternatives
#print axioms IPFSLogic.Tests.PassageOccurrence.rejects_ordinal
#print axioms IPFSLogic.Tests.PassageOccurrence.rejects_extents
#print axioms IPFSLogic.Tests.PassageOccurrence.distinct_status
#print axioms IPFSLogic.Tests.PassageOccurrence.gaps_after_layout
end VerifyPassageOccurrenceCases
