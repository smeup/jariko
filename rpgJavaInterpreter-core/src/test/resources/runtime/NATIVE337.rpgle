      * NATIVE337: the MUTE time limit of a program whose main body is a
      * long loop of plain copies (EVAL X = Y between integers, which the
      * native runtime runs as one statement, CopyRun). Run by
      * NativeRuntimeTest.timeoutOfALoopOfCopyRuns, with MUTE annotations
      * read: on both runtimes the loop takes a millisecond or more, beyond
      * the 0 milliseconds of MU* TIMEOUT(0) (whole milliseconds are
      * compared), and the program fails with InterpreterTimeoutException
      * after its main body.
      *
      * RPG notes: fixed format; D = declarations (S = standalone variable,
      * 10I 0 = integer); C = code; MU* lines are MUTE annotations, test
      * assertions (TIMEOUT(n): the main body must take at most n ms); DOU
      * cond = loop until cond, tested after each pass; EVAL = assignment;
      * DSPLY = the output; SETON LR = end of program.
     D X               S             10I 0
     D A               S             10I 0
     D B               S             10I 0
     D C               S             10I 0
     D E               S             10I 0
      * 1000000 passes of 4 copies of X. Expected: 1000000 displayed.
     C                   EVAL      X = 0
     C                   DOU       X = 1000000
     C                   EVAL      X = X + 1
     C                   EVAL      A = X
     C                   EVAL      B = X
     C                   EVAL      C = X
     C                   EVAL      E = X
     C                   ENDDO
     C     E             DSPLY
    MU* TIMEOUT(0)
     C                   SETON                                        LR
