      * NATIVE333: subroutines (EXSR) run natively, in the main program
      * and in a procedure, as seen from a Java program the RPG program
      * calls from a subroutine (NATSPY, a JvmMockProgram of the test):
      * the subroutines running (the subroutine stack of the execution
      * context) and the runs of each subroutine the analytics context
      * counts. Run by NativeRuntimeTest.subroutinesSeenFromOutside,
      * which expects the same on both runtimes, also when the program,
      * compiled once, runs twice; and the same traces of the
      * subroutines when the configuration accepts them.
      *
      * RPG notes: fixed format; D = declarations (S = a standalone
      * variable: length and decimals), C = code. EXSR SR runs the
      * subroutine BEGSR SR ... ENDSR; DO n ... ENDDO = loop of n
      * runs; CALL 'NAME' calls a program (here the Java one); PR/PI and
      * P ... B/E = a procedure, its D lines are its local data, VALUE
      * = parameter passed by value, RETURN = its value; EVAL =
      * assignment; DSPLY = the output the test asserts on; SETON LR =
      * end of program.
     DN                S              5  0
     DJ                S              5  0
     DPS               PR             5  0
     DpN                              5  0 VALUE
      * ADD1 three times: N = 3
     C                   DO        3
     C                   EXSR      ADD1
     C                   ENDDO
      * PS(2) runs its own subroutine INC twice: J = 20
     C                   EVAL      J = PS(2)
      * NATSPY, called from SPYSR, sees SPYSR running, ADD1 run 3 times
      * and INC 2 times (SPYSR is counted when it ends)
     C                   EXSR      SPYSR
     C     N             DSPLY
     C     J             DSPLY
     C                   SETON                                        LR
      * Adds 1 to N
     C     ADD1          BEGSR
     C                   EVAL      N = N + 1
     C                   ENDSR
      * Calls the Java program
     C     SPYSR         BEGSR
     C                   CALL      'NATSPY'
     C                   ENDSR
      * PS(n): runs INC n times, which adds 10 to its local K, and gives K
     PPS               B
     DPS               PI             5  0
     DpN                              5  0 VALUE
     DK                S              5  0
     C                   DO        pN
     C                   EXSR      INC
     C                   ENDDO
     C                   RETURN    K
     C     INC           BEGSR
     C                   EVAL      K = K + 10
     C                   ENDSR
     PPS               E
