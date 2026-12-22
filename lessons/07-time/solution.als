sig Student {}

// A course has its enrolled students and a waiting list. Both change over time
sig Course {
  var enrolled: set Student,
  var waiting: set Student
}

// At the start, nobody is enrolled or waiting
fact init {
  no enrolled
  no waiting
}

// s enrolls in c
pred enroll[s: Student, c: Course] {
  s not in c.enrolled + c.waiting
  enrolled' = enrolled + c->s
  waiting' = waiting
}

// s joins the waiting list of c
pred wait[s: Student, c: Course] {
  s not in c.enrolled + c.waiting
  waiting' = waiting + c->s
  enrolled' = enrolled
}

// s moves from the waiting list of c into the course
pred promote[s: Student, c: Course] {
  s in c.waiting
  enrolled' = enrolled + c->s
  waiting' = waiting - c->s
}

// s leaves c
pred drop[s: Student, c: Course] {
  s in c.enrolled
  enrolled' = enrolled - c->s
  waiting' = waiting
}

// Nothing happens
pred stutter {
  enrolled' = enrolled
  waiting' = waiting
}

// In every step, one of the actions happens
fact transitions {
  always (
    stutter or
    some s: Student, c: Course | enroll[s, c] or wait[s, c] or promote[s, c] or drop[s, c]
  )
}

// Claim: nobody is ever enrolled in a course and on its waiting list at once
check neverEnrolledAndWaiting {
  always no enrolled & waiting
} expect 0

run someoneGetsPromoted {
  some s: Student, c: Course | eventually promote[s, c]
} expect 1

run someoneDrops {
  some s: Student, c: Course | eventually drop[s, c]
} expect 1
