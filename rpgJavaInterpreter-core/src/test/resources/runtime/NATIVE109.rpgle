      * NATIVE109: GOTO, TAG and CABxx (jumps) on the native runtime.
      * Run by NativeRuntimeTest.jumps (and jumpsThrownByTheOldRuntime, with
      * the GOTO statements left to the old runtime), which expects on both
      * runtimes: 5, 13, BD, YZ, 3, PSR, NL, JE, K.
      *
      * RPG notes: fixed format; D = declarations (S = standalone variable,
      * 5 0 = 5 digits with 0 decimals, VARYING = variable-length string);
      * C = code. TAG names a place (the label in columns 12-25); GOTO label
      * jumps there; CABxx a b label compares a and b and jumps when the
      * comparison xx holds (EQ =, NE <>, LT <, LE <=, GT >, GE >=; CAB alone
      * always jumps); its indicators in columns 71-76 (HI, LO, EQ) are set
      * on as a > b, a < b, a = b. An indicator in columns 10-11 makes the
      * statement run only when that indicator is on (N in front: when off).
      * EXSR/BEGSR...ENDSR = subroutine call/definition; a label on ENDSR is
      * a TAG at its end. EVAL = assignment; %CHAR = number as text; ADD,
      * Z-ADD = add, assign; DSPLY = the output the test asserts on;
      * SETON LR = end of program.
      *
      * How jariko jumps (InternalInterpreter, ExecuteSubroutine): the main
      * body and each subroutine are flattened, nested blocks included; a
      * GOTO resumes at the TAG in that flat list. From there each statement
      * runs whole, then the next one in the flat list: after the last
      * statement of a block comes the statement after the block. So a GOTO
      * into an IF or a DO runs the rest of that block once, then goes on
      * after it. In a subroutine, a GOTO to the label of its ENDSR ends it,
      * and a GOTO to a TAG of the main body leaves it (and any subroutine
      * that called it) for the main body.
     DN                S              5  0
     DM                S              5  0
     DR                S             50    VARYING
     DS                S              3    INZ('ABC')
     DT                S              3    INZ('ABD')
      * 1. A loop made of a TAG and a CABLT back to it, at the top level:
      * N counts to 5. Expected: 5.
     C                   Z-ADD     0             N
     C     LOOP1         TAG
     C                   ADD       1             N
     C     N             CABLT     5             LOOP1
     C     N             DSPLY
      * 2. GOTO out of two nested DO loops and an IF, when M reaches 13.
      * Expected: 13.
     C                   Z-ADD     0             M
     C                   DO        10
     C                   DO        10
     C                   ADD       1             M
     C                   IF        M = 13
     C                   GOTO      OUT2
     C                   ENDIF
     C                   ENDDO
     C                   ENDDO
     C     OUT2          TAG
     C     M             DSPLY
      * 3. GOTO into the THEN branch of an IF whose condition is false: the
      * rest of the branch runs (B), the ELSE branch does not (C), then what
      * follows the ENDIF (D). Expected: BD.
     C                   EVAL      R = ''
     C                   GOTO      IN3
     C                   IF        N = 99
     C                   EVAL      R = R + 'A'
     C     IN3           TAG
     C                   EVAL      R = R + 'B'
     C                   ELSE
     C                   EVAL      R = R + 'C'
     C                   ENDIF
     C                   EVAL      R = R + 'D'
     C     R             DSPLY
      * 4. GOTO into the body of a DO loop of 3 passes: the rest of the body
      * runs once (Y), then what follows the ENDDO (Z). The label is written
      * in lowercase in the GOTO: labels ignore case. Expected: YZ.
     C                   EVAL      R = ''
     C                   GOTO      in4
     C                   DO        3
     C                   EVAL      R = R + 'X'
     C     IN4           TAG
     C                   EVAL      R = R + 'Y'
     C                   ENDDO
     C                   EVAL      R = R + 'Z'
     C     R             DSPLY
      * 5. Subroutine SR1 loops with a GOTO back to its own TAG and ends
      * with a GOTO to the label of its ENDSR. Expected: 3.
     C                   EXSR      SR1
     C     M             DSPLY
      * 6. SR2 runs SR3, which jumps to OUT6 in the main body: the rest of
      * SR3, of SR2 (T) and the statement after EXSR SR2 (Q) do not run.
      * Expected: PSR.
     C                   EVAL      R = 'P'
     C                   EXSR      SR2
     C                   EVAL      R = R + 'Q'
     C     OUT6          TAG
     C                   EVAL      R = R + 'R'
     C     R             DSPLY
      * 7. CABGT of strings: 'ABC' > 'ABD' does not hold, so no jump (N),
      * and the LO indicator 52 is set on (L). Expected: NL.
     C                   EVAL      R = 'J'
     C     S             CABGT     T             SKIP7                515253
     C                   EVAL      R = 'N'
     C     SKIP7         TAG
     C   51              EVAL      R = R + 'H'
     C   52              EVAL      R = R + 'L'
     C   53              EVAL      R = R + 'E'
     C     R             DSPLY
      * 8. CAB without comparison always jumps; N = 5 sets the EQ indicator
      * 53 on (E). Expected: JE.
     C                   EVAL      R = 'J'
     C     N             CAB       5             SKIP8                515253
     C                   EVAL      R = 'N'
     C     SKIP8         TAG
     C   51              EVAL      R = R + 'H'
     C   52              EVAL      R = R + 'L'
     C   53              EVAL      R = R + 'E'
     C     R             DSPLY
      * 9. A CABEQ that holds but runs only when indicator 51 is on: 51 is
      * off, so it does not jump and K is shown. Expected: K.
     C                   EVAL      R = 'K'
     C   51N             CABEQ     5             END9
     C     R             DSPLY
     C     END9          TAG
     C                   SETON                                        LR
      * SR1: M counts from 0 to 3 with a GOTO back to AGAIN, and leaves
      * through the label of its ENDSR.
     C     SR1           BEGSR
     C                   Z-ADD     0             M
     C     AGAIN         TAG
     C                   IF        M >= 3
     C                   GOTO      END1
     C                   ENDIF
     C                   ADD       1             M
     C                   GOTO      AGAIN
     C     END1          ENDSR
      * SR2 adds S, runs SR3, which never comes back here, so T is not
      * added. SR3 jumps to OUT6 in the main body.
     C     SR2           BEGSR
     C                   EVAL      R = R + 'S'
     C                   EXSR      SR3
     C                   EVAL      R = R + 'T'
     C                   ENDSR
     C     SR3           BEGSR
     C                   GOTO      OUT6
     C                   ENDSR
