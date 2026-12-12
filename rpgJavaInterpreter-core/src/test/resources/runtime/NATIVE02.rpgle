      * Fixed-format arithmetic (ADD, SUB, Z-ADD, Z-SUB, MULT) and FOR loops
      * on integer variables, which the native runtime runs itself.
      * Run by NativeRuntimeTest, with the native runtime off and on: the
      * output must be the same (see the expected values in the comments).
      * RPG notes: fixed format, D = declarations (S = standalone, 5 0 =
      * 5 digits without decimals, I = binary integer), C = code with the
      * columns factor 1, operation, factor 2, result: "A ADD B R" is
      * R = A + B, "ADD B R" is R = R + B, Z-ADD/Z-SUB set the result to
      * factor 2 / minus factor 2, MULT multiplies and loses the digits
      * that do not fit the result. FOR i = a TO/DOWNTO b BY s is a counted
      * loop, ITER/LEAVE = continue/break, DSPLY = displayed output (what
      * the test checks), SETON LR = end of program.
     D A               S              5  0
     D B               S              5  0
     D C               S              3  0
     D R               S              9  0
     D I               S              9  0
     D J               S             10I 0
      * A = 7, B = -7, then B = -7 + 10 = 3, R = A + B = 10, R = 10 - 4 = 6
     C                   Z-ADD     7             A
     C                   Z-SUB     A             B
     C                   ADD       10            B
     C     A             ADD       B             R
     C                   SUB       4             R
      * 999 * 999 = 998001 keeps its last 3 digits in C: 1; then C = 6 * 7
     C     999           MULT      999           C
     C     C             DSPLY
     C     R             MULT      A             C
     C     A             DSPLY
     C     B             DSPLY
     C     R             DSPLY
     C     C             DSPLY
      * B = -20, displayed with a trailing minus: 20-
     C                   Z-SUB     20            B
     C     B             DSPLY
      * I takes 1, 4, 7, 10: R = 22 and I ends at 13
     C                   Z-ADD     0             R
     C                   FOR       I = 1 TO 10 BY 3
     C                   ADD       I             R
     C                   ENDFOR
     C     R             DSPLY
     C     I             DSPLY
      * J takes 10, 8, 6, 4, 2 and skips 6: R = 24 and J ends at 0
     C                   Z-ADD     0             R
     C                   FOR       J = 10 DOWNTO 1 BY 2
     C                   IF        J = 6
     C                   ITER
     C                   ENDIF
     C                   ADD       J             R
     C                   ENDFOR
     C     R             DSPLY
     C     J             DSPLY
      * LEAVE stops the loop when I is 5
     C                   FOR       I = 1 TO 100
     C                   IF        I = 5
     C                   LEAVE
     C                   ENDIF
     C                   ENDFOR
     C     I             DSPLY
     C                   SETON                                        LR
