open school

run personWhoIsNeither { some p: Person | p not in Teacher + Student }

run teacherWhoIsAlsoStudent { some p: Person | p in Teacher and p in Student }

run assistantWhoIsGraduate { some Assistant & Graduate }

run assistantWhoIsNotStudent { some a: Assistant | a not in Student }

run threeLevels { #Level = 3 }

run oneLevel { #Level = 1 }

run noAdvancedCourse { no level.Advanced }

// Exercise 2
run teacherTakesCourse { some c: Course, t: Teacher | t in c.enrolled } expect 1

check everyoneIsTeacherOrStudent { Person = Teacher + Student } expect 0

run studentWhoIsNotTeacher { some Student - Teacher } expect 1
