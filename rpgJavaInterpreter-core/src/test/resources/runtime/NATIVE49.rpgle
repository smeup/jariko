      * TIME and SUBDUR, natively. Run by NativeRuntimeTest, with the
      * native runtime off and on: the output must be the same (expected
      * values in the comments). RPG notes: fixed format, D = declarations
      * (Z = timestamp, INZ(Z'...') its initial value; 6 0 = a number of 6
      * digits), C = code. TIME X = the current time in X: a timestamp, or
      * for a number of 6 digits HHmmss. A SUBDUR B N:*D = A - B in days
      * into N (*H hours, *MN minutes, *S seconds, *MS microseconds, *M
      * months, *Y years). EVAL = assignment, %CHAR = number as text, + of
      * strings joins them, IF = condition, FOR = loop, DSPLY = displayed
      * output (what the test checks), SETON LR = end of program.
     DT1               S               Z   INZ(Z'2024-01-31-10.00.00.000000')
     DT2               S               Z   INZ(Z'2025-03-02-12.30.15.000250')
     DNOW              S               Z
     DNOW2             S               Z
     DH                S              6  0
     DN                S             15  0
     DK                S              3  0
     DR                S             60    VARYING
     C                   FOR       K = 1 TO 2
      * T2 - T1: 396 days, 9506 hours, 13 months, 1 year; T1 - T2: -396
     C     T2            SUBDUR    T1            N:*D
     C                   EVAL      R = %CHAR(N)
     C     T2            SUBDUR    T1            N:*H
     C                   EVAL      R = R + ' ' + %CHAR(N)
     C     T2            SUBDUR    T1            N:*M
     C                   EVAL      R = R + ' ' + %CHAR(N)
     C     T2            SUBDUR    T1            N:*Y
     C                   EVAL      R = R + ' ' + %CHAR(N)
     C     T1            SUBDUR    T2            N:*D
     C                   EVAL      R = R + ' ' + %CHAR(N)
     C     R             DSPLY
      * Seconds and microseconds: 34223415 34223415000250
     C     T2            SUBDUR    T1            N:*S
     C                   EVAL      R = %CHAR(N)
     C     T2            SUBDUR    T1            N:*MS
     C                   EVAL      R = R + ' ' + %CHAR(N)
     C     R             DSPLY
      * TIME: two timestamps in a row are not decreasing, and a 6-digit
      * time is below 240000: OK OK
     C                   TIME                    NOW
     C                   TIME                    NOW2
     C     NOW2          SUBDUR    NOW           N:*MS
     C                   TIME                    H
     C                   EVAL      R = 'KO'
     C                   IF        N >= 0
     C                   EVAL      R = 'OK'
     C                   ENDIF
     C                   IF        H >= 0 AND H < 240000
     C                   EVAL      R = R + ' OK'
     C                   ENDIF
     C     R             DSPLY
     C                   ENDFOR
     C                   SETON                                        LR
