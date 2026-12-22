sig Teacher {}

sig Student {}

sig Course {
  teacher: one Teacher,
  assistant: lone Student,
  enrolled: set Student,
  prereqs: set Course
}

// The courses that t teaches
fun coursesOf[t: Teacher]: set Course {
  teacher.t
}

// The teachers of the courses that s is enrolled in
fun teachersOf[s: Student]: set Teacher {
  (enrolled.s).teacher
}

// The other students who share at least one course with s
fun classmates[s: Student]: set Student {
  (enrolled.s).enrolled - s
}

// Every course that comes before c, directly or through other courses
fun requiredBefore[c: Course]: set Course {
  c.^prereqs
}

check coursesOfIsRight {
  all t: Teacher, c: Course | c in coursesOf[t] iff c.teacher = t
} expect 0

check teachersOfIsRight {
  all s: Student, t: Teacher |
    t in teachersOf[s] iff (some c: Course | s in c.enrolled and c.teacher = t)
} expect 0

check classmatesIsRight {
  all s, x: Student |
    x in classmates[s] iff (x != s and some c: Course | s + x in c.enrolled)
} expect 0

check requiredBeforeHasDirectOnes {
  all c: Course | c.prereqs in requiredBefore[c]
} expect 0

check requiredBeforeHasIndirectOnes {
  all c: Course | requiredBefore[c].prereqs in requiredBefore[c]
} expect 0

check requiredBeforeHasNothingElse {
  all c: Course | no c.prereqs implies no requiredBefore[c]
} expect 0

run someoneHasClassmates { some s: Student | some classmates[s] } expect 1
