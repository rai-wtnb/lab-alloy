// A school: teachers give courses, students enroll in them.
// prereqs are the courses a student must complete before taking this one.

sig Teacher {}

sig Student {}

sig Course {
  teacher: one Teacher,
  assistant: lone Student,
  enrolled: set Student,
  prereqs: set Course
}

run courseWithoutStudents { some c: Course | no c.enrolled } expect 1

run courseWithTwoTeachers { some c: Course | #c.teacher = 2 } expect 0

run teacherWithoutCourse { some t: Teacher | no teacher.t } expect 1

run courseWithTwoAssistants { some c: Course | #c.assistant = 2 } expect 0

run assistantTakesTheCourse { some c: Course | some c.assistant & c.enrolled } expect 1

run courseRequiresItself { some c: Course | c in c.prereqs } expect 1
