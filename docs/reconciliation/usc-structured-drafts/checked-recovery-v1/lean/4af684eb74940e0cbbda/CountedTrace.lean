namespace LegalCountedTrace
inductive Object where
  | v0
  | v1
  | v2
  | v3
  | v4
  | v5
  | v6
  | v7
  | v8
  | v9
  | v10
  | v11
  | v12
  | v13
  | v14
  | v15
  | v16
  | v17
  | v18
  | v19
  | v20
  | v21
  | v22
  | v23
  | v24
  | v25
  | v26
  | v27
  | v28
  | v29
  | v30
  | v31
  | v32
  | v33
  | v34
  | v35
  | v36
  | v37
  | v38
  | v39
  | v40
  | v41
  | v42
  | v43
  | v44
  | v45
  | v46
  | v47
  | v48
  | v49
  | v50
  | v51
  | v52
  | v53
  | v54
  | v55
  | v56
  | v57
  | v58
  | v59
  | v60
  | v61
  | v62
  | v63
  deriving BEq

def objectNames : List String := ["obj-0", "obj-1", "obj-2", "obj-3", "unused-object_ids-4", "unused-object_ids-5", "unused-object_ids-6", "unused-object_ids-7", "unused-object_ids-8", "unused-object_ids-9", "unused-object_ids-10", "unused-object_ids-11", "unused-object_ids-12", "unused-object_ids-13", "unused-object_ids-14", "unused-object_ids-15", "unused-object_ids-16", "unused-object_ids-17", "unused-object_ids-18", "unused-object_ids-19", "unused-object_ids-20", "unused-object_ids-21", "unused-object_ids-22", "unused-object_ids-23", "unused-object_ids-24", "unused-object_ids-25", "unused-object_ids-26", "unused-object_ids-27", "unused-object_ids-28", "unused-object_ids-29", "unused-object_ids-30", "unused-object_ids-31", "unused-object_ids-32", "unused-object_ids-33", "unused-object_ids-34", "unused-object_ids-35", "unused-object_ids-36", "unused-object_ids-37", "unused-object_ids-38", "unused-object_ids-39", "unused-object_ids-40", "unused-object_ids-41", "unused-object_ids-42", "unused-object_ids-43", "unused-object_ids-44", "unused-object_ids-45", "unused-object_ids-46", "unused-object_ids-47", "unused-object_ids-48", "unused-object_ids-49", "unused-object_ids-50", "unused-object_ids-51", "unused-object_ids-52", "unused-object_ids-53", "unused-object_ids-54", "unused-object_ids-55", "unused-object_ids-56", "unused-object_ids-57", "unused-object_ids-58", "unused-object_ids-59", "unused-object_ids-60", "unused-object_ids-61", "unused-object_ids-62", "unused-object_ids-63"]
inductive EventFrame where
  | v0
  | v1
  | v2
  | v3
  | v4
  | v5
  | v6
  | v7
  | v8
  | v9
  | v10
  | v11
  | v12
  | v13
  | v14
  | v15
  | v16
  | v17
  | v18
  | v19
  | v20
  | v21
  | v22
  | v23
  | v24
  | v25
  | v26
  | v27
  | v28
  | v29
  | v30
  | v31
  | v32
  | v33
  | v34
  | v35
  | v36
  | v37
  | v38
  | v39
  | v40
  | v41
  | v42
  | v43
  | v44
  | v45
  | v46
  | v47
  | v48
  | v49
  | v50
  | v51
  | v52
  | v53
  | v54
  | v55
  | v56
  | v57
  | v58
  | v59
  | v60
  | v61
  | v62
  | v63
  | v64
  | v65
  | v66
  | v67
  | v68
  | v69
  | v70
  | v71
  | v72
  | v73
  | v74
  | v75
  | v76
  | v77
  | v78
  | v79
  | v80
  | v81
  | v82
  | v83
  | v84
  | v85
  | v86
  | v87
  | v88
  | v89
  | v90
  | v91
  | v92
  | v93
  | v94
  | v95
  | v96
  | v97
  | v98
  | v99
  | v100
  | v101
  | v102
  | v103
  | v104
  | v105
  | v106
  | v107
  | v108
  | v109
  | v110
  | v111
  | v112
  | v113
  | v114
  | v115
  | v116
  | v117
  | v118
  | v119
  | v120
  | v121
  | v122
  | v123
  | v124
  | v125
  | v126
  | v127
  deriving BEq

def eventFrameNames : List String := ["E", "unused-event_frame_ids-1", "unused-event_frame_ids-2", "unused-event_frame_ids-3", "unused-event_frame_ids-4", "unused-event_frame_ids-5", "unused-event_frame_ids-6", "unused-event_frame_ids-7", "unused-event_frame_ids-8", "unused-event_frame_ids-9", "unused-event_frame_ids-10", "unused-event_frame_ids-11", "unused-event_frame_ids-12", "unused-event_frame_ids-13", "unused-event_frame_ids-14", "unused-event_frame_ids-15", "unused-event_frame_ids-16", "unused-event_frame_ids-17", "unused-event_frame_ids-18", "unused-event_frame_ids-19", "unused-event_frame_ids-20", "unused-event_frame_ids-21", "unused-event_frame_ids-22", "unused-event_frame_ids-23", "unused-event_frame_ids-24", "unused-event_frame_ids-25", "unused-event_frame_ids-26", "unused-event_frame_ids-27", "unused-event_frame_ids-28", "unused-event_frame_ids-29", "unused-event_frame_ids-30", "unused-event_frame_ids-31", "unused-event_frame_ids-32", "unused-event_frame_ids-33", "unused-event_frame_ids-34", "unused-event_frame_ids-35", "unused-event_frame_ids-36", "unused-event_frame_ids-37", "unused-event_frame_ids-38", "unused-event_frame_ids-39", "unused-event_frame_ids-40", "unused-event_frame_ids-41", "unused-event_frame_ids-42", "unused-event_frame_ids-43", "unused-event_frame_ids-44", "unused-event_frame_ids-45", "unused-event_frame_ids-46", "unused-event_frame_ids-47", "unused-event_frame_ids-48", "unused-event_frame_ids-49", "unused-event_frame_ids-50", "unused-event_frame_ids-51", "unused-event_frame_ids-52", "unused-event_frame_ids-53", "unused-event_frame_ids-54", "unused-event_frame_ids-55", "unused-event_frame_ids-56", "unused-event_frame_ids-57", "unused-event_frame_ids-58", "unused-event_frame_ids-59", "unused-event_frame_ids-60", "unused-event_frame_ids-61", "unused-event_frame_ids-62", "unused-event_frame_ids-63", "unused-event_frame_ids-64", "unused-event_frame_ids-65", "unused-event_frame_ids-66", "unused-event_frame_ids-67", "unused-event_frame_ids-68", "unused-event_frame_ids-69", "unused-event_frame_ids-70", "unused-event_frame_ids-71", "unused-event_frame_ids-72", "unused-event_frame_ids-73", "unused-event_frame_ids-74", "unused-event_frame_ids-75", "unused-event_frame_ids-76", "unused-event_frame_ids-77", "unused-event_frame_ids-78", "unused-event_frame_ids-79", "unused-event_frame_ids-80", "unused-event_frame_ids-81", "unused-event_frame_ids-82", "unused-event_frame_ids-83", "unused-event_frame_ids-84", "unused-event_frame_ids-85", "unused-event_frame_ids-86", "unused-event_frame_ids-87", "unused-event_frame_ids-88", "unused-event_frame_ids-89", "unused-event_frame_ids-90", "unused-event_frame_ids-91", "unused-event_frame_ids-92", "unused-event_frame_ids-93", "unused-event_frame_ids-94", "unused-event_frame_ids-95", "unused-event_frame_ids-96", "unused-event_frame_ids-97", "unused-event_frame_ids-98", "unused-event_frame_ids-99", "unused-event_frame_ids-100", "unused-event_frame_ids-101", "unused-event_frame_ids-102", "unused-event_frame_ids-103", "unused-event_frame_ids-104", "unused-event_frame_ids-105", "unused-event_frame_ids-106", "unused-event_frame_ids-107", "unused-event_frame_ids-108", "unused-event_frame_ids-109", "unused-event_frame_ids-110", "unused-event_frame_ids-111", "unused-event_frame_ids-112", "unused-event_frame_ids-113", "unused-event_frame_ids-114", "unused-event_frame_ids-115", "unused-event_frame_ids-116", "unused-event_frame_ids-117", "unused-event_frame_ids-118", "unused-event_frame_ids-119", "unused-event_frame_ids-120", "unused-event_frame_ids-121", "unused-event_frame_ids-122", "unused-event_frame_ids-123", "unused-event_frame_ids-124", "unused-event_frame_ids-125", "unused-event_frame_ids-126", "unused-event_frame_ids-127"]
inductive TimeFrame where
  | v0
  | v1
  | v2
  | v3
  | v4
  | v5
  | v6
  | v7
  | v8
  | v9
  | v10
  | v11
  | v12
  | v13
  | v14
  | v15
  | v16
  | v17
  | v18
  | v19
  | v20
  | v21
  | v22
  | v23
  | v24
  | v25
  | v26
  | v27
  | v28
  | v29
  | v30
  | v31
  | v32
  | v33
  | v34
  | v35
  | v36
  | v37
  | v38
  | v39
  | v40
  | v41
  | v42
  | v43
  | v44
  | v45
  | v46
  | v47
  | v48
  | v49
  | v50
  | v51
  | v52
  | v53
  | v54
  | v55
  | v56
  | v57
  | v58
  | v59
  | v60
  | v61
  | v62
  | v63
  | v64
  | v65
  | v66
  | v67
  | v68
  | v69
  | v70
  | v71
  | v72
  | v73
  | v74
  | v75
  | v76
  | v77
  | v78
  | v79
  | v80
  | v81
  | v82
  | v83
  | v84
  | v85
  | v86
  | v87
  | v88
  | v89
  | v90
  | v91
  | v92
  | v93
  | v94
  | v95
  | v96
  | v97
  | v98
  | v99
  | v100
  | v101
  | v102
  | v103
  | v104
  | v105
  | v106
  | v107
  | v108
  | v109
  | v110
  | v111
  | v112
  | v113
  | v114
  | v115
  | v116
  | v117
  | v118
  | v119
  | v120
  | v121
  | v122
  | v123
  | v124
  | v125
  | v126
  | v127
  deriving BEq

def timeFrameNames : List String := ["T0", "T1", "unused-time_frame_ids-2", "unused-time_frame_ids-3", "unused-time_frame_ids-4", "unused-time_frame_ids-5", "unused-time_frame_ids-6", "unused-time_frame_ids-7", "unused-time_frame_ids-8", "unused-time_frame_ids-9", "unused-time_frame_ids-10", "unused-time_frame_ids-11", "unused-time_frame_ids-12", "unused-time_frame_ids-13", "unused-time_frame_ids-14", "unused-time_frame_ids-15", "unused-time_frame_ids-16", "unused-time_frame_ids-17", "unused-time_frame_ids-18", "unused-time_frame_ids-19", "unused-time_frame_ids-20", "unused-time_frame_ids-21", "unused-time_frame_ids-22", "unused-time_frame_ids-23", "unused-time_frame_ids-24", "unused-time_frame_ids-25", "unused-time_frame_ids-26", "unused-time_frame_ids-27", "unused-time_frame_ids-28", "unused-time_frame_ids-29", "unused-time_frame_ids-30", "unused-time_frame_ids-31", "unused-time_frame_ids-32", "unused-time_frame_ids-33", "unused-time_frame_ids-34", "unused-time_frame_ids-35", "unused-time_frame_ids-36", "unused-time_frame_ids-37", "unused-time_frame_ids-38", "unused-time_frame_ids-39", "unused-time_frame_ids-40", "unused-time_frame_ids-41", "unused-time_frame_ids-42", "unused-time_frame_ids-43", "unused-time_frame_ids-44", "unused-time_frame_ids-45", "unused-time_frame_ids-46", "unused-time_frame_ids-47", "unused-time_frame_ids-48", "unused-time_frame_ids-49", "unused-time_frame_ids-50", "unused-time_frame_ids-51", "unused-time_frame_ids-52", "unused-time_frame_ids-53", "unused-time_frame_ids-54", "unused-time_frame_ids-55", "unused-time_frame_ids-56", "unused-time_frame_ids-57", "unused-time_frame_ids-58", "unused-time_frame_ids-59", "unused-time_frame_ids-60", "unused-time_frame_ids-61", "unused-time_frame_ids-62", "unused-time_frame_ids-63", "unused-time_frame_ids-64", "unused-time_frame_ids-65", "unused-time_frame_ids-66", "unused-time_frame_ids-67", "unused-time_frame_ids-68", "unused-time_frame_ids-69", "unused-time_frame_ids-70", "unused-time_frame_ids-71", "unused-time_frame_ids-72", "unused-time_frame_ids-73", "unused-time_frame_ids-74", "unused-time_frame_ids-75", "unused-time_frame_ids-76", "unused-time_frame_ids-77", "unused-time_frame_ids-78", "unused-time_frame_ids-79", "unused-time_frame_ids-80", "unused-time_frame_ids-81", "unused-time_frame_ids-82", "unused-time_frame_ids-83", "unused-time_frame_ids-84", "unused-time_frame_ids-85", "unused-time_frame_ids-86", "unused-time_frame_ids-87", "unused-time_frame_ids-88", "unused-time_frame_ids-89", "unused-time_frame_ids-90", "unused-time_frame_ids-91", "unused-time_frame_ids-92", "unused-time_frame_ids-93", "unused-time_frame_ids-94", "unused-time_frame_ids-95", "unused-time_frame_ids-96", "unused-time_frame_ids-97", "unused-time_frame_ids-98", "unused-time_frame_ids-99", "unused-time_frame_ids-100", "unused-time_frame_ids-101", "unused-time_frame_ids-102", "unused-time_frame_ids-103", "unused-time_frame_ids-104", "unused-time_frame_ids-105", "unused-time_frame_ids-106", "unused-time_frame_ids-107", "unused-time_frame_ids-108", "unused-time_frame_ids-109", "unused-time_frame_ids-110", "unused-time_frame_ids-111", "unused-time_frame_ids-112", "unused-time_frame_ids-113", "unused-time_frame_ids-114", "unused-time_frame_ids-115", "unused-time_frame_ids-116", "unused-time_frame_ids-117", "unused-time_frame_ids-118", "unused-time_frame_ids-119", "unused-time_frame_ids-120", "unused-time_frame_ids-121", "unused-time_frame_ids-122", "unused-time_frame_ids-123", "unused-time_frame_ids-124", "unused-time_frame_ids-125", "unused-time_frame_ids-126", "unused-time_frame_ids-127"]
def objects : List Object := [Object.v0, Object.v1, Object.v2, Object.v3, Object.v4, Object.v5, Object.v6, Object.v7, Object.v8, Object.v9, Object.v10, Object.v11, Object.v12, Object.v13, Object.v14, Object.v15, Object.v16, Object.v17, Object.v18, Object.v19, Object.v20, Object.v21, Object.v22, Object.v23, Object.v24, Object.v25, Object.v26, Object.v27, Object.v28, Object.v29, Object.v30, Object.v31, Object.v32, Object.v33, Object.v34, Object.v35, Object.v36, Object.v37, Object.v38, Object.v39, Object.v40, Object.v41, Object.v42, Object.v43, Object.v44, Object.v45, Object.v46, Object.v47, Object.v48, Object.v49, Object.v50, Object.v51, Object.v52, Object.v53, Object.v54, Object.v55, Object.v56, Object.v57, Object.v58, Object.v59, Object.v60, Object.v61, Object.v62, Object.v63]
def fixedActor : Object := Object.v0
def maximum : Nat := 3
def sourceTraceId : String := "bafkreibj7zy3wdwbzcc4clx5cg3w23lnp3fcr6sszangmywm5matlpkr7u"
def requestSha256 : String := "626ada84c9911b707b65b063a18ca50cdb1177617bb09b19329816ac27b086b3"
def traceEventIds : List String := ["event:0", "event:1"]
def frames : List (EventFrame × TimeFrame) := [(EventFrame.v0, TimeFrame.v0), (EventFrame.v0, TimeFrame.v1)]
def memberRows : List (Object × EventFrame × TimeFrame) := [(Object.v0, EventFrame.v0, TimeFrame.v0), (Object.v1, EventFrame.v0, TimeFrame.v0), (Object.v2, EventFrame.v0, TimeFrame.v0), (Object.v3, EventFrame.v0, TimeFrame.v0), (Object.v0, EventFrame.v0, TimeFrame.v1), (Object.v1, EventFrame.v0, TimeFrame.v1), (Object.v2, EventFrame.v0, TimeFrame.v1)]
def detailRows : List (Object × Object × EventFrame × TimeFrame) := [(Object.v0, Object.v0, EventFrame.v0, TimeFrame.v0), (Object.v0, Object.v1, EventFrame.v0, TimeFrame.v0), (Object.v0, Object.v2, EventFrame.v0, TimeFrame.v0), (Object.v0, Object.v3, EventFrame.v0, TimeFrame.v0), (Object.v0, Object.v0, EventFrame.v0, TimeFrame.v1), (Object.v0, Object.v1, EventFrame.v0, TimeFrame.v1), (Object.v0, Object.v2, EventFrame.v0, TimeFrame.v1)]
def origin : Nat := 0
def loopStart : Option Nat := none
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
