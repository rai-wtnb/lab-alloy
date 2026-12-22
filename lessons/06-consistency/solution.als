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

// Students who passed a course are no longer enrolled in it
fact passedMeansNotEnrolled {
  all c: Course | no c.enrolled & passed.c
}

run anything {} expect 1

run someoneIsEnrolled { some enrolled } expect 1

run enrolledAfterTwoCourses {
  some c: Course | some c.enrolled and #c.^prereqs = 2
} expect 1

run studentSkipsACourse {
  some s: Student, c: Course | c not in s.passed and s not in c.enrolled
} expect 1

// Claim: a student in a course has passed everything that comes before it
check passedEverythingBefore {
  all c: Course, s: c.enrolled | c.^prereqs in s.passed
} expect 0

// Claim: no student is enrolled in two courses where one comes before the other
check notEnrolledInEarlierCourse {
  all s: Student | no enrolled.s & (enrolled.s).^prereqs
} expect 0
