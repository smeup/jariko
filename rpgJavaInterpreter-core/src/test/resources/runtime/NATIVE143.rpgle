      * NATIVE143: SUBDUR in procedures that run natively, in a loop: of
      * two timestamps or dates of the program, into a local of the
      * procedure and into a variable of the program. Run by
      * NativeRuntimeTest.subDurInProcedures, which expects the same
      * output on both runtimes (values in the comments) and no statement
      * left to the old runtime.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; Z = timestamp, D = date, INZ(Z'...') and INZ(D'...')
      * their initial values; 15 0 = number of 15 digits with 0
      * decimals, 10I 0 = integer; VARYING = string of varying length;
      * PR = prototype of a procedure, PI = its interface, VALUE =
      * parameter passed by value); C = code; P ... B and P ... E = start
      * and end of a procedure, whose D lines are its own (local) data.
      * A SUBDUR B N:*D = A - B in days into N (*H hours, *M months, *Y
      * years, *MS microseconds). DO n K ... ENDDO = loop with K from 1
      * to n; EVAL = assignment, + of strings joins them; %CHAR = number
      * as text; RETURN = the value of the procedure; DSPLY = the output
      * the test asserts on; SETON LR = end of program.
     DT1               S               Z   INZ(Z'2024-01-31-10.00.00.000000')
     DT2               S               Z   INZ(Z'2025-03-02-12.30.15.000250')
     DD1               S               D   INZ(D'2024-02-29')
     DD2               S               D   INZ(D'2026-12-18')
     DG                S             15  0
     DR                S             80    VARYING
     DDUR              PR            80    VARYING
     DpN                             10I 0 VALUE
      * DUR(2) computes the durations twice. Expected, twice:
      * 396 9506 13 1 -396 34223415000250 1023 / (G = 34223415000250)
     C                   EVAL      R = DUR(2)
     C     R             DSPLY
      * G, of the program, set by the procedure: 34223415000250
     C     G             DSPLY
     C                   SETON                                        LR
      * DUR(n): n times, T2 - T1 in days, hours, months and years into
      * the local N, T1 - T2 in days, T2 - T1 in microseconds into G of
      * the program, and D2 - D1 in days into the local SMALL.
     PDUR              B
     DDUR              PI            80    VARYING
     DpN                             10I 0 VALUE
     DN                S             15  0
     DSMALL            S              5  0
     DK                S             10I 0
     DOUT              S             80    VARYING
     C                   DO        pN            K
     C     T2            SUBDUR    T1            N:*D
     C                   EVAL      OUT = OUT + %CHAR(N)
     C     T2            SUBDUR    T1            N:*H
     C                   EVAL      OUT = OUT + ' ' + %CHAR(N)
     C     T2            SUBDUR    T1            N:*M
     C                   EVAL      OUT = OUT + ' ' + %CHAR(N)
     C     T2            SUBDUR    T1            N:*Y
     C                   EVAL      OUT = OUT + ' ' + %CHAR(N)
     C     T1            SUBDUR    T2            N:*D
     C                   EVAL      OUT = OUT + ' ' + %CHAR(N)
     C     T2            SUBDUR    T1            G:*MS
     C                   EVAL      OUT = OUT + ' ' + %CHAR(G)
     C     D2            SUBDUR    D1            SMALL:*D
     C                   EVAL      OUT = OUT + ' ' + %CHAR(SMALL) + ' /'
     C                   ENDDO
     C                   RETURN    OUT
     PDUR              E
