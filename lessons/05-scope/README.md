# 05 Scope

Alloy searches a bounded space. The scope sets the bound: how many atoms of each signature it tries.
Without a scope, a command tries up to three atoms of each top-level signature.

| Scope | Meaning |
| --- | --- |
| (none) | Up to 3 of each signature |
| `for 5` | Up to 5 of each signature |
| `for 3 but 5 Student` | Up to 5 students, up to 3 of everything else |
| `for 3 but exactly 5 Student` | Exactly 5 students |
| `for 3 but 5 Int` | Integers of 5 bits: -16 to 15 |

So UNSAT means "none within the scope", not "none at all".

## New syntax in this lesson

| Syntax | Meaning |
| --- | --- |
| `check name for 4` | The scope follows the name or the braces, and comes before `expect` |
| `but` | Introduces exceptions to the general number |
| `exactly` | Makes a number exact instead of an upper bound |
| `Int` | The built-in signature of integers. Its scope is a number of bits, not a number of atoms |
| `for 4 Student, 1 Course` | Without a general number, every signature in the model needs its own |

The table above shows how these combine.

## Exercise 1: A check that passes too easily

[model.als](model.als) claims that no course has more than three students.
Nothing in the model limits the number of students.

1. Run `mise try 05`. The check passes
2. Explain why
3. Change the scope so that the check finds a counterexample

## Exercise 2: Integers

The school decides that a course takes at most ten students.

1. Add this fact and this command to [model.als](model.als)

   ```alloy
   fact atMostTenStudents {
     all c: Course | #c.enrolled <= 10
   }

   run courseWithOneStudent { some c: Course | #c.enrolled = 1 } expect 1
   ```

2. Run `mise try 05`. A course with one student is now impossible
3. Find out why, and fix the command
4. Add a `run` for a course with ten students and a `run` for a course with eleven

<details>
<summary>Answer</summary>

The answer is in [solution.als](solution.als).

Exercise 1: the default scope allows three students at most, so a course with four cannot be built.
With `for 4`, or `for 3 but 4 Student`, the check finds a counterexample.
Before trusting a passing check, count what a counterexample would need, and compare that with the scope.

Exercise 2: integers are also bounded. By default they have 4 bits, which covers -8 to 7.
10 is outside that range, so `<= 10` does not mean what it says, and no course satisfies the fact.
Even a model with a single course becomes impossible.

`for 3 but 5 Int` covers -16 to 15 and fixes it.
Counting to ten also needs ten students, so the full course needs `for 10 but 5 Int`.

The broken fact has a second effect: `smallCourses` passes again, even with `for 4`.
With no courses left, there is nothing to find a counterexample in. Lesson 06 is about this.

</details>
