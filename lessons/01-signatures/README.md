# 01 Signatures and multiplicities

[model.als](model.als) declares three signatures and four fields. It has no other constraints.
The multiplicity of each field (`one`, `lone`, `set`) already decides which situations are possible.

| Multiplicity | How many |
| --- | --- |
| `one` | Exactly one |
| `lone` | Zero or one |
| `some` | One or more |
| `set` | Any number, including zero |

## Exercise

1. Read the signatures in [model.als](model.als)
2. For each `run` command, predict whether Alloy can find such a situation
3. Write your prediction at the end of the command: `expect 1` if it can, `expect 0` if it cannot
4. Run `mise try 01`. Alloy lists the commands you got wrong
5. Run `mise show 01 assistantTakesTheCourse` and say in plain words what the instance shows

If you have time, change `teacher: one Teacher` to `lone` and see which result changes.

<details>
<summary>Answer</summary>

| Command | Result | Reason |
| --- | --- | --- |
| `courseWithoutStudents` | SAT | `set` allows zero |
| `courseWithTwoTeachers` | UNSAT | `one` means exactly one |
| `teacherWithoutCourse` | SAT | `teacher: one Teacher` constrains courses, not teachers |
| `courseWithTwoAssistants` | UNSAT | `lone` allows at most one |
| `assistantTakesTheCourse` | SAT | `assistant` and `enrolled` are separate fields, and nothing relates them |
| `courseRequiresItself` | SAT | `prereqs: set Course` allows any course, including the course itself |

A multiplicity constrains one direction only.
`teacher: one Teacher` says every course has one teacher. It says nothing about how many courses a teacher has.

The last two are the ones to look for when you read a model.
The declarations allow them, and a school probably does not.
Lesson 03 rules them out.

With `lone`, the result of `teacherWithoutCourse` stays the same, and a course without a teacher becomes possible.
None of the six commands asks about that, so no result changes. Add a command for it to see the difference.

</details>
