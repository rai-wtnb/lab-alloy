sig Student {}

sig Course {
  enrolled: set Student
}

// Claim: no course has more than three students
assert smallCourses {
  all c: Course | #c.enrolled <= 3
}
check smallCourses expect 0
