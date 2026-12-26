namespace LegalCountedTrace
inductive Object where
  | v0
  | v1
  | v2
  | v3
  deriving BEq

def objectNames : List String := ["obj-0", "obj-1", "obj-2", "obj-3"]
inductive EventFrame where
  | v0
  deriving BEq

def eventFrameNames : List String := ["E"]
inductive TimeFrame where
  | v0
  | v1
  | v2
  deriving BEq

def timeFrameNames : List String := ["T0", "T1", "unused"]
def objects : List Object := [Object.v0, Object.v1, Object.v2, Object.v3]
def fixedActor : Object := Object.v0
def maximum : Nat := 3
def sourceTraceId : String := "bafkreibj7zy3wdwbzcc4clx5cg3w23lnp3fcr6sszangmywm5matlpkr7u"
def requestSha256 : String := "f42e24f23a0e07783cf2d9690da1a8d9b08cdae716e7823dcae26a6faf2e39bf"
def traceEventIds : List String := ["event:0", "event:1"]
def frames : List (EventFrame × TimeFrame) := [(EventFrame.v0, TimeFrame.v0), (EventFrame.v0, TimeFrame.v1)]
def memberRows : List (Object × EventFrame × TimeFrame) := [(Object.v0, EventFrame.v0, TimeFrame.v0), (Object.v1, EventFrame.v0, TimeFrame.v0), (Object.v2, EventFrame.v0, TimeFrame.v0), (Object.v3, EventFrame.v0, TimeFrame.v0), (Object.v0, EventFrame.v0, TimeFrame.v1), (Object.v1, EventFrame.v0, TimeFrame.v1), (Object.v2, EventFrame.v0, TimeFrame.v1)]
def detailRows : List (Object × Object × EventFrame × TimeFrame) := [(Object.v0, Object.v0, EventFrame.v0, TimeFrame.v0), (Object.v0, Object.v1, EventFrame.v0, TimeFrame.v0), (Object.v0, Object.v2, EventFrame.v0, TimeFrame.v0), (Object.v0, Object.v3, EventFrame.v0, TimeFrame.v0), (Object.v0, Object.v0, EventFrame.v0, TimeFrame.v1), (Object.v0, Object.v1, EventFrame.v0, TimeFrame.v1), (Object.v0, Object.v2, EventFrame.v0, TimeFrame.v1)]
def origin : Nat := 0
def loopStart : Option Nat := none
def incomplete : Bool := false
def membersAt (frame : EventFrame × TimeFrame) : List Object :=
  objects.filter fun obj => memberRows.contains (obj, frame.1, frame.2)
instance (priority := 2000) : BEq (Object × Object × EventFrame × TimeFrame) where
  beq _ _ := false
def detailsAt (frame : EventFrame × TimeFrame) : List Object :=
  objects.filter fun obj => detailRows.contains (fixedActor, obj, frame.1, frame.2)
def memberWithinCap (frame : EventFrame × TimeFrame) : Bool :=
  Nat.ble (membersAt frame).length maximum
def detailWithinCap (frame : EventFrame × TimeFrame) : Bool :=
  Nat.ble (detailsAt frame).length maximum
def detailImpliesMember (frame : EventFrame × TimeFrame) : Bool :=
  (detailsAt frame).all fun obj => (membersAt frame).contains obj
def successor : Option Nat :=
  match Nat.blt (origin + 1) frames.length with
  | true => some (origin + 1)
  | false => loopStart
def nextDetailWithinCap : Option Bool :=
  match successor with
  | some position => (frames.drop position).head?.map detailWithinCap
  | none =>
    match incomplete with
    | true => none
    | false => some false

end LegalCountedTrace

theorem tupleEqualityErasesDetails : (LegalCountedTrace.detailsAt (LegalCountedTrace.EventFrame.v0, LegalCountedTrace.TimeFrame.v0)).length = 0 := rfl

theorem sameClosedVerdict : LegalCountedTrace.nextDetailWithinCap = some true := rfl
