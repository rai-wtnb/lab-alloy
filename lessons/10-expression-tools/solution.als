// Terms are ordered: first, next, lt and others come from this module
open util/ordering[Term]

sig Term {}

sig Person {}

// A student starts in one term
sig Student in Person {
  term: one Term
}

// A course is given in one term
sig Course {
  teacher: one Person,
  assistant: lone Person,
  term: one Term,
  prereqs: set Course
}

// Rule: a prerequisite is given in an earlier term than the course
fact prereqsComeEarlier {
  all c: Course, p: c.prereqs | lt[p.term, c.term]
}

// The courses given in term t
fun coursesIn[t: Term]: set Course {
  (Course <: term).t
}

// Whom to ask about c: the assistant if there is one, otherwise the teacher
fun contact[c: Course]: set Person {
  some c.assistant => c.assistant else c.teacher
}

// The teacher relation after p takes over c
fun afterTakeover[c: Course, p: Person]: Course -> Person {
  teacher ++ c->p
}

// c is the last course of a chain of three
pred endsChainOfThree[c: Course] {
  let earlier = c.^prereqs | #earlier = 2 and some earlier.prereqs
}

check coursesInIsRight {
  all t: Term, c: Course | c in coursesIn[t] iff c.term = t
} expect 0

check contactIsAssistantIfAny {
  all c: Course | some c.assistant implies contact[c] = c.assistant
} expect 0

check contactIsTeacherOtherwise {
  all c: Course | no c.assistant implies contact[c] = c.teacher
} expect 0

check takeoverChangesTheCourse {
  all c: Course, p: Person | c.(afterTakeover[c, p]) = p
} expect 0

check takeoverKeepsTheOthers {
  all c: Course, p: Person, d: Course - c | d.(afterTakeover[c, p]) = d.teacher
} expect 0

check noCircularPrereqs {
  no c: Course | c in c.^prereqs
} expect 0

run chainOfThree { some c: Course | endsChainOfThree[c] } expect 1

run courseInFirstTerm { some coursesIn[first] } expect 1

run twoTerms { #Term = 2 } for 3 but 2 Term expect 1
