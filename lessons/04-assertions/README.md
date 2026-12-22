# 04 Assertions

An assertion is a claim that should follow from the model. `check` searches for a counterexample.
If it finds one, either the claim or the model is wrong.

[model.als](model.als) tracks which courses a student has passed.
The claim is that a student in a course has passed everything that comes before it.

## New syntax in this lesson

| Syntax | Meaning |
| --- | --- |
| `assert name { ... }` | A named claim. It does nothing until a command checks it |
| `check name` | Checks the assertion with that name |
| `all c: Course, s: c.enrolled \| P` | A variable can range over any expression, not only a signature. Here s is every student enrolled in c |
| `s.passed.prereqs` | Dots chain from left to right: the prerequisites of the courses that s has passed |
| `sig Student { passed: set Course }` | Signatures can refer to each other. `Course` has a field of type `Student`, and `Student` has one of type `Course` |

`check name` and `check name { ... }` are two ways to write the same thing.
The first needs a separate `assert`. The second states the claim in the command itself, as in lesson 02.

## Exercise 1: Read the counterexample

1. Run `mise try 04`. The check finds a counterexample
2. Run `mise show 04 passedEverythingBefore`
3. Describe the counterexample
   - Which course is the student enrolled in?
   - Which courses come before it?
   - Which of them has the student not passed?

## Exercise 2: Fix the model

The school confirms that a student can pass a course only after passing its prerequisites.
Add this rule as a fact and make the check pass.

## Exercise 3: Write an assertion

Write an assertion for this claim, and check it:
no student is enrolled in two courses where one comes before the other.

Then remove the fact from exercise 2 for a moment and see whether your check still passes.

<details>
<summary>Answer</summary>

The answer is in [solution.als](solution.als).

In the counterexample, three courses form a chain.
The student is enrolled in the last one and has passed the middle one, but not the first.
`passPrereqsBeforeEnrolling` only looks at direct prerequisites, and nothing says how the student passed the middle course.
The atom numbers may differ on your machine.

The fact for exercise 2:

```alloy
all s: Student | s.passed.prereqs in s.passed
```

The assertion for exercise 3:

```alloy
all s: Student | no enrolled.s & (enrolled.s).^prereqs
```

Without the fact from exercise 2, this check fails too.
A student can be enrolled in the first and the last course of a chain.

Adding a fact is a decision about the real world, not a way to silence a counterexample.
Here the school confirmed the rule. Without that, the counterexample could have been a real problem.

</details>
