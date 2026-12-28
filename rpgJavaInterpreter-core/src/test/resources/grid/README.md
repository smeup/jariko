# jariko / IBM i grid

1,089 small RPG cases, each with the result it gives **on a real IBM i** (V7R5, CCSID 280). `IbmiGridTest` runs
them on jariko and compares. The origin of the cases is in #1023.

| File | Content |
|---|---|
| `cases/*.txt` | the cases, one file per area: name, IBM i result, RPG code |
| `known-differences.tsv` | the cases where jariko is wrong today, with their issue and the wrong value |
| `declarations.rpgle` | the fields every case can use |
| `GRIGLIAPRM.rpgle` | the program called by the `CALL` cases |

## When the test fails

| Message | What to do |
|---|---|
| `REGRESSION` | jariko was right and is now wrong: fix the code. Do not add the case to `known-differences.tsv` |
| `FIXED` | jariko is now right: remove the line of the case from `known-differences.tsv` |
| `CHANGED` | jariko was wrong and is now wrong in another way: check it is not worse, then update the line |

The test never writes these files: every change is in a commit, so it is reviewed.

`known-differences.tsv` has `none` in the issue column when no issue covers the cause yet. The codes S1-S21 and C1-C14
are those of #1023. For a crash only the type of the exception is compared.

With the native runtime on, the wrong value of a known difference is not compared: the two runtimes may be wrong in
different ways.

## Adding a case

Run it on an IBM i first: `ibmi:` holds the output of that run, never the expected value of an issue or of jariko. Then
add it at the end of its file:

```
== FUP083 short description
ibmi: [value]
     C                   EVAL      C5 = 'abc'
     C                   EVAL      M = 'FUP083 [' + C5 + ']'
```

The test puts the code in a `MONITOR` block (an error gives `[*ERROR]`) and displays `M`.
