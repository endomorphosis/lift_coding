import Lean
import CountedTrace
open LegalCountedTrace

def countedReferenceSuccessor : Option Nat :=
  match Nat.blt (LegalCountedTrace.origin + 1) frames.length with
  | true => some (LegalCountedTrace.origin + 1)
  | false => loopStart
def countedReferenceNext : Option Bool :=
  match successor with
  | some position => (frames.drop position).head?.map detailWithinCap
  | none =>
    match incomplete with
    | true => none
    | false => some false

open Lean in
run_elab do
  let matchers := [(`LegalCountedTrace.successor.match_1, `countedReferenceSuccessor.match_1),
                   (`LegalCountedTrace.nextDetailWithinCap.match_1, `countedReferenceNext.match_1)]
  let targets := [(`LegalCountedTrace.successor, `countedReferenceSuccessor),
                  (`LegalCountedTrace.nextDetailWithinCap, `countedReferenceNext)]
  let normalize := fun (expr : Expr) => expr.replace fun node =>
    match node with
    | .const name levels => (matchers.lookup name).map fun replacement => .const replacement levels
    | _ => none
  for (imported, reference) in matchers ++ targets do
    let .defnInfo left ← getConstInfo imported | throwError "missing executable counted definition"
    let .defnInfo right ← getConstInfo reference | throwError "missing canonical counted definition"
    unless left.levelParams == right.levelParams && left.type.eqv right.type
        && (normalize left.value).eqv right.value do
      throwError "counted NEXT definition differs from the canonical operation"

def countedCarrierIndicesAreCanonical {α : Type} (indexOf : α → Nat)
    (values : List (α × Nat)) : Bool :=
  values.all fun (value, index) => Nat.beq (indexOf value) index

def countedIndexedEquality {α : Type} (indexOf : α → Nat) (left right : α) : Bool :=
  @BEq.beq Nat (@instBEqOfDecidableEq Nat instDecidableEqNat) (indexOf left) (indexOf right)

abbrev countedMemberBEq : BEq (Object × EventFrame × TimeFrame) :=
  @instBEqProd _ _ (inferInstance : BEq Object)
    (@instBEqProd _ _ (inferInstance : BEq EventFrame) (inferInstance : BEq TimeFrame))
abbrev countedDetailBEq : BEq (Object × Object × EventFrame × TimeFrame) :=
  @instBEqProd _ _ (inferInstance : BEq Object) countedMemberBEq


theorem countedReadbackModel :
  objectNames = ["obj-0", "obj-1", "obj-2", "obj-3"] ∧
  eventFrameNames = ["E"] ∧
  timeFrameNames = ["T0", "T1", "T2"] ∧
  objects = [Object.v0, Object.v1, Object.v2, Object.v3] ∧
  fixedActor = Object.v0 ∧
  maximum = 3 ∧
  origin = 2 ∧
  loopStart = some 1 ∧
  incomplete = false ∧
  traceEventIds = ["event:0", "event:1", "event:2"] ∧
  frames = [(EventFrame.v0, TimeFrame.v0), (EventFrame.v0, TimeFrame.v1), (EventFrame.v0, TimeFrame.v2)] ∧
  memberRows = [(Object.v0, EventFrame.v0, TimeFrame.v0), (Object.v1, EventFrame.v0, TimeFrame.v0), (Object.v2, EventFrame.v0, TimeFrame.v0), (Object.v3, EventFrame.v0, TimeFrame.v0), (Object.v0, EventFrame.v0, TimeFrame.v1), (Object.v1, EventFrame.v0, TimeFrame.v1), (Object.v2, EventFrame.v0, TimeFrame.v1), (Object.v0, EventFrame.v0, TimeFrame.v2), (Object.v1, EventFrame.v0, TimeFrame.v2), (Object.v2, EventFrame.v0, TimeFrame.v2), (Object.v3, EventFrame.v0, TimeFrame.v2)] ∧
  detailRows = [(Object.v0, Object.v0, EventFrame.v0, TimeFrame.v0), (Object.v0, Object.v1, EventFrame.v0, TimeFrame.v0), (Object.v0, Object.v2, EventFrame.v0, TimeFrame.v0), (Object.v0, Object.v3, EventFrame.v0, TimeFrame.v0), (Object.v0, Object.v0, EventFrame.v0, TimeFrame.v1), (Object.v0, Object.v1, EventFrame.v0, TimeFrame.v1), (Object.v0, Object.v2, EventFrame.v0, TimeFrame.v1), (Object.v0, Object.v0, EventFrame.v0, TimeFrame.v2), (Object.v0, Object.v1, EventFrame.v0, TimeFrame.v2), (Object.v0, Object.v2, EventFrame.v0, TimeFrame.v2), (Object.v0, Object.v3, EventFrame.v0, TimeFrame.v2)] :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
#print axioms countedReadbackModel

theorem countedReadbackIdentity :
  countedCarrierIndicesAreCanonical Object.ctorIdx [(Object.v0, 0), (Object.v1, 1), (Object.v2, 2), (Object.v3, 3)] = true ∧
  (@BEq.beq Object (inferInstance : BEq Object)) = countedIndexedEquality Object.ctorIdx ∧
  countedCarrierIndicesAreCanonical EventFrame.ctorIdx [(EventFrame.v0, 0)] = true ∧
  (@BEq.beq EventFrame (inferInstance : BEq EventFrame)) = countedIndexedEquality EventFrame.ctorIdx ∧
  countedCarrierIndicesAreCanonical TimeFrame.ctorIdx [(TimeFrame.v0, 0), (TimeFrame.v1, 1), (TimeFrame.v2, 2)] = true ∧
  (@BEq.beq TimeFrame (inferInstance : BEq TimeFrame)) = countedIndexedEquality TimeFrame.ctorIdx :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩
#print axioms countedReadbackIdentity

theorem countedReadbackOperation :
  membersAt = (fun frame => objects.filter (fun obj => @List.contains _ countedMemberBEq memberRows (obj, frame.1, frame.2))) ∧
  detailsAt = (fun frame => objects.filter (fun obj => @List.contains _ countedDetailBEq detailRows (fixedActor, obj, frame.1, frame.2))) ∧
  memberWithinCap = (fun frame => Nat.ble (membersAt frame).length maximum) ∧
  detailWithinCap = (fun frame => Nat.ble (detailsAt frame).length maximum) ∧
  detailImpliesMember = (fun frame => (detailsAt frame).all (fun obj => (membersAt frame).contains obj)) ∧
  successor = some 1 ∧
  nextDetailWithinCap = some true :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
#print axioms countedReadbackOperation
