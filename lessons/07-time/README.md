# 07 Time

So far an instance was one situation. With `var` fields, an instance is a trace: a sequence of states.

| Syntax | Meaning |
| --- | --- |
| `var enrolled: set Student` | A field that can differ from state to state |
| `enrolled'` | The value of `enrolled` in the next state |
| `always P` | P holds in this state and every later one |
| `eventually P` | P holds in this state or a later one |
| `after P` | P holds in the next state |
| `for 3 but 5 steps` | Try traces of up to five states. The default is ten |

[model.als](model.als) follows a common layout.

- `fact init` describes the first state
- Each action is a predicate that relates the current state to the next one
  - A guard: when the action can happen
  - An effect: what changes
  - A frame condition: what stays the same
- `fact transitions` says that one of the actions happens in every step
- `stutter` is an action that changes nothing

A `var` field that an action does not mention can take any value in the next state.

## Exercise

Two of the actions are wrong.

1. Run `mise try 07`. The check finds a counterexample
2. Run `mise show 07 neverEnrolledAndWaiting` and compare the states. Which action happened in each step?
3. Fix that action and run it again
4. The check still fails. Read the new trace and fix the second action

<details>
<summary>Answer</summary>

The answer is in [solution.als](solution.als).

`promote` adds the student to `enrolled` and leaves the waiting list as it was.
The effect is incomplete:

```alloy
waiting' = waiting - c->s
```

`drop` has no frame condition for `waiting`.
When a student drops a course, the waiting lists can change to anything, including a list with an enrolled student on it:

```alloy
waiting' = waiting
```

When you read a model with time, go through each action and ask what happens to every `var` field.

The two `run` commands matter here too.
If a guard can never be true, the action never happens, and a check about it passes for the wrong reason.

</details>
