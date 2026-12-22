# 02 Expressions

Every field is a relation, and expressions navigate relations with a few operators.

| Expression | Meaning |
| --- | --- |
| `c.teacher` | Follow `teacher` from course c |
| `teacher.t` | Follow `teacher` backwards: the courses whose teacher is t |
| `c.enrolled.passed` | Follow two relations in a row |
| `A + B`, `A & B`, `A - B` | Union, intersection, difference |
| `^prereqs` | Follow `prereqs` one or more times |
| `A in B` | A is a subset of B |
| `some A`, `no A` | A is not empty, A is empty |
| `#A` | The number of elements in A |

The result of an expression is always a set. It can be empty.

## Exercise

[model.als](model.als) has four functions whose body is `none`, the empty set.

1. Run `mise try 02` and see which checks fail
2. Replace each `none` with an expression, using the comment above the function
3. Run it again until no errors are left

Each check describes the same set with quantifiers, so you can compare your expression with it.

<details>
<summary>Answer</summary>

The answer is in [solution.als](solution.als).

| Function | Expression |
| --- | --- |
| `coursesOf[t]` | `teacher.t` |
| `teachersOf[s]` | `(enrolled.s).teacher` |
| `classmates[s]` | `(enrolled.s).enrolled - s` |
| `requiredBefore[c]` | `c.^prereqs` |

`enrolled.s` is the set of courses that s is enrolled in.
From there, `.teacher` leads to their teachers and `.enrolled` leads to everyone in those courses.

`classmates` needs `- s`. Without it, s is their own classmate.

`requiredBefore` needs `^`. With `c.prereqs` alone, `requiredBeforeHasIndirectOnes` fails.

Two of the checks pass even with `none`.
A passing check does not prove that the function is right. Lessons 05 and 06 come back to this.

</details>
