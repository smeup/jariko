      * NATIVE162: SCAN, CHECK and CHECKR in a procedure that runs
      * natively, in a loop: with a start from a variable, a searched
      * value cut to a length, an EQ indicator, %FOUND, into a local and
      * into a number of the program; a CHECKR finding nothing. Run by
      * NativeRuntimeTest.scanAndCheckInProcedures, which expects the
      * same output on both runtimes (values in the comments) and no
      * statement left to the old runtime.
      *
      * RPG notes: see NATIVE125 (SCAN, CHECK, CHECKR) and NATIVE156
      * (procedures: PR/PI and P ... B/E, D lines inside = local data,
      * VALUE = parameter passed by value, RETURN = its value). The
      * indicator in columns 75-76 of SCAN (EQ) is set on when found;
      * *IN50 = indicator 50; %FOUND = whether the last SCAN, CHECK or
      * CHECKR found something. DSPLY = the output the test asserts on;
      * SETON LR = end of program.
     DS                S             10    INZ('ABCABCABC')
     DV                S             10    INZ('AAB  AAC')
     DG                S              3  0
     DR                S            120    VARYING
     DLOOK             PR           120    VARYING
     DpN                             10I 0 VALUE
      * LOOK(6): for K from 1 to 6, joined as P1:G:P2:IN50 FOUND:P3 FOUND;
      * 3:3:2:1+:3+;3:3:2:1+:3+;3:3:5:1+:3+;6:4:5:1+:0-;6:5:5:1+:0-;
      * 6:8:8:0-:0-;
     C                   EVAL      R = LOOK(6)
     C     R             DSPLY
      * G of the program, set by the last CHECK of LOOK: 8
     C                   EVAL      R = %CHAR(G)
     C     R             DSPLY
     C                   SETON                                        LR
      * LOOK(n): for K from 1 to n, the position of C in S from K (P1),
      * of the first character of V from K that is not A (G), of BC (the
      * 2 first characters of BCX) in S from K (P2), whether BCA is in S
      * from K (EQ indicator 50 and %FOUND), and of the last character of
      * V back from 6 - K that is neither A nor a blank (P3, %FOUND)
     PLOOK             B
     DLOOK             PI           120    VARYING
     DpN                             10I 0 VALUE
     DK                S             10I 0
     DJ                S             10I 0
     DP                S              3  0
     DN                S              3    INZ('BCX')
     DOUT              S            120    VARYING
     C                   DO        pN            K
     C     'C'           SCAN      S:K           P
     C                   EVAL      OUT = OUT + %CHAR(P) + ':'
     C     'A'           CHECK     V:K           G
     C                   EVAL      OUT = OUT + %CHAR(G) + ':'
     C     N:2           SCAN      S:K           P
     C                   EVAL      OUT = OUT + %CHAR(P) + ':'
     C     'BCA'         SCAN      S:K                                    50
     C                   IF        *IN50
     C                   EVAL      OUT = OUT + '1'
     C                   ELSE
     C                   EVAL      OUT = OUT + '0'
     C                   ENDIF
     C                   IF        %FOUND
     C                   EVAL      OUT = OUT + '+:'
     C                   ELSE
     C                   EVAL      OUT = OUT + '-:'
     C                   ENDIF
     C                   EVAL      J = 6 - K
      * a start of 0 would be status 00100; from 1 nothing is found
     C                   IF        J = 0
     C                   EVAL      J = 1
     C                   ENDIF
     C     'A '          CHECKR    V:J           P
     C                   EVAL      OUT = OUT + %CHAR(P)
     C                   IF        %FOUND
     C                   EVAL      OUT = OUT + '+;'
     C                   ELSE
     C                   EVAL      OUT = OUT + '-;'
     C                   ENDIF
     C                   ENDDO
     C                   RETURN    OUT
     PLOOK             E
