sig Teacher {}

sig Student {}

sig Course {
  teacher: one Teacher,
  assistant: lone Student,
  enrolled: set Student,
  prereqs: set Course
}

// Rule 1: No course requires itself, directly or through other courses
fact noCircularPrereqs {
  no c: Course | c in c.^prereqs
}

// Rule 2: The assistant of a course is not enrolled in that course
fact assistantIsNotEnrolled {
  all c: Course | no c.assistant & c.enrolled
}

// Rule 3: A teacher gives at most two courses
fact atMostTwoCoursesPerTeacher {
  all t: Teacher | #teacher.t <= 2
}

run courseRequiresItself { some c: Course | c in c.prereqs } expect 0

run twoCoursesRequireEachOther { some disj a, b: Course | b in a.prereqs and a in b.prereqs } expect 0

run chainOfThreeCourses { some disj a, b, c: Course | b in a.prereqs and c in b.prereqs } expect 1

run assistantTakesTheCourse { some c: Course | some c.assistant & c.enrolled } expect 0

run assistantTakesAnotherCourse { some disj c, d: Course | some c.assistant & d.enrolled } expect 1

run courseWithoutAssistant { some c: Course | no c.assistant } expect 1

run teacherWithThreeCourses { some t: Teacher | #teacher.t = 3 } expect 0

run teacherWithTwoCourses { some t: Teacher | #teacher.t = 2 } expect 1
