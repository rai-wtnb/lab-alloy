sig Course {
  prereqs: set Course,
  enrolled: set Student
}

sig Student {
  passed: set Course
}

fact noCircularPrereqs {
  no c: Course | c in c.^prereqs
}

// A student enrolls in a course only after passing its prerequisites
fact passPrereqsBeforeEnrolling {
  all c: Course, s: c.enrolled | c.prereqs in s.passed
}

// A student passes a course only after passing its prerequisites
fact passInOrder {
  all s: Student | s.passed.prereqs in s.passed
}

// A student does not enroll in a course they have already passed
fact noRepeating {
  all s: Student | no s.passed & enrolled.s
}

// Claim: a student in a course has passed everything that comes before it
assert passedEverythingBefore {
  all c: Course, s: c.enrolled | c.^prereqs in s.passed
}
check passedEverythingBefore expect 0

// Claim: no student is enrolled in two courses where one comes before the other
assert notEnrolledInEarlierCourse {
  all s: Student | no enrolled.s & (enrolled.s).^prereqs
}
check notEnrolledInEarlierCourse expect 0

// The claims above are about situations that can really happen
run enrolledAfterTwoCourses {
  some c: Course | some c.enrolled and #c.^prereqs = 2
} expect 1
