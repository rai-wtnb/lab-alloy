# 06 Consistency

Facts can contradict each other. Alloy does not report that.
It just finds fewer instances, and with fewer instances every check passes more easily.

[model.als](model.als) is the model from lesson 04 with two more facts, written by someone else.
Everything passes.

## New syntax in this lesson

| Syntax | Meaning |
| --- | --- |
| `run anything {}` | A run with no constraint of its own. It asks whether any instance satisfies the facts |
| `c.enrolled = Student - passed.c` | `=` between sets: both sides have exactly the same elements |
| `Student` | A signature name used as an expression: the set of all students |
| `A - B` | The elements of A that are not in B |

## Exercise

1. Run `mise try 06` and confirm that there are no errors
2. Add a `run` for a situation that must be possible: a student is enrolled in a course
3. Run it again. Find the fact that makes this impossible, and explain why
4. Fix or remove that fact
5. One more fact is too strong. Add `run` commands for other situations a school needs, until one of them is UNSAT
6. Fix that fact too

<details>
<summary>Answer</summary>

The answer is in [solution.als](solution.als).

`everyCourseHasPrereqs` and `noCircularPrereqs` cannot both hold as soon as one course exists.
If every course has a prerequisite, following prerequisites never ends.
With finitely many courses, it must come back to a course it has already visited, and that is a cycle.

So the only instances left have no courses.
Both checks start with `all c: Course` or look at `enrolled`, and both are trivially true when there are no courses.
`run anything {}` is SAT as well. It only shows that some instance exists, even an empty one.

Introductory courses have no prerequisites, so the fix is to remove `everyCourseHasPrereqs`.

`passedMeansNotEnrolled` is the second one.

```alloy
all c: Course | c.enrolled = Student - passed.c
```

It says more than its comment: every student who has not passed a course is enrolled in it.
A `run` such as "a student is neither enrolled in a course nor has passed it" is UNSAT. The fix:

```alloy
all c: Course | no c.enrolled & passed.c
```

When you read a model, look for a `run` next to each check that shows the situation the check is about.
If there is none, write one before you believe the check.

</details>
