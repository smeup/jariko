      * NATIVE429: OCCUR without an occurrence (factor 1 empty: the
      * current occurrence stays) and OCCUR in a procedure that the old
      * runtime runs. Run by NativeRuntimeTest.occurWithoutValueAndInProce
      * duresTheOldRuntimeRuns, which keeps the CALLP of POC on the old
      * runtime: POC then runs on the old runtime's procedure interpreter,
      * which hands its statements to the native runtime (compiled alone,
      * as a program, because it has a loop). The test expects the same
      * output on both runtimes and no OCCUR left to the old one (nor the
      * EVAL statements of POC into OF, a field of a structure with
      * occurrences, since NATIVE451).
      *
      * RPG notes: fixed format; D = declarations (DS = data structure,
      * its fields below it; OCCURS(3) = 3 copies of it, OCCUR n = copy n
      * is the current one; PR = prototype of a procedure, PI = its
      * interface; S = standalone variable); C = code; P ... B / P ... E =
      * start and end of a procedure. EVAL = assignment; DO = counted loop;
      * CALLP = call of a procedure; %CHAR = a number as text; DSPLY = the
      * output the test asserts on; SETON LR = end of program.
     DDSO              DS                  OCCURS(3)
     D OF                             3  0
     DN                S              3  0
     DPOC              PR
      * N, a number the native runtime holds, makes the program run
      * natively. Expected: 22, then 33 (POC leaves occurrence 3 current),
      * then 22, then 1
     C     2             OCCUR     DSO
     C                   EVAL      OF = 22
     C                   OCCUR     DSO
     C     OF            DSPLY
     C                   CALLP     POC()
     C     OF            DSPLY
     C     2             OCCUR     DSO
     C     OF            DSPLY
     C                   EVAL      N = 1
     C     N             DSPLY
     C                   SETON                                        LR
      * POC: occurrences 1 and 3 get 11 and 33, occurrence 3 current
     PPOC              B
     DPOC              PI
     DJ                S              3  0
     C     1             DO        2             J
     C                   EVAL      J = J + 1
     C                   ENDDO
     C     1             OCCUR     DSO
     C                   EVAL      OF = 11
     C     J             OCCUR     DSO
     C                   OCCUR     DSO
     C                   EVAL      OF = 33
     PPOC              E
