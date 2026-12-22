# 10 More expression tools

These five tools appear often in larger models.

| Tool | Meaning |
| --- | --- |
| `let x = e \| ...` | Give the expression e a name for the rest of the line |
| `P => a else b` | a if P holds, otherwise b |
| `r ++ a->b` | The relation r, with the rows that start with a replaced by `a->b` |
| `Course <: term` | The field `term` of `Course` only. Needed when two signatures have a field of the same name |
| `open util/ordering[Term]` | Puts the atoms of `Term` in a line. Gives `first`, `last`, `next`, `lt[a, b]` and others |

## New syntax in this lesson

The table above covers the five tools. The model also uses these.

| Syntax | Meaning |
| --- | --- |
| `fun f[...]: Course -> Person` | A function can return a relation. `Course -> Person` is the type of pairs |
| `c.(afterTakeover[c, p])` | A join with the result of a function. The parentheses are needed |
| `lt[a, b]` | From `util/ordering`: a comes before b |
| `first` | From `util/ordering`: the first atom in the order |
| `all c: Course, p: c.prereqs \| P` | The second variable ranges over an expression that uses the first |
| `sig Student in Person { term: one Term }` | A subset signature can have fields of its own |

## Exercise

[model.als](model.als) has one fact, three functions and one predicate to complete.

1. Run `mise try 10` and look at the errors
2. Write `prereqsComeEarlier` with `lt`
3. Write `coursesIn`. Try `term.t` first and read the error
4. Write `contact` with `=> else`
5. Write `afterTakeover` with `++`
6. Write `endsChainOfThree` with `let`
7. One command is still wrong: `twoTerms`. Find out why, and fix the command

<details>
<summary>Answer</summary>

The answer is in [solution.als](solution.als).

```alloy
all c: Course, p: c.prereqs | lt[p.term, c.term]
(Course <: term).t
some c.assistant => c.assistant else c.teacher
teacher ++ c->p
let earlier = c.^prereqs | #earlier = 2 and some earlier.prereqs
```

`term.t` is a type error: both `Student` and `Course` have a field called `term`, and Alloy cannot tell which one is meant.
In `c.term` it can, because c is a course.

`noCircularPrereqs` passes without a fact about cycles.
A prerequisite is always in an earlier term, so following prerequisites can never come back.

`twoTerms` is UNSAT because `util/ordering` fixes the number of atoms.
With the default scope there are exactly three terms, never fewer.
`for 3 but 2 Term` gives exactly two.
When a model uses `util/ordering`, a check has only looked at that one size.

`before` cannot be used as a name. It is a keyword of Alloy 6, like `after` and `always`.

</details>
