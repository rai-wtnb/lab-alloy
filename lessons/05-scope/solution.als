sig Student {}

sig Course {
  enrolled: set Student
}

// Rule: a course takes at most ten students
fact atMostTenStudents {
  all c: Course | #c.enrolled <= 10
}

// Four students are enough to break this claim, so the scope must allow four
assert smallCourses {
  all c: Course | #c.enrolled <= 3
}
check smallCourses for 4 but 5 Int expect 1

// 5 Int covers -16 to 15, which is enough to count to 10 and 11
run courseWithOneStudent { some c: Course | #c.enrolled = 1 } for 3 but 5 Int expect 1

run fullCourse { some c: Course | #c.enrolled = 10 } for 10 but 5 Int expect 1

run tooManyStudents { some c: Course | #c.enrolled = 11 } for 11 but 5 Int expect 0
