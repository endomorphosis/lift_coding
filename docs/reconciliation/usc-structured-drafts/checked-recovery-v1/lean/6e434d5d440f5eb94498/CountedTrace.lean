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

def timeFrameNames : List String := ["T0", "T1", "T2"]
def objects : List Object := [Object.v0, Object.v1, Object.v2, Object.v3]
def fixedActor : Object := Object.v0
def maximum : Nat := 3
def sourceTraceId : String := "bafkreidqlwt453uyqq4we375b75bqgmxskahd55qcmniczanivxmzpmjcu"
def requestSha256 : String := "8aa5fb04cb050aced23c4dcaa8e873e7393b23e2607c035eeb9feca96e95ebf9"
def traceEventIds : List String := ["event:0", "event:1", "event:2"]
def frames : List (EventFrame × TimeFrame) := [(EventFrame.v0, TimeFrame.v0), (EventFrame.v0, TimeFrame.v1), (EventFrame.v0, TimeFrame.v2)]
def memberRows : List (Object × EventFrame × TimeFrame) := [(Object.v0, EventFrame.v0, TimeFrame.v0), (Object.v1, EventFrame.v0, TimeFrame.v0), (Object.v2, EventFrame.v0, TimeFrame.v0), (Object.v3, EventFrame.v0, TimeFrame.v0), (Object.v0, EventFrame.v0, TimeFrame.v1), (Object.v1, EventFrame.v0, TimeFrame.v1), (Object.v2, EventFrame.v0, TimeFrame.v1), (Object.v0, EventFrame.v0, TimeFrame.v2), (Object.v1, EventFrame.v0, TimeFrame.v2), (Object.v2, EventFrame.v0, TimeFrame.v2), (Object.v3, EventFrame.v0, TimeFrame.v2)]
def detailRows : List (Object × Object × EventFrame × TimeFrame) := [(Object.v0, Object.v0, EventFrame.v0, TimeFrame.v0), (Object.v0, Object.v1, EventFrame.v0, TimeFrame.v0), (Object.v0, Object.v2, EventFrame.v0, TimeFrame.v0), (Object.v0, Object.v3, EventFrame.v0, TimeFrame.v0), (Object.v0, Object.v0, EventFrame.v0, TimeFrame.v1), (Object.v0, Object.v1, EventFrame.v0, TimeFrame.v1), (Object.v0, Object.v2, EventFrame.v0, TimeFrame.v1), (Object.v0, Object.v0, EventFrame.v0, TimeFrame.v2), (Object.v0, Object.v1, EventFrame.v0, TimeFrame.v2), (Object.v0, Object.v2, EventFrame.v0, TimeFrame.v2), (Object.v0, Object.v3, EventFrame.v0, TimeFrame.v2)]
def origin : Nat := 2
def loopStart : Option Nat := some 1
def incomplete : Bool := false
def membersAt (frame : EventFrame × TimeFrame) : List Object :=
  objects.filter fun obj => memberRows.contains (obj, frame.1, frame.2)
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
