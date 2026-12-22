# 09 Kinds and modules

Signatures can be related to each other, and a model can be split over several files.

| Declaration | Meaning |
| --- | --- |
| `sig B extends A {}` | B is a kind of A. Two signatures that extend A never overlap |
| `abstract sig A {}` | A has no atoms of its own. Every A belongs to one of the signatures that extend it |
| `one sig B extends A {}` | B has exactly one atom. With `abstract`, this makes a fixed list of values |
| `sig B in A {}` | B is a subset of A. Subsets may overlap, and need not cover A |
| `module school` | The name of the module in this file. Module `school` lives in `school.als` |
| `open school` | Use the signatures, facts and functions of that module |

In this lesson, [school.als](school.als) holds the signatures and [model.als](model.als) opens it and holds the commands.
An opened name can be written with its module, as in `school/Course`, when two modules use the same name.

## New syntax in this lesson

The table above covers the declarations. The commands also use these.

| Syntax | Meaning |
| --- | --- |
| `Teacher + Student` | The union of two signatures: everyone who is a teacher or a student |
| `Person = Teacher + Student` | A claim about whole signatures, with no variable |
| `level.Advanced` | `Advanced` is a `one sig`, so its name stands for its single atom: the courses whose level is advanced |
| `some Assistant & Graduate` | Someone is in both subsets |

## Exercise 1: Predict

1. Read [school.als](school.als)
2. For the first seven commands in [model.als](model.als), write your prediction: `expect 1` or `expect 0`
3. Run `mise try 09`

Alloy also prints warnings for two commands. Read them: they already tell you something about the declarations.

## Exercise 2: Change the design

The school now lets teachers enroll in courses.

1. `teacherTakesCourse` is UNSAT. Explain why
2. Change the declarations in [school.als](school.als) so that it becomes SAT
3. Keep the other two commands of exercise 2 as expected: everyone is still a teacher or a student

<details>
<summary>Answer</summary>

The answers are in [school_solved.als](school_solved.als) and [solution.als](solution.als).

| Command | Result | Reason |
| --- | --- | --- |
| `personWhoIsNeither` | UNSAT | `Person` is abstract |
| `teacherWhoIsAlsoStudent` | UNSAT | Both extend `Person`, so they never overlap |
| `assistantWhoIsGraduate` | SAT | Both are subsets of `Student`, declared with `in` |
| `assistantWhoIsNotStudent` | UNSAT | A subset stays inside its parent |
| `threeLevels` | UNSAT | `Level` is abstract with two `one sig` children, so it has exactly two atoms |
| `oneLevel` | UNSAT | For the same reason. Both levels exist even if no course uses them |
| `noAdvancedCourse` | SAT | The level exists, but nothing forces a course to have it |

The warnings say that `Teacher` and `Student` are always disjoint.
Alloy knows this from the declarations alone, before it searches for anything.

Exercise 2: with `extends`, no person can be both, so no teacher can be in `enrolled: set Student`.
Use subsets instead:

```alloy
sig Person {}
sig Teacher in Person {}
sig Student in Person {}

fact everyoneIsTeacherOrStudent {
  Person = Teacher + Student
}
```

`abstract` has no effect on subsets declared with `in`, so the fact is needed.
Without it, `everyoneIsTeacherOrStudent` finds a person who is neither.

When you read a model, `extends` and `in` are easy to mix up.
Ask whether two kinds can overlap, and whether together they cover everything.

</details>
