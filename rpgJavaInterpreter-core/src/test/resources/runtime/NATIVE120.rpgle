      * NATIVE120: qualified names of data structure fields (DS.FIELD) on
      * the native runtime: read, assigned, in conditions and in a loop.
      * Run by NativeRuntimeTest.qualifiedFields, which expects the same
      * output on both runtimes (see the expected values below) and checks
      * that no statement goes to the old runtime.
      *
      * RPG notes: fixed format; D = declarations (DS = data structure,
      * the lines under it its fields; QUALIFIED = its fields are named
      * DS.FIELD; LIKEDS(Q) = a second structure with the fields of Q and
      * its own storage; S = standalone variable; 5 0 = number of 5 digits
      * with 0 decimals, 5P 2 = packed number of 5 digits with 2 decimals,
      * 3 = 3 characters); C = code. EVAL = assignment (+= adds, -=
      * subtracts); a number assigned keeps the decimals the field has; a
      * string is cut or padded with blanks to the field. %CHAR = number as
      * text; DO n I ... ENDDO = loop with I from 1 to n; IF ... ENDIF =
      * condition; DSPLY = the output the test asserts on; SETON LR = end
      * of program.
     DQ1               DS                  QUALIFIED
     D N1                             5  0
     D D1                             7  2
     D P1                             5P 2
     D T1                             3
     DL1               DS                  LIKEDS(Q1)
     DI                S              3  0
     DR                S             30    VARYING
      * 1. An integer field set, then increased. Expected: 8
     C                   EVAL      Q1.N1 = 7
     C                   EVAL      Q1.N1 += 1
     C                   EVAL      R = %CHAR(Q1.N1)
     C     R             DSPLY
      * 2. A decimal field computed, then decreased. Expected: 3.25
     C                   EVAL      Q1.D1 = 1.25 * 3
     C                   EVAL      Q1.D1 -= 0.5
     C                   EVAL      R = %CHAR(Q1.D1)
     C     R             DSPLY
      * 3. A packed field: 12.345 keeps 2 decimals. Expected: 12.34
     C                   EVAL      Q1.P1 = 12.345
     C                   EVAL      R = %CHAR(Q1.P1)
     C     R             DSPLY
      * 4. A string field cut to its 3 characters, then copied, with one
      * more character, into the LIKEDS copy, which cuts it again.
      * Expected: [ABC|ABC]
     C                   EVAL      Q1.T1 = 'ABCD'
     C                   EVAL      L1.T1 = Q1.T1 + 'Z'
     C                   EVAL      R = '[' + Q1.T1 + '|' + L1.T1 + ']'
     C     R             DSPLY
      * 5. The LIKEDS copy has its own storage: setting L1.N1 leaves Q1.N1
      * as it is. Expected: 8 16
     C                   EVAL      L1.N1 = Q1.N1 * 2
     C                   EVAL      R = %CHAR(Q1.N1) + ' ' + %CHAR(L1.N1)
     C     R             DSPLY
      * 6. In a loop, Q1.N1 grows by I (8 + 1 + 2 + 3 + 4 + 5 = 23); BIG
      * when it passes L1.N1. Expected: 23 BIG
     C                   DO        5             I
     C                   EVAL      Q1.N1 += I
     C                   ENDDO
     C                   EVAL      R = %CHAR(Q1.N1)
     C                   IF        Q1.N1 > L1.N1
     C                   EVAL      R = R + ' BIG'
     C                   ENDIF
     C     R             DSPLY
      * 7. A string field compared. Expected: SAME
     C                   IF        Q1.T1 = L1.T1
     C                   EVAL      R = 'SAME'
     C                   ELSE
     C                   EVAL      R = 'DIFFERENT'
     C                   ENDIF
     C     R             DSPLY
     C                   SETON                                        LR
