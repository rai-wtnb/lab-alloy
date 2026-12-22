sig Teacher {}

sig Room {}

// A time slot in the weekly timetable
sig Slot {}

sig Course {
  teacher: one Teacher
}

// One meeting of a course. An online session has no room (Q1)
sig Session {
  course: one Course,
  room: lone Room,
  slot: one Slot
}

// Q2: a room hosts at most one session per slot
fact oneSessionPerRoomAndSlot {
  all r: Room, t: Slot | lone room.r & slot.t
}

// Q3: a teacher does not give two sessions in the same slot
fact oneSessionPerTeacherAndSlot {
  all p: Teacher, t: Slot | lone course.teacher.p & slot.t
}

// Q1: a session can be online
run onlineSession {
  some s: Session | no s.room
} expect 1

// Q2
check noRoomClash {
  no disj a, b: Session | a.room = b.room and some a.room and a.slot = b.slot
} expect 0

// Q3
check noTeacherClash {
  no disj a, b: Session | a.course.teacher = b.course.teacher and a.slot = b.slot
} expect 0

// Q4: a course can have several sessions
run severalSessions {
  some c: Course | #course.c > 1
} expect 1

// The two checks are about situations that can really happen
run busySlot {
  some disj a, b: Session | a.slot = b.slot and some a.room and some b.room
} expect 1

run teacherWithTwoSessions {
  some disj a, b: Session | a.course != b.course and a.course.teacher = b.course.teacher
} expect 1
