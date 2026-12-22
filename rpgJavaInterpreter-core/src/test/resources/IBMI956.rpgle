      * jariko #956: %ABS is exact, and the decimals of its result
      * Checks that %ABS (absolute value) is exact and gives a result with
      * the decimals of its operand. Run by Ibmi956Test; the expected lines
      * are the output of this program on IBM i.
      * RPG notes: D lines declare fields (S = zoned, P = packed, I = integer,
      * U = unsigned; the number before is the length, the one after the
      * decimals). EVAL assigns, %CHAR turns a number into text and DSPLY
      * prints it. Each printed line starts with the label of its case.
      * Fixed format: D lines declare fields, C lines are the code; SETON LR
      * ends the program.
     D X20             S             20  2 INZ(-123456789012345678.91)
     D Y20             S             20  2
     D P30             S             30P 9 INZ(-123456789012345678901.123456789)
     D Z30             S             30S 0 INZ(-123456789012345678901234567891)
     D A               S              5  2 INZ(-1.50)
     D B               S              5  2 INZ(3)
     D N               S              5  0 INZ(-7)
     D ZR              S              5  2 INZ(0)
     D I10             S             10I 0 INZ(-2147483647)
     D I20             S             20I 0 INZ(-922337203685477001)
     D U10             S             10U 0 INZ(4000000000)
     D R               S             80    VARYING
      * L: values too large for a double keep every digit
      * Expected: the exact values, 18 to 30 digits
     C                   EVAL      R = 'L1 ' + %CHAR(%ABS(X20))
     C     R             DSPLY
     C                   EVAL      R = 'L2 ' + %CHAR(%ABS(P30))
     C     R             DSPLY
     C                   EVAL      R = 'L3 ' + %CHAR(%ABS(Z30))
     C     R             DSPLY
     C                   EVAL      R = 'L4 ' + %CHAR(%ABS(X20 - 0.01))
     C     R             DSPLY
     C                   EVAL      R = 'L5 ' + %CHAR(%ABS(X20) + 0.01)
     C     R             DSPLY
      * S: zoned fields and expressions keep their decimals
      * Expected: 1.50, 3.00, 7, .00 and so on
     C                   EVAL      R = 'S1 ' + %CHAR(%ABS(A))
     C     R             DSPLY
     C                   EVAL      R = 'S2 ' + %CHAR(%ABS(B))
     C     R             DSPLY
     C                   EVAL      R = 'S3 ' + %CHAR(%ABS(N))
     C     R             DSPLY
     C                   EVAL      R = 'S4 ' + %CHAR(%ABS(ZR))
     C     R             DSPLY
     C                   EVAL      R = 'S5 ' + %CHAR(%ABS(A * 2))
     C     R             DSPLY
     C                   EVAL      R = 'S6 ' + %CHAR(%ABS(N * A))
     C     R             DSPLY
     C                   EVAL      R = 'S7 ' + %CHAR(%ABS(A + N))
     C     R             DSPLY
     C                   EVAL      R = 'S8 ' + %CHAR(%ABS(A) + 1)
     C     R             DSPLY
     C                   EVAL      R = 'S9 ' + %CHAR(%ABS(N) * 2)
     C     R             DSPLY
      * T: literals, nested %ABS, integer, unsigned, negated field
      * Expected: the value without sign, same decimals
     C                   EVAL      R = 'T2 ' + %CHAR(%ABS(-5))
     C     R             DSPLY
     C                   EVAL      R = 'T3 ' + %CHAR(%ABS(-5.250))
     C     R             DSPLY
     C                   EVAL      R = 'T4 ' + %CHAR(%ABS(%ABS(A)))
     C     R             DSPLY
     C                   EVAL      R = 'T5 ' + %CHAR(%ABS(I10))
     C     R             DSPLY
     C                   EVAL      R = 'T6 ' + %CHAR(%ABS(I20))
     C     R             DSPLY
     C                   EVAL      R = 'T7 ' + %CHAR(%ABS(U10))
     C     R             DSPLY
     C                   EVAL      R = 'T9 ' + %CHAR(%ABS(-A))
     C     R             DSPLY
      * E: the result assigned to a field
      * Expected: E1 123456789012345678.91, E2 1.50
     C                   EVAL      Y20 = %ABS(X20)
     C                   EVAL      R = 'E1 ' + %CHAR(Y20)
     C     R             DSPLY
     C                   EVAL      B = %ABS(A)
     C                   EVAL      R = 'E2 ' + %CHAR(B)
     C     R             DSPLY
      * C: the result compared with the exact value
      * Expected: C1 eq
     C                   IF        %ABS(X20) = 123456789012345678.91
     C                   EVAL      R = 'C1 eq'
     C                   ELSE
     C                   EVAL      R = 'C1 ne'
     C                   ENDIF
     C     R             DSPLY
      * D: the result used by other built-in functions
      * Expected: D1 1, D2 1, D3 1.50
     C                   EVAL      R = 'D1 ' + %CHAR(%INT(%ABS(A)))
     C     R             DSPLY
     C                   EVAL      R = 'D2 ' + %CHAR(%LEN(%CHAR(%ABS(N))))
     C     R             DSPLY
     C                   EVAL      R = 'D3 ' + %CHAR(%TRIM(%EDITC(%ABS(A):'1')))
     C     R             DSPLY
     C                   SETON                                        LR
