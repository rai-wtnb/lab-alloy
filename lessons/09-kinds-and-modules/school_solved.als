module school_solved

// Everyone at the school is a teacher or a student. A person can be both
sig Person {}

sig Teacher in Person {}

sig Student in Person {}

fact everyoneIsTeacherOrStudent {
  Person = Teacher + Student
}

// Some students help in courses, and some already have a degree
sig Assistant in Student {}

sig Graduate in Student {}

// A course is either introductory or advanced
abstract sig Level {}

one sig Intro, Advanced extends Level {}

sig Course {
  teacher: one Teacher,
  level: one Level,
  enrolled: set Student
}
