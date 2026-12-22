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

## New syntax in this lesson

| Syntax | Meaning |
| --- | --- |
| `fun coursesOf[t: Teacher]: set Course { ... }` | A function: a named expression with parameters. `coursesOf`, `t` are names you choose. `set Course` is the type of the result |
| `coursesOf[t]` | A call of that function |
| `none` | The empty set |
| `check name { ... }` | A command. Asks Alloy to find a counterexample to the claim in the braces |
| `all t: Teacher, c: Course \| P` | P holds for every teacher t and every course c |
| `all s, x: Student \| P` | Two variables of the same type |
| `P and Q`, `P implies Q`, `P iff Q` | Both hold. If P holds, Q holds. P and Q are both true or both false |
| `x != s` | Not equal |
| `s + x` | The set with both s and x |
| `(enrolled.s).teacher` | Parentheses group, as in arithmetic |

For a check, `expect 0` means that you expect no counterexample.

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
