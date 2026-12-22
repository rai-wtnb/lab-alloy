# lab-alloy

A hands-on lab for learning [Alloy](https://alloytools.org/) 6 by running small models yourself.
The goal is to be able to read someone else's model and spot what is wrong with it.
The models are about a school: teachers, students, courses and a timetable.

## Setup

You need mise and curl.

```bash
mise trust && mise install
```

```bash
mise setup
```

- `mise install` installs Java 17 (Temurin)
  - Alloy 6.2.0 needs Java 17 or later
- `mise setup` downloads the Alloy 6.2.0 jar to `.cache/` and verifies its SHA-256
- You are ready when it prints `openjdk version "17...`

## Lessons

| Lesson | What you will be able to do |
| --- | --- |
| [01-signatures](lessons/01-signatures/README.md) | Read signatures and multiplicities, and say which situations are possible |
| [02-expressions](lessons/02-expressions/README.md) | Write expressions that navigate relations |
| [03-facts](lessons/03-facts/README.md) | Rule out situations with facts, without ruling out too much |
| [04-assertions](lessons/04-assertions/README.md) | Check a claim, read the counterexample and fix the model |
| [05-scope](lessons/05-scope/README.md) | Tell what a passing check has and has not covered |
| [06-consistency](lessons/06-consistency/README.md) | Notice facts that contradict each other |
| [07-time](lessons/07-time/README.md) | Model actions that change state, and read a trace |
| [08-review](lessons/08-review/README.md) | Review a model with planted problems |
| [09-kinds-and-modules](lessons/09-kinds-and-modules/README.md) | Read `abstract`, `extends`, `one sig` and `in`, and models split over several files |
| [10-expression-tools](lessons/10-expression-tools/README.md) | Read `let`, `=> else`, `++`, `<:` and ordered signatures |

## How to work through a lesson

Each lesson folder has three files.

| File | Content |
| --- | --- |
| `README.md` | The exercise, and the answer folded at the end |
| `model.als` | The model you edit |
| `solution.als` | One possible solution |

Lesson 09 has two more files, because it is about splitting a model over files.

1. Read the README of the lesson and predict the results
2. Edit `model.als` and run it
3. Compare the results with your prediction, then open "Answer" in the README

```bash
mise try 01
```

| Command | What it does |
| --- | --- |
| `mise try 01` | Runs every command in `model.als` of lesson 01 |
| `mise show 01 courseRequiresItself` | Runs one command and prints what it found. Says so when the command is UNSAT and there is nothing to show |
| `mise solution 01` | Runs every command in `solution.als` |
| `mise solutions` | Runs the solutions of all lessons |
| `mise gui` | Opens the Alloy GUI. Open an `.als` file and press Execute to see instances as diagrams |
| `mise clean` | Deletes the `out/` folder |

The tasks only call Alloy's own command line, `java -jar alloy.jar exec`. The output is Alloy's.

## Reading the results

Alloy prints one line for each command.

```text
00. run   chainOfThreeCourses      0    1/1     SAT
01. check passedEverythingBefore     0       UNSAT
02. run   courseWithoutAssistant     0       UNSAT expects=1
```

| Command | Searches for | SAT means | UNSAT means |
| --- | --- | --- | --- |
| `run` | An instance that satisfies the constraint | One was found | None exists within the scope |
| `check` | A counterexample to the claim | The claim is false | No counterexample exists within the scope |

A command can end with `expect 1` (SAT) or `expect 0` (UNSAT).
When the result differs, Alloy adds `expects=` to the line, lists the command under `Errors`, and the task fails.

`mise show` prints the instance or counterexample that a command found.

```text
this/Course={Course$0, Course$1}
this/Course<:teacher={Course$0->Teacher$0, Course$1->Teacher$0}
this/Course<:enrolled={Course$1->Student$0}
skolem $someCommand_c={Course$1}
```

- Line 1: there are two courses
- Line 2: `Teacher$0` teaches both
- Line 3: `Student$0` is enrolled in `Course$1`, and nobody is enrolled in `Course$0`
- A `skolem` line shows which atom a variable in the command stands for
- You can skip the `univ`, `Int`, `seq/Int`, `String` and `none` lines

## References

- [Alloy documentation](https://alloy.readthedocs.io/)
- [Alloy 6 language reference](https://alloytools.org/spec.html)
- [Practical Alloy](https://practicalalloy.github.io/)

## License

[MIT](LICENSE)
