      * NATIVE340: DO *HIVAL loops. A DO whose limit is *HIVAL (the
      * highest value) has no real limit: it runs until LEAVE, GOTO,
      * RETURN or an error ends it. Run by NativeRuntimeTest.doHival,
      * which expects the same output on both runtimes and nothing
      * handed to the old runtime.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable, 5 0 = zoned number of 5 digits, 0 decimals; P =
      * packed; 10I 0 = integer); C = code. "start DO limit index"
      * loops with index from start (1 when blank) up to limit, adding
      * 1 at every pass; without an index it counts on its own. A
      * length in the result column (J 3 0) declares the index there.
      * LEAVE = break, ITER = continue, GOTO = jump to a TAG; EVAL =
      * assignment; %CHAR = a number as a string; %REM = remainder;
      * DSPLY = output;
      * EXSR / BEGSR = subroutine call / definition; P / PI = a
      * procedure and its interface, RETURN = its result; SETON LR =
      * end of program.
     D S               S             50    VARYING
     D N               S              5  0
     D I               S              5  0
     D K               S              7P 0
     D L               S             10I 0
     D M               S              3  0
     D PLOOP           PR             5  0
     D  STOP                          5  0 VALUE
      * No index: N counts the passes, LEAVE at the 5th.
      * Expected: "N=5".
     C                   EVAL      N = 0
     C                   DO        *HIVAL
     C                   EVAL      N = N + 1
     C                   IF        N = 5
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO
     C                   EVAL      S = 'N=' + %CHAR(N)
     C     S             DSPLY
      * A zoned index, LEAVE when it is 7; read after the loop.
      * Expected: "I=7".
     C                   DO        *HIVAL        I
     C                   IF        I = 7
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO
     C                   EVAL      S = 'I=' + %CHAR(I)
     C     S             DSPLY
      * A packed index from 3, ITER skips the even values, LEAVE
      * after 9. Expected: "K:3 5 7 9".
     C                   EVAL      S = 'K:'
     C     3             DO        *HIVAL        K
     C                   IF        %REM(K:2) = 0
     C                   ITER
     C                   ENDIF
     C                   EVAL      S = S + ' ' + %CHAR(K)
     C                   IF        K >= 9
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO
     C     S             DSPLY
      * An integer index and one declared in the DO (J 3 0), nested:
      * the inner loop leaves at J = 2, the outer at L = 3.
      * Expected: "L1J2 L2J2 L3J2" then "L=3 J=2".
     C                   EVAL      S = ''
     C                   DO        *HIVAL        L
     C                   DO        *HIVAL        J                 3 0
     C                   IF        J = 2
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO
     C                   EVAL      S = S + 'L' + %CHAR(L) + 'J' + %CHAR(J)
     C                   IF        L = 3
     C                   LEAVE
     C                   ENDIF
     C                   EVAL      S = S + ' '
     C                   ENDDO
     C     S             DSPLY
     C                   EVAL      S = 'L=' + %CHAR(L) + ' J=' + %CHAR(J)
     C     S             DSPLY
      * GOTO out of the loop, in a subroutine. Expected: "M=4".
     C                   EXSR      GOOUT
     C                   EVAL      S = 'M=' + %CHAR(M)
     C     S             DSPLY
      * RETURN from inside the loop of a procedure. Expected: "P=6".
     C                   EVAL      N = PLOOP(6)
     C                   EVAL      S = 'P=' + %CHAR(N)
     C     S             DSPLY
     C                   SETON                                        LR
      * GOOUT: loops on M and jumps to the tag OUT when M is 4.
     C     GOOUT         BEGSR
     C                   DO        *HIVAL        M
     C                   IF        M = 4
     C                   GOTO      OUT
     C                   ENDIF
     C                   ENDDO
     C     OUT           TAG
     C                   ENDSR
      * PLOOP: counts with its own index C and returns it when it
      * reaches STOP.
     P PLOOP           B
     D PLOOP           PI             5  0
     D  STOP                          5  0 VALUE
     D C               S              5  0
     C                   DO        *HIVAL        C
     C                   IF        C = STOP
     C                   RETURN    C
     C                   ENDIF
     C                   ENDDO
     C                   RETURN    0
     P PLOOP           E
