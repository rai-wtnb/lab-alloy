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

run courseWithoutStudents { some c: Course | no c.enrolled }

run courseWithTwoTeachers { some c: Course | #c.teacher = 2 }

run teacherWithoutCourse { some t: Teacher | no teacher.t }

run courseWithTwoAssistants { some c: Course | #c.assistant = 2 }

run assistantTakesTheCourse { some c: Course | some c.assistant & c.enrolled }

run courseRequiresItself { some c: Course | c in c.prereqs }
