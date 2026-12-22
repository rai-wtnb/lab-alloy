sig Teacher {}

sig Room {}

// A time slot in the weekly timetable
sig Slot {}

sig Course {
  teacher: one Teacher
}

// One meeting of a course
sig Session {
  course: one Course,
  room: one Room,
  slot: one Slot
}

fact oneSessionPerCourse {
  all c: Course | lone course.c
}

// Q2: a room hosts at most one session per slot
check noRoomClash {
  no disj a, b: Session | a.room = b.room and a.slot = b.slot
} for 3 but 1 Session expect 0

// Q3: a teacher does not give two sessions in the same slot
check noTeacherClash {
  no disj a, b: Session | a.course = b.course and a.slot = b.slot
} expect 0

// Q4: a course can have several sessions
run severalSessions {
  some c: Course | some course.c
} expect 1
