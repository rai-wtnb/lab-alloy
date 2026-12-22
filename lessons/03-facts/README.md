# 03 Facts

A fact is a constraint that always holds. Alloy ignores every instance that breaks a fact.

In lesson 01, an assistant could be enrolled in their own course, and a course could require itself.
Here you rule those out.

## New syntax in this lesson

| Syntax | Meaning |
| --- | --- |
| `fact name { ... }` | A fact. The name is optional and only for readers |
| `no c: Course \| P` | P holds for no course. The same as `all c: Course \| not P` |
| `all c: Course \| P` | Inside a fact: P must hold for every course |
| `some disj a, b: Course \| P` | There are two different courses a and b for which P holds. Without `disj`, a and b may be the same course |
| `<=` | Less than or equal. Also `<`, `>`, `>=` |
| `c.^prereqs` | The courses reached from c by following `prereqs` one or more times |

A fact with several lines requires all of them. Lines in braces are joined with `and`.

## Exercise

1. Run `mise try 03` and see which commands differ from their `expect`
2. Write the three facts in [model.als](model.als), using the rule in the comment above each one
3. Run it again until no errors are left

Each rule comes with commands for both sides: situations that must be impossible (`expect 0`) and situations that must stay possible (`expect 1`).

<details>
<summary>Answer</summary>

The answer is in [solution.als](solution.als).

```alloy
no c: Course | c in c.^prereqs
all c: Course | no c.assistant & c.enrolled
all t: Teacher | #teacher.t <= 2
```

Two mistakes are easy to make.

- `no c: Course | c in c.prereqs` is too weak
  - It only stops a course from requiring itself directly
  - `twoCoursesRequireEachOther` is still SAT
- `all c: Course | c.assistant not in c.enrolled` is too strong
  - For a course without an assistant, `c.assistant` is empty
  - The empty set is a subset of every set, so `not in` is false
  - `courseWithoutAssistant` becomes UNSAT: every course is forced to have an assistant

A fact that is too strong does not cause an error. It silently removes situations.
Only a `run` for a situation that must stay possible shows it.

</details>
