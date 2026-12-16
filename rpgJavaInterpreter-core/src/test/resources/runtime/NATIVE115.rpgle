      * NATIVE115: GOTO, TAG and CABxx in a procedure that runs natively in
      * the frame of its caller. Run by NativeRuntimeTest.jumpsInProcedures,
      * which expects on both runtimes: -15 210, and checks that no
      * statement of the program goes to the old runtime (so the procedure
      * runs natively: a call of a procedure that does not would).
      *
      * RPG notes: fixed format; D = declarations (10I 0 = integer; PR =
      * prototype of a procedure, PI = its interface, VALUE = parameter
      * passed by value; S = standalone variable); C = code; P ... B and
      * P ... E = start and end of the procedure. TAG names a place; CABxx a
      * b label jumps there when a xx b holds (LT <, GT >). EXSR/BEGSR..
      * ENDSR = subroutine call/definition. EVAL = assignment; RETURN = the
      * value of the procedure; %CHAR = number as text; DSPLY = the output
      * the test asserts on; SETON LR = end of program.
      *
      * SUMTO(n) adds 1 + 2 + ... + n with a loop made of a TAG and a CABLT.
      * Its subroutine CHK jumps to BIG, a TAG of the procedure body, when
      * the sum is over 100: then the sum is returned as it is; otherwise
      * the statement after EXSR CHK makes it negative.
     DR                S             10I 0
     DW                S             30    VARYING
     DSUMTO            PR            10I 0
     DpN                             10I 0 VALUE
      * SUMTO(5) = 15, not over 100: -15. SUMTO(20) = 210.
     C                   EVAL      R = SUMTO(5)
     C                   EVAL      W = %CHAR(R)
     C                   EVAL      R = SUMTO(20)
     C                   EVAL      W = W + ' ' + %CHAR(R)
     C     W             DSPLY
     C                   SETON                                        LR
     PSUMTO            B
     DSUMTO            PI            10I 0
     DpN                             10I 0 VALUE
     DS                S             10I 0
     DK                S             10I 0
     C                   EVAL      S = 0
     C                   EVAL      K = 0
     C     LOOP          TAG
     C                   EVAL      K = K + 1
     C                   EVAL      S = S + K
     C     K             CABLT     pN            LOOP
     C                   EXSR      CHK
     C                   EVAL      S = -S
     C     BIG           TAG
     C                   RETURN    S
      * CHK: over 100, back to BIG in the procedure body.
     C     CHK           BEGSR
     C     S             CABGT     100           BIG
     C                   ENDSR
     PSUMTO            E
