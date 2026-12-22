open school_solved

run personWhoIsNeither { some p: Person | p not in Teacher + Student } expect 0

run teacherWhoIsAlsoStudent { some p: Person | p in Teacher and p in Student } expect 1

run assistantWhoIsGraduate { some Assistant & Graduate } expect 1

run assistantWhoIsNotStudent { some a: Assistant | a not in Student } expect 0

run threeLevels { #Level = 3 } expect 0

run oneLevel { #Level = 1 } expect 0

run noAdvancedCourse { no level.Advanced } expect 1

run teacherTakesCourse { some c: Course, t: Teacher | t in c.enrolled } expect 1

check everyoneIsTeacherOrStudent { Person = Teacher + Student } expect 0

run studentWhoIsNotTeacher { some Student - Teacher } expect 1
