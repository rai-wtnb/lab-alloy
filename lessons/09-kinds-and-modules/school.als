module school

// Everyone at the school is a teacher or a student
abstract sig Person {}

sig Teacher, Student extends Person {}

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
