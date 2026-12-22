# 08 Review

A colleague sends you [model.als](model.als), a model of the school timetable, with this note.

> Models the timetable. All commands pass.

The timetable has four requirements.

| Requirement | Content |
| --- | --- |
| Q1 | A session takes place in a room, or online without a room |
| Q2 | A room hosts at most one session per slot |
| Q3 | A teacher does not give two sessions in the same slot |
| Q4 | A course can have several sessions |

## New syntax in this lesson

| Syntax | Meaning |
| --- | --- |
| `lone A` | A has at most one element. The multiplicity words also work as constraints on a set: `no`, `lone`, `one`, `some` |
| `no disj a, b: Session \| P` | There are no two different sessions for which P holds |
| `course.teacher.p` | Two fields read from the right: the sessions of the courses that p teaches |
| `room.r & slot.t` | The sessions in room r that are also in slot t |

## Exercise

1. Run `mise try 08` and confirm that there are no errors
2. Read the model and write down the five problems
3. Change the commands so that Alloy shows each problem
4. Fix the model so that all four requirements hold

These questions are hints.

- Is there a command for each requirement?
- Does each command say the same thing as its comment?
- Can a counterexample fit in the scope of each check?
- Is each fact backed by a requirement?
- Do the multiplicities match the requirements?

<details>
<summary>Answer</summary>

| Where | Problem | Lesson |
| --- | --- | --- |
| `room: one Room` | An online session cannot be represented. Q1 needs `lone`, and has no command | 01 |
| `fact oneSessionPerCourse` | No requirement asks for it, and it makes Q4 impossible | 03, 06 |
| `for 3 but 1 Session` | A clash takes two sessions, so the check cannot find one | 05 |
| `noTeacherClash` | It compares courses, not teachers. It passes only because of `oneSessionPerCourse` | 04 |
| `severalSessions` | One session is enough to satisfy it | 03 |

Once the commands are corrected, both checks fail.
Neither Q2 nor Q3 is written anywhere in the model.

The corrected model is [solution.als](solution.als). It adds a fact for Q2 and one for Q3.

After `room` becomes `lone`, `noRoomClash` needs one more change.
Two online sessions both have an empty `room`, so `a.room = b.room` is true for them.
The check has to ask for `some a.room` as well.

</details>
