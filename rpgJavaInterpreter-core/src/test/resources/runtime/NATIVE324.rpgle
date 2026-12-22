      * NATIVE324: a grid of DIV, DIV(H) and MVR on many dividends and
      * divisors (signs, zero dividend, divisor 1 and -1, quotients with
      * repeating decimals, halves, values near the limit of a Java long and
      * beyond it), into targets of 0 to 9 decimals, packed, zoned, integer,
      * fields of data structures and numbers of a procedure. The native
      * runtime computes the common cases on Java longs and the others on
      * BigDecimal, as the old runtime does: the output must be the same.
      * Run by NativeRuntimeTest.divisionGrid, which compares the output of
      * the native runtime with the old runtime's. Generated: each pair of
      * operands is set (EVAL) into the operand variables that can hold it
      * and the subroutines that use them are run (EXSR).
      *
      * RPG notes: fixed format, D = declarations (S = standalone, 25P 9 =
      * packed, 25 digits of which 9 decimals; S = zoned, I = integer;
      * DS = data structure, QUALIFIED = its fields are named QD.F), C = code.
      * "A DIV B Q" is Q = A / B truncated to the decimals of Q (DIV(H)
      * rounds half up); the MVR after it stores the remainder, A minus the
      * truncated quotient times B. EXSR/BEGSR/ENDSR = subroutine call and
      * body. %CHAR = a number as text. PR = prototype of a procedure, P ...
      * B / P ... E its start and end, PI its parameters (VALUE = by value)
      * and return type. DSPLY = the output the test compares; SETON LR =
      * end of program.
     DX0               S             15P 0
     DX6               S             18S 6
     DX9               S             25P 9
     DY0               S             18P 0
     DY2               S             11S 2
     DY9               S             25P 9
     DT0               S             25P 0
     DT1               S             25P 1
     DT2               S             25P 2
     DT3               S             25P 3
     DT4               S             25P 4
     DT5               S             25P 5
     DT6               S             25P 6
     DT7               S             25P 7
     DT8               S             25P 8
     DT9               S             25P 9
     DS2               S              7S 2
     DP3               S              9P 3
     DZ0               S              5S 0
     DII               S             10I 0
     DM0               S             18S 0
     DM4               S             18P 4
     DM9               S             18P 9
     DR0               S             25P 0
     DR3               S             25S 3
     DR9               S             25P 9
     DRS               S              9S 4
     DRI               S             10I 0
     DDS1              DS
     D F4                            13P 4
     DQD               DS                  QUALIFIED
     D F                             20P 6
     DPA               S             15P 5
     DPB               S             15P 5
     DL                S            500    VARYING
     DPDIV             PR            80    VARYING
     DpA                             15P 5 VALUE
     DpB                             15P 5 VALUE
      * 0 / 3
     C                   EVAL      X0 = 0
     C                   EVAL      Y0 = 3
     C                   EXSR      G00
     C                   EVAL      X6 = 0
     C                   EVAL      Y2 = 3
     C                   EXSR      G62
     C                   EXSR      GSMALL
     C                   EXSR      GMED
     C                   EVAL      X9 = 0
     C                   EVAL      Y9 = 3
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      X0 = 0
     C                   EVAL      Y9 = 3
     C                   EXSR      G09
     C                   EVAL      X9 = 0
     C                   EVAL      Y0 = 3
     C                   EXSR      G90
     C                   EVAL      PA = 0
     C                   EVAL      PB = 3
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * 0 / -7
     C                   EVAL      X0 = 0
     C                   EVAL      Y0 = -7
     C                   EXSR      G00
     C                   EVAL      X6 = 0
     C                   EVAL      Y2 = -7
     C                   EXSR      G62
     C                   EXSR      GSMALL
     C                   EXSR      GMED
     C                   EVAL      X9 = 0
     C                   EVAL      Y9 = -7
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      X0 = 0
     C                   EVAL      Y9 = -7
     C                   EXSR      G09
     C                   EVAL      X9 = 0
     C                   EVAL      Y0 = -7
     C                   EXSR      G90
     C                   EVAL      PA = 0
     C                   EVAL      PB = -7
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * 10 / 3
     C                   EVAL      X0 = 10
     C                   EVAL      Y0 = 3
     C                   EXSR      G00
     C                   EVAL      X6 = 10
     C                   EVAL      Y2 = 3
     C                   EXSR      G62
     C                   EXSR      GSMALL
     C                   EXSR      GMED
     C                   EVAL      X9 = 10
     C                   EVAL      Y9 = 3
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      X0 = 10
     C                   EVAL      Y9 = 3
     C                   EXSR      G09
     C                   EVAL      X9 = 10
     C                   EVAL      Y0 = 3
     C                   EXSR      G90
     C                   EVAL      PA = 10
     C                   EVAL      PB = 3
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * -10 / 3
     C                   EVAL      X0 = -10
     C                   EVAL      Y0 = 3
     C                   EXSR      G00
     C                   EVAL      X6 = -10
     C                   EVAL      Y2 = 3
     C                   EXSR      G62
     C                   EXSR      GSMALL
     C                   EXSR      GMED
     C                   EVAL      X9 = -10
     C                   EVAL      Y9 = 3
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      X0 = -10
     C                   EVAL      Y9 = 3
     C                   EXSR      G09
     C                   EVAL      X9 = -10
     C                   EVAL      Y0 = 3
     C                   EXSR      G90
     C                   EVAL      PA = -10
     C                   EVAL      PB = 3
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * 10 / -3
     C                   EVAL      X0 = 10
     C                   EVAL      Y0 = -3
     C                   EXSR      G00
     C                   EVAL      X6 = 10
     C                   EVAL      Y2 = -3
     C                   EXSR      G62
     C                   EXSR      GSMALL
     C                   EXSR      GMED
     C                   EVAL      X9 = 10
     C                   EVAL      Y9 = -3
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      X0 = 10
     C                   EVAL      Y9 = -3
     C                   EXSR      G09
     C                   EVAL      X9 = 10
     C                   EVAL      Y0 = -3
     C                   EXSR      G90
     C                   EVAL      PA = 10
     C                   EVAL      PB = -3
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * -10 / -3
     C                   EVAL      X0 = -10
     C                   EVAL      Y0 = -3
     C                   EXSR      G00
     C                   EVAL      X6 = -10
     C                   EVAL      Y2 = -3
     C                   EXSR      G62
     C                   EXSR      GSMALL
     C                   EXSR      GMED
     C                   EVAL      X9 = -10
     C                   EVAL      Y9 = -3
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      X0 = -10
     C                   EVAL      Y9 = -3
     C                   EXSR      G09
     C                   EVAL      X9 = -10
     C                   EVAL      Y0 = -3
     C                   EXSR      G90
     C                   EVAL      PA = -10
     C                   EVAL      PB = -3
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * 11 / 2
     C                   EVAL      X0 = 11
     C                   EVAL      Y0 = 2
     C                   EXSR      G00
     C                   EVAL      X6 = 11
     C                   EVAL      Y2 = 2
     C                   EXSR      G62
     C                   EXSR      GSMALL
     C                   EXSR      GMED
     C                   EVAL      X9 = 11
     C                   EVAL      Y9 = 2
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      X0 = 11
     C                   EVAL      Y9 = 2
     C                   EXSR      G09
     C                   EVAL      X9 = 11
     C                   EVAL      Y0 = 2
     C                   EXSR      G90
     C                   EVAL      PA = 11
     C                   EVAL      PB = 2
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * -11 / 2
     C                   EVAL      X0 = -11
     C                   EVAL      Y0 = 2
     C                   EXSR      G00
     C                   EVAL      X6 = -11
     C                   EVAL      Y2 = 2
     C                   EXSR      G62
     C                   EXSR      GSMALL
     C                   EXSR      GMED
     C                   EVAL      X9 = -11
     C                   EVAL      Y9 = 2
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      X0 = -11
     C                   EVAL      Y9 = 2
     C                   EXSR      G09
     C                   EVAL      X9 = -11
     C                   EVAL      Y0 = 2
     C                   EXSR      G90
     C                   EVAL      PA = -11
     C                   EVAL      PB = 2
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * 1 / 6
     C                   EVAL      X0 = 1
     C                   EVAL      Y0 = 6
     C                   EXSR      G00
     C                   EVAL      X6 = 1
     C                   EVAL      Y2 = 6
     C                   EXSR      G62
     C                   EXSR      GSMALL
     C                   EXSR      GMED
     C                   EVAL      X9 = 1
     C                   EVAL      Y9 = 6
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      X0 = 1
     C                   EVAL      Y9 = 6
     C                   EXSR      G09
     C                   EVAL      X9 = 1
     C                   EVAL      Y0 = 6
     C                   EXSR      G90
     C                   EVAL      PA = 1
     C                   EVAL      PB = 6
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * -5 / 6
     C                   EVAL      X0 = -5
     C                   EVAL      Y0 = 6
     C                   EXSR      G00
     C                   EVAL      X6 = -5
     C                   EVAL      Y2 = 6
     C                   EXSR      G62
     C                   EXSR      GSMALL
     C                   EXSR      GMED
     C                   EVAL      X9 = -5
     C                   EVAL      Y9 = 6
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      X0 = -5
     C                   EVAL      Y9 = 6
     C                   EXSR      G09
     C                   EVAL      X9 = -5
     C                   EVAL      Y0 = 6
     C                   EXSR      G90
     C                   EVAL      PA = -5
     C                   EVAL      PB = 6
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * 2 / 3
     C                   EVAL      X0 = 2
     C                   EVAL      Y0 = 3
     C                   EXSR      G00
     C                   EVAL      X6 = 2
     C                   EVAL      Y2 = 3
     C                   EXSR      G62
     C                   EXSR      GSMALL
     C                   EXSR      GMED
     C                   EVAL      X9 = 2
     C                   EVAL      Y9 = 3
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      X0 = 2
     C                   EVAL      Y9 = 3
     C                   EXSR      G09
     C                   EVAL      X9 = 2
     C                   EVAL      Y0 = 3
     C                   EXSR      G90
     C                   EVAL      PA = 2
     C                   EVAL      PB = 3
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * -2 / 3
     C                   EVAL      X0 = -2
     C                   EVAL      Y0 = 3
     C                   EXSR      G00
     C                   EVAL      X6 = -2
     C                   EVAL      Y2 = 3
     C                   EXSR      G62
     C                   EXSR      GSMALL
     C                   EXSR      GMED
     C                   EVAL      X9 = -2
     C                   EVAL      Y9 = 3
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      X0 = -2
     C                   EVAL      Y9 = 3
     C                   EXSR      G09
     C                   EVAL      X9 = -2
     C                   EVAL      Y0 = 3
     C                   EXSR      G90
     C                   EVAL      PA = -2
     C                   EVAL      PB = 3
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * 100 / 7
     C                   EVAL      X0 = 100
     C                   EVAL      Y0 = 7
     C                   EXSR      G00
     C                   EVAL      X6 = 100
     C                   EVAL      Y2 = 7
     C                   EXSR      G62
     C                   EXSR      GSMALL
     C                   EXSR      GMED
     C                   EVAL      X9 = 100
     C                   EVAL      Y9 = 7
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      X0 = 100
     C                   EVAL      Y9 = 7
     C                   EXSR      G09
     C                   EVAL      X9 = 100
     C                   EVAL      Y0 = 7
     C                   EXSR      G90
     C                   EVAL      PA = 100
     C                   EVAL      PB = 7
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * 5 / 1
     C                   EVAL      X0 = 5
     C                   EVAL      Y0 = 1
     C                   EXSR      G00
     C                   EVAL      X6 = 5
     C                   EVAL      Y2 = 1
     C                   EXSR      G62
     C                   EXSR      GSMALL
     C                   EXSR      GMED
     C                   EVAL      X9 = 5
     C                   EVAL      Y9 = 1
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      X0 = 5
     C                   EVAL      Y9 = 1
     C                   EXSR      G09
     C                   EVAL      X9 = 5
     C                   EVAL      Y0 = 1
     C                   EXSR      G90
     C                   EVAL      PA = 5
     C                   EVAL      PB = 1
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * -5 / 1
     C                   EVAL      X0 = -5
     C                   EVAL      Y0 = 1
     C                   EXSR      G00
     C                   EVAL      X6 = -5
     C                   EVAL      Y2 = 1
     C                   EXSR      G62
     C                   EXSR      GSMALL
     C                   EXSR      GMED
     C                   EVAL      X9 = -5
     C                   EVAL      Y9 = 1
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      X0 = -5
     C                   EVAL      Y9 = 1
     C                   EXSR      G09
     C                   EVAL      X9 = -5
     C                   EVAL      Y0 = 1
     C                   EXSR      G90
     C                   EVAL      PA = -5
     C                   EVAL      PB = 1
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * 5 / -1
     C                   EVAL      X0 = 5
     C                   EVAL      Y0 = -1
     C                   EXSR      G00
     C                   EVAL      X6 = 5
     C                   EVAL      Y2 = -1
     C                   EXSR      G62
     C                   EXSR      GSMALL
     C                   EXSR      GMED
     C                   EVAL      X9 = 5
     C                   EVAL      Y9 = -1
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      X0 = 5
     C                   EVAL      Y9 = -1
     C                   EXSR      G09
     C                   EVAL      X9 = 5
     C                   EVAL      Y0 = -1
     C                   EXSR      G90
     C                   EVAL      PA = 5
     C                   EVAL      PB = -1
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * 7 / -1
     C                   EVAL      X0 = 7
     C                   EVAL      Y0 = -1
     C                   EXSR      G00
     C                   EVAL      X6 = 7
     C                   EVAL      Y2 = -1
     C                   EXSR      G62
     C                   EXSR      GSMALL
     C                   EXSR      GMED
     C                   EVAL      X9 = 7
     C                   EVAL      Y9 = -1
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      X0 = 7
     C                   EVAL      Y9 = -1
     C                   EXSR      G09
     C                   EVAL      X9 = 7
     C                   EVAL      Y0 = -1
     C                   EXSR      G90
     C                   EVAL      PA = 7
     C                   EVAL      PB = -1
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * 22 / 7
     C                   EVAL      X0 = 22
     C                   EVAL      Y0 = 7
     C                   EXSR      G00
     C                   EVAL      X6 = 22
     C                   EVAL      Y2 = 7
     C                   EXSR      G62
     C                   EXSR      GSMALL
     C                   EXSR      GMED
     C                   EVAL      X9 = 22
     C                   EVAL      Y9 = 7
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      X0 = 22
     C                   EVAL      Y9 = 7
     C                   EXSR      G09
     C                   EVAL      X9 = 22
     C                   EVAL      Y0 = 7
     C                   EXSR      G90
     C                   EVAL      PA = 22
     C                   EVAL      PB = 7
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * 1 / 8
     C                   EVAL      X0 = 1
     C                   EVAL      Y0 = 8
     C                   EXSR      G00
     C                   EVAL      X6 = 1
     C                   EVAL      Y2 = 8
     C                   EXSR      G62
     C                   EXSR      GSMALL
     C                   EXSR      GMED
     C                   EVAL      X9 = 1
     C                   EVAL      Y9 = 8
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      X0 = 1
     C                   EVAL      Y9 = 8
     C                   EXSR      G09
     C                   EVAL      X9 = 1
     C                   EVAL      Y0 = 8
     C                   EXSR      G90
     C                   EVAL      PA = 1
     C                   EVAL      PB = 8
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * -1 / 8
     C                   EVAL      X0 = -1
     C                   EVAL      Y0 = 8
     C                   EXSR      G00
     C                   EVAL      X6 = -1
     C                   EVAL      Y2 = 8
     C                   EXSR      G62
     C                   EXSR      GSMALL
     C                   EXSR      GMED
     C                   EVAL      X9 = -1
     C                   EVAL      Y9 = 8
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      X0 = -1
     C                   EVAL      Y9 = 8
     C                   EXSR      G09
     C                   EVAL      X9 = -1
     C                   EVAL      Y0 = 8
     C                   EXSR      G90
     C                   EVAL      PA = -1
     C                   EVAL      PB = 8
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * 5 / 16
     C                   EVAL      X0 = 5
     C                   EVAL      Y0 = 16
     C                   EXSR      G00
     C                   EVAL      X6 = 5
     C                   EVAL      Y2 = 16
     C                   EXSR      G62
     C                   EXSR      GSMALL
     C                   EXSR      GMED
     C                   EVAL      X9 = 5
     C                   EVAL      Y9 = 16
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      X0 = 5
     C                   EVAL      Y9 = 16
     C                   EXSR      G09
     C                   EVAL      X9 = 5
     C                   EVAL      Y0 = 16
     C                   EXSR      G90
     C                   EVAL      PA = 5
     C                   EVAL      PB = 16
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * -5 / 16
     C                   EVAL      X0 = -5
     C                   EVAL      Y0 = 16
     C                   EXSR      G00
     C                   EVAL      X6 = -5
     C                   EVAL      Y2 = 16
     C                   EXSR      G62
     C                   EXSR      GSMALL
     C                   EXSR      GMED
     C                   EVAL      X9 = -5
     C                   EVAL      Y9 = 16
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      X0 = -5
     C                   EVAL      Y9 = 16
     C                   EXSR      G09
     C                   EVAL      X9 = -5
     C                   EVAL      Y0 = 16
     C                   EXSR      G90
     C                   EVAL      PA = -5
     C                   EVAL      PB = 16
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * 1 / 7
     C                   EVAL      X0 = 1
     C                   EVAL      Y0 = 7
     C                   EXSR      G00
     C                   EVAL      X6 = 1
     C                   EVAL      Y2 = 7
     C                   EXSR      G62
     C                   EXSR      GSMALL
     C                   EXSR      GMED
     C                   EVAL      X9 = 1
     C                   EVAL      Y9 = 7
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      X0 = 1
     C                   EVAL      Y9 = 7
     C                   EXSR      G09
     C                   EVAL      X9 = 1
     C                   EVAL      Y0 = 7
     C                   EXSR      G90
     C                   EVAL      PA = 1
     C                   EVAL      PB = 7
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * -1 / 7
     C                   EVAL      X0 = -1
     C                   EVAL      Y0 = 7
     C                   EXSR      G00
     C                   EVAL      X6 = -1
     C                   EVAL      Y2 = 7
     C                   EXSR      G62
     C                   EXSR      GSMALL
     C                   EXSR      GMED
     C                   EVAL      X9 = -1
     C                   EVAL      Y9 = 7
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      X0 = -1
     C                   EVAL      Y9 = 7
     C                   EXSR      G09
     C                   EVAL      X9 = -1
     C                   EVAL      Y0 = 7
     C                   EXSR      G90
     C                   EVAL      PA = -1
     C                   EVAL      PB = 7
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * 1.5 / 0.25
     C                   EVAL      X6 = 1.5
     C                   EVAL      Y2 = 0.25
     C                   EXSR      G62
     C                   EXSR      GSMALL
     C                   EXSR      GMED
     C                   EVAL      X9 = 1.5
     C                   EVAL      Y9 = 0.25
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      PA = 1.5
     C                   EVAL      PB = 0.25
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * 12.345678 / 0.03
     C                   EVAL      X6 = 12.345678
     C                   EVAL      Y2 = 0.03
     C                   EXSR      G62
     C                   EXSR      GSMALL
     C                   EXSR      GMED
     C                   EVAL      X9 = 12.345678
     C                   EVAL      Y9 = 0.03
     C                   EXSR      G99
     C                   EXSR      GDS
      * -0.000001 / 3
     C                   EVAL      X6 = -0.000001
     C                   EVAL      Y2 = 3
     C                   EXSR      G62
     C                   EXSR      GSMALL
     C                   EXSR      GMED
     C                   EVAL      X9 = -0.000001
     C                   EVAL      Y9 = 3
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      X9 = -0.000001
     C                   EVAL      Y0 = 3
     C                   EXSR      G90
      * 123456.789 / -0.07
     C                   EVAL      X6 = 123456.789
     C                   EVAL      Y2 = -0.07
     C                   EXSR      G62
     C                   EXSR      GMED
     C                   EVAL      X9 = 123456.789
     C                   EVAL      Y9 = -0.07
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      PA = 123456.789
     C                   EVAL      PB = -0.07
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * 0.5 / 0.04
     C                   EVAL      X6 = 0.5
     C                   EVAL      Y2 = 0.04
     C                   EXSR      G62
     C                   EXSR      GSMALL
     C                   EXSR      GMED
     C                   EVAL      X9 = 0.5
     C                   EVAL      Y9 = 0.04
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      PA = 0.5
     C                   EVAL      PB = 0.04
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * -0.000005 / 2
     C                   EVAL      X6 = -0.000005
     C                   EVAL      Y2 = 2
     C                   EXSR      G62
     C                   EXSR      GSMALL
     C                   EXSR      GMED
     C                   EVAL      X9 = -0.000005
     C                   EVAL      Y9 = 2
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      X9 = -0.000005
     C                   EVAL      Y0 = 2
     C                   EXSR      G90
      * 7.123456 / -2.5
     C                   EVAL      X6 = 7.123456
     C                   EVAL      Y2 = -2.5
     C                   EXSR      G62
     C                   EXSR      GSMALL
     C                   EXSR      GMED
     C                   EVAL      X9 = 7.123456
     C                   EVAL      Y9 = -2.5
     C                   EXSR      G99
     C                   EXSR      GDS
      * 99.99 / 0.01
     C                   EVAL      X6 = 99.99
     C                   EVAL      Y2 = 0.01
     C                   EXSR      G62
     C                   EXSR      GMED
     C                   EVAL      X9 = 99.99
     C                   EVAL      Y9 = 0.01
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      PA = 99.99
     C                   EVAL      PB = 0.01
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * -1 / 0.03
     C                   EVAL      X6 = -1
     C                   EVAL      Y2 = 0.03
     C                   EXSR      G62
     C                   EXSR      GSMALL
     C                   EXSR      GMED
     C                   EVAL      X9 = -1
     C                   EVAL      Y9 = 0.03
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      X0 = -1
     C                   EVAL      Y9 = 0.03
     C                   EXSR      G09
     C                   EVAL      PA = -1
     C                   EVAL      PB = 0.03
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * 2 / -0.06
     C                   EVAL      X6 = 2
     C                   EVAL      Y2 = -0.06
     C                   EXSR      G62
     C                   EXSR      GSMALL
     C                   EXSR      GMED
     C                   EVAL      X9 = 2
     C                   EVAL      Y9 = -0.06
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      X0 = 2
     C                   EVAL      Y9 = -0.06
     C                   EXSR      G09
     C                   EVAL      PA = 2
     C                   EVAL      PB = -0.06
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * 9223372036 / 1
     C                   EVAL      X0 = 9223372036
     C                   EVAL      Y0 = 1
     C                   EXSR      G00
     C                   EVAL      X6 = 9223372036
     C                   EVAL      Y2 = 1
     C                   EXSR      G62
     C                   EVAL      X9 = 9223372036
     C                   EVAL      Y9 = 1
     C                   EXSR      G99
     C                   EVAL      X0 = 9223372036
     C                   EVAL      Y9 = 1
     C                   EXSR      G09
     C                   EVAL      X9 = 9223372036
     C                   EVAL      Y0 = 1
     C                   EXSR      G90
     C                   EVAL      PA = 9223372036
     C                   EVAL      PB = 1
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * 9223372037 / 1
     C                   EVAL      X0 = 9223372037
     C                   EVAL      Y0 = 1
     C                   EXSR      G00
     C                   EVAL      X6 = 9223372037
     C                   EVAL      Y2 = 1
     C                   EXSR      G62
     C                   EVAL      X9 = 9223372037
     C                   EVAL      Y9 = 1
     C                   EXSR      G99
     C                   EVAL      X0 = 9223372037
     C                   EVAL      Y9 = 1
     C                   EXSR      G09
     C                   EVAL      X9 = 9223372037
     C                   EVAL      Y0 = 1
     C                   EXSR      G90
     C                   EVAL      PA = 9223372037
     C                   EVAL      PB = 1
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * -9223372036 / 7
     C                   EVAL      X0 = -9223372036
     C                   EVAL      Y0 = 7
     C                   EXSR      G00
     C                   EVAL      X6 = -9223372036
     C                   EVAL      Y2 = 7
     C                   EXSR      G62
     C                   EVAL      X9 = -9223372036
     C                   EVAL      Y9 = 7
     C                   EXSR      G99
     C                   EVAL      X0 = -9223372036
     C                   EVAL      Y9 = 7
     C                   EXSR      G09
     C                   EVAL      X9 = -9223372036
     C                   EVAL      Y0 = 7
     C                   EXSR      G90
     C                   EVAL      PA = -9223372036
     C                   EVAL      PB = 7
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * -9223372037 / 7
     C                   EVAL      X0 = -9223372037
     C                   EVAL      Y0 = 7
     C                   EXSR      G00
     C                   EVAL      X6 = -9223372037
     C                   EVAL      Y2 = 7
     C                   EXSR      G62
     C                   EVAL      X9 = -9223372037
     C                   EVAL      Y9 = 7
     C                   EXSR      G99
     C                   EVAL      X0 = -9223372037
     C                   EVAL      Y9 = 7
     C                   EXSR      G09
     C                   EVAL      X9 = -9223372037
     C                   EVAL      Y0 = 7
     C                   EXSR      G90
     C                   EVAL      PA = -9223372037
     C                   EVAL      PB = 7
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * 922337203 / 3
     C                   EVAL      X0 = 922337203
     C                   EVAL      Y0 = 3
     C                   EXSR      G00
     C                   EVAL      X6 = 922337203
     C                   EVAL      Y2 = 3
     C                   EXSR      G62
     C                   EVAL      X9 = 922337203
     C                   EVAL      Y9 = 3
     C                   EXSR      G99
     C                   EVAL      X0 = 922337203
     C                   EVAL      Y9 = 3
     C                   EXSR      G09
     C                   EVAL      X9 = 922337203
     C                   EVAL      Y0 = 3
     C                   EXSR      G90
     C                   EVAL      PA = 922337203
     C                   EVAL      PB = 3
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * 922337204 / 3
     C                   EVAL      X0 = 922337204
     C                   EVAL      Y0 = 3
     C                   EXSR      G00
     C                   EVAL      X6 = 922337204
     C                   EVAL      Y2 = 3
     C                   EXSR      G62
     C                   EVAL      X9 = 922337204
     C                   EVAL      Y9 = 3
     C                   EXSR      G99
     C                   EVAL      X0 = 922337204
     C                   EVAL      Y9 = 3
     C                   EXSR      G09
     C                   EVAL      X9 = 922337204
     C                   EVAL      Y0 = 3
     C                   EXSR      G90
     C                   EVAL      PA = 922337204
     C                   EVAL      PB = 3
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * 999999999999999 / 999999999
     C                   EVAL      X0 = 999999999999999
     C                   EVAL      Y0 = 999999999
     C                   EXSR      G00
     C                   EVAL      X9 = 999999999999999
     C                   EVAL      Y9 = 999999999
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      X0 = 999999999999999
     C                   EVAL      Y9 = 999999999
     C                   EXSR      G09
     C                   EVAL      X9 = 999999999999999
     C                   EVAL      Y0 = 999999999
     C                   EXSR      G90
      * 999999999999999 / 3
     C                   EVAL      X0 = 999999999999999
     C                   EVAL      Y0 = 3
     C                   EXSR      G00
     C                   EVAL      X9 = 999999999999999
     C                   EVAL      Y9 = 3
     C                   EXSR      G99
     C                   EVAL      X0 = 999999999999999
     C                   EVAL      Y9 = 3
     C                   EXSR      G09
     C                   EVAL      X9 = 999999999999999
     C                   EVAL      Y0 = 3
     C                   EXSR      G90
      * -999999999999999 / 7
     C                   EVAL      X0 = -999999999999999
     C                   EVAL      Y0 = 7
     C                   EXSR      G00
     C                   EVAL      X9 = -999999999999999
     C                   EVAL      Y9 = 7
     C                   EXSR      G99
     C                   EVAL      X0 = -999999999999999
     C                   EVAL      Y9 = 7
     C                   EXSR      G09
     C                   EVAL      X9 = -999999999999999
     C                   EVAL      Y0 = 7
     C                   EXSR      G90
      * 123456789012345 / -98765
     C                   EVAL      X0 = 123456789012345
     C                   EVAL      Y0 = -98765
     C                   EXSR      G00
     C                   EVAL      X9 = 123456789012345
     C                   EVAL      Y9 = -98765
     C                   EXSR      G99
     C                   EVAL      X0 = 123456789012345
     C                   EVAL      Y9 = -98765
     C                   EXSR      G09
     C                   EVAL      X9 = 123456789012345
     C                   EVAL      Y0 = -98765
     C                   EXSR      G90
      * 9223372036854 / 1000
     C                   EVAL      X0 = 9223372036854
     C                   EVAL      Y0 = 1000
     C                   EXSR      G00
     C                   EVAL      X9 = 9223372036854
     C                   EVAL      Y9 = 1000
     C                   EXSR      G99
     C                   EVAL      X0 = 9223372036854
     C                   EVAL      Y9 = 1000
     C                   EXSR      G09
     C                   EVAL      X9 = 9223372036854
     C                   EVAL      Y0 = 1000
     C                   EXSR      G90
      * 9223372036.854775 / 7
     C                   EVAL      X6 = 9223372036.854775
     C                   EVAL      Y2 = 7
     C                   EXSR      G62
     C                   EVAL      X9 = 9223372036.854775
     C                   EVAL      Y9 = 7
     C                   EXSR      G99
     C                   EVAL      X9 = 9223372036.854775
     C                   EVAL      Y0 = 7
     C                   EXSR      G90
      * -0.000000001 / 0.000000003
     C                   EVAL      X9 = -0.000000001
     C                   EVAL      Y9 = 0.000000003
     C                   EXSR      G99
     C                   EXSR      GDS
      * 0.000000005 / 0.000000009
     C                   EVAL      X9 = 0.000000005
     C                   EVAL      Y9 = 0.000000009
     C                   EXSR      G99
     C                   EXSR      GDS
      * 9999999999999999.999999999 / 0.000000007
      * 1234567890123456.123456789 / -3.000000001
     C                   EVAL      X9 = 1234567890123456.123456789
     C                   EVAL      Y9 = -3.000000001
     C                   EXSR      G99
      * 1 / 0.000000001
     C                   EVAL      X9 = 1
     C                   EVAL      Y9 = 0.000000001
     C                   EXSR      G99
     C                   EVAL      X0 = 1
     C                   EVAL      Y9 = 0.000000001
     C                   EXSR      G09
      * -0.123456789 / 987654321.123456789
     C                   EVAL      X9 = -0.123456789
     C                   EVAL      Y9 = 987654321.123456789
     C                   EXSR      G99
     C                   EXSR      GDS
      * 5 / 9876543210
     C                   EVAL      X0 = 5
     C                   EVAL      Y0 = 9876543210
     C                   EXSR      G00
     C                   EVAL      X9 = 5
     C                   EVAL      Y9 = 9876543210
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      X0 = 5
     C                   EVAL      Y9 = 9876543210
     C                   EXSR      G09
     C                   EVAL      X9 = 5
     C                   EVAL      Y0 = 9876543210
     C                   EXSR      G90
     C                   EVAL      PA = 5
     C                   EVAL      PB = 9876543210
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * -123456789012 / 98765432109
     C                   EVAL      X0 = -123456789012
     C                   EVAL      Y0 = 98765432109
     C                   EXSR      G00
     C                   EVAL      X9 = -123456789012
     C                   EVAL      Y9 = 98765432109
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      X0 = -123456789012
     C                   EVAL      Y9 = 98765432109
     C                   EXSR      G09
     C                   EVAL      X9 = -123456789012
     C                   EVAL      Y0 = 98765432109
     C                   EXSR      G90
      * 7.5 / 9223372036
     C                   EVAL      X9 = 7.5
     C                   EVAL      Y9 = 9223372036
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      X9 = 7.5
     C                   EVAL      Y0 = 9223372036
     C                   EXSR      G90
     C                   EVAL      PA = 7.5
     C                   EVAL      PB = 9223372036
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * 7.5 / 9223372037
     C                   EVAL      X9 = 7.5
     C                   EVAL      Y9 = 9223372037
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      X9 = 7.5
     C                   EVAL      Y0 = 9223372037
     C                   EXSR      G90
     C                   EVAL      PA = 7.5
     C                   EVAL      PB = 9223372037
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * 1 / 999999999999999999
     C                   EVAL      X0 = 1
     C                   EVAL      Y0 = 999999999999999999
     C                   EXSR      G00
     C                   EVAL      X9 = 1
     C                   EVAL      Y0 = 999999999999999999
     C                   EXSR      G90
      * -999999999999999 / -123456789012345678
     C                   EVAL      X0 = -999999999999999
     C                   EVAL      Y0 = -123456789012345678
     C                   EXSR      G00
     C                   EVAL      X9 = -999999999999999
     C                   EVAL      Y0 = -123456789012345678
     C                   EXSR      G90
      * -0.5 / 3000000000
     C                   EVAL      X9 = -0.5
     C                   EVAL      Y9 = 3000000000
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      X9 = -0.5
     C                   EVAL      Y0 = 3000000000
     C                   EXSR      G90
     C                   EVAL      PA = -0.5
     C                   EVAL      PB = 3000000000
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * 5000000000 / 9300000000
     C                   EVAL      X0 = 5000000000
     C                   EVAL      Y0 = 9300000000
     C                   EXSR      G00
     C                   EVAL      X9 = 5000000000
     C                   EVAL      Y9 = 9300000000
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      X0 = 5000000000
     C                   EVAL      Y9 = 9300000000
     C                   EXSR      G09
     C                   EVAL      X9 = 5000000000
     C                   EVAL      Y0 = 9300000000
     C                   EXSR      G90
     C                   EVAL      PA = 5000000000
     C                   EVAL      PB = 9300000000
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
      * -6000000000 / 9300000001
     C                   EVAL      X0 = -6000000000
     C                   EVAL      Y0 = 9300000001
     C                   EXSR      G00
     C                   EVAL      X9 = -6000000000
     C                   EVAL      Y9 = 9300000001
     C                   EXSR      G99
     C                   EXSR      GDS
     C                   EVAL      X0 = -6000000000
     C                   EVAL      Y9 = 9300000001
     C                   EXSR      G09
     C                   EVAL      X9 = -6000000000
     C                   EVAL      Y0 = 9300000001
     C                   EXSR      G90
     C                   EVAL      PA = -6000000000
     C                   EVAL      PB = 9300000001
     C                   EVAL      L = PDIV(PA:PB)
     C     L             DSPLY
     C                   SETON                                        LR
      * X0 DIV Y0 into T0 to T9 (0 to 9 decimals), truncated, then rounded
      * (H), then with MVR into R0, R3, R9; one line each.
     C     G00           BEGSR
     C     X0            DIV       Y0            T0
     C     X0            DIV       Y0            T1
     C     X0            DIV       Y0            T2
     C     X0            DIV       Y0            T3
     C     X0            DIV       Y0            T4
     C     X0            DIV       Y0            T5
     C     X0            DIV       Y0            T6
     C     X0            DIV       Y0            T7
     C     X0            DIV       Y0            T8
     C     X0            DIV       Y0            T9
     C                   EXSR      SHOWT
     C     X0            DIV(H)    Y0            T0
     C     X0            DIV(H)    Y0            T1
     C     X0            DIV(H)    Y0            T2
     C     X0            DIV(H)    Y0            T3
     C     X0            DIV(H)    Y0            T4
     C     X0            DIV(H)    Y0            T5
     C     X0            DIV(H)    Y0            T6
     C     X0            DIV(H)    Y0            T7
     C     X0            DIV(H)    Y0            T8
     C     X0            DIV(H)    Y0            T9
     C                   EXSR      SHOWT
     C     X0            DIV       Y0            T2
     C                   MVR                     R0
     C     X0            DIV       Y0            T0
     C                   MVR                     R3
     C     X0            DIV       Y0            T7
     C                   MVR                     R9
     C                   EVAL      L = %CHAR(T2) + ' ' + %CHAR(R0) + ' ' +
     C                             %CHAR(T0) + ' ' + %CHAR(R3) + ' ' +
     C                             %CHAR(T7) + ' ' + %CHAR(R9)
     C     L             DSPLY
     C                   ENDSR
      * X6 DIV Y2 into T0 to T9 (0 to 9 decimals), truncated, then rounded
      * (H), then with MVR into R0, R3, R9; one line each.
     C     G62           BEGSR
     C     X6            DIV       Y2            T0
     C     X6            DIV       Y2            T1
     C     X6            DIV       Y2            T2
     C     X6            DIV       Y2            T3
     C     X6            DIV       Y2            T4
     C     X6            DIV       Y2            T5
     C     X6            DIV       Y2            T6
     C     X6            DIV       Y2            T7
     C     X6            DIV       Y2            T8
     C     X6            DIV       Y2            T9
     C                   EXSR      SHOWT
     C     X6            DIV(H)    Y2            T0
     C     X6            DIV(H)    Y2            T1
     C     X6            DIV(H)    Y2            T2
     C     X6            DIV(H)    Y2            T3
     C     X6            DIV(H)    Y2            T4
     C     X6            DIV(H)    Y2            T5
     C     X6            DIV(H)    Y2            T6
     C     X6            DIV(H)    Y2            T7
     C     X6            DIV(H)    Y2            T8
     C     X6            DIV(H)    Y2            T9
     C                   EXSR      SHOWT
     C     X6            DIV       Y2            T2
     C                   MVR                     R0
     C     X6            DIV       Y2            T0
     C                   MVR                     R3
     C     X6            DIV       Y2            T7
     C                   MVR                     R9
     C                   EVAL      L = %CHAR(T2) + ' ' + %CHAR(R0) + ' ' +
     C                             %CHAR(T0) + ' ' + %CHAR(R3) + ' ' +
     C                             %CHAR(T7) + ' ' + %CHAR(R9)
     C     L             DSPLY
     C                   ENDSR
      * X9 DIV Y9 into T0 to T9 (0 to 9 decimals), truncated, then rounded
      * (H), then with MVR into R0, R3, R9; one line each.
     C     G99           BEGSR
     C     X9            DIV       Y9            T0
     C     X9            DIV       Y9            T1
     C     X9            DIV       Y9            T2
     C     X9            DIV       Y9            T3
     C     X9            DIV       Y9            T4
     C     X9            DIV       Y9            T5
     C     X9            DIV       Y9            T6
     C     X9            DIV       Y9            T7
     C     X9            DIV       Y9            T8
     C     X9            DIV       Y9            T9
     C                   EXSR      SHOWT
     C     X9            DIV(H)    Y9            T0
     C     X9            DIV(H)    Y9            T1
     C     X9            DIV(H)    Y9            T2
     C     X9            DIV(H)    Y9            T3
     C     X9            DIV(H)    Y9            T4
     C     X9            DIV(H)    Y9            T5
     C     X9            DIV(H)    Y9            T6
     C     X9            DIV(H)    Y9            T7
     C     X9            DIV(H)    Y9            T8
     C     X9            DIV(H)    Y9            T9
     C                   EXSR      SHOWT
     C     X9            DIV       Y9            T2
     C                   MVR                     R0
     C     X9            DIV       Y9            T0
     C                   MVR                     R3
     C     X9            DIV       Y9            T7
     C                   MVR                     R9
     C                   EVAL      L = %CHAR(T2) + ' ' + %CHAR(R0) + ' ' +
     C                             %CHAR(T0) + ' ' + %CHAR(R3) + ' ' +
     C                             %CHAR(T7) + ' ' + %CHAR(R9)
     C     L             DSPLY
     C                   ENDSR
      * X0 DIV Y9 into T0 to T9 (0 to 9 decimals), truncated, then rounded
      * (H), then with MVR into R0, R3, R9; one line each.
     C     G09           BEGSR
     C     X0            DIV       Y9            T0
     C     X0            DIV       Y9            T1
     C     X0            DIV       Y9            T2
     C     X0            DIV       Y9            T3
     C     X0            DIV       Y9            T4
     C     X0            DIV       Y9            T5
     C     X0            DIV       Y9            T6
     C     X0            DIV       Y9            T7
     C     X0            DIV       Y9            T8
     C     X0            DIV       Y9            T9
     C                   EXSR      SHOWT
     C     X0            DIV(H)    Y9            T0
     C     X0            DIV(H)    Y9            T1
     C     X0            DIV(H)    Y9            T2
     C     X0            DIV(H)    Y9            T3
     C     X0            DIV(H)    Y9            T4
     C     X0            DIV(H)    Y9            T5
     C     X0            DIV(H)    Y9            T6
     C     X0            DIV(H)    Y9            T7
     C     X0            DIV(H)    Y9            T8
     C     X0            DIV(H)    Y9            T9
     C                   EXSR      SHOWT
     C     X0            DIV       Y9            T2
     C                   MVR                     R0
     C     X0            DIV       Y9            T0
     C                   MVR                     R3
     C     X0            DIV       Y9            T7
     C                   MVR                     R9
     C                   EVAL      L = %CHAR(T2) + ' ' + %CHAR(R0) + ' ' +
     C                             %CHAR(T0) + ' ' + %CHAR(R3) + ' ' +
     C                             %CHAR(T7) + ' ' + %CHAR(R9)
     C     L             DSPLY
     C                   ENDSR
      * X9 DIV Y0 into T0 to T9 (0 to 9 decimals), truncated, then rounded
      * (H), then with MVR into R0, R3, R9; one line each.
     C     G90           BEGSR
     C     X9            DIV       Y0            T0
     C     X9            DIV       Y0            T1
     C     X9            DIV       Y0            T2
     C     X9            DIV       Y0            T3
     C     X9            DIV       Y0            T4
     C     X9            DIV       Y0            T5
     C     X9            DIV       Y0            T6
     C     X9            DIV       Y0            T7
     C     X9            DIV       Y0            T8
     C     X9            DIV       Y0            T9
     C                   EXSR      SHOWT
     C     X9            DIV(H)    Y0            T0
     C     X9            DIV(H)    Y0            T1
     C     X9            DIV(H)    Y0            T2
     C     X9            DIV(H)    Y0            T3
     C     X9            DIV(H)    Y0            T4
     C     X9            DIV(H)    Y0            T5
     C     X9            DIV(H)    Y0            T6
     C     X9            DIV(H)    Y0            T7
     C     X9            DIV(H)    Y0            T8
     C     X9            DIV(H)    Y0            T9
     C                   EXSR      SHOWT
     C     X9            DIV       Y0            T2
     C                   MVR                     R0
     C     X9            DIV       Y0            T0
     C                   MVR                     R3
     C     X9            DIV       Y0            T7
     C                   MVR                     R9
     C                   EVAL      L = %CHAR(T2) + ' ' + %CHAR(R0) + ' ' +
     C                             %CHAR(T0) + ' ' + %CHAR(R3) + ' ' +
     C                             %CHAR(T7) + ' ' + %CHAR(R9)
     C     L             DSPLY
     C                   ENDSR
      * T0 to T9 on one line.
     C     SHOWT         BEGSR
     C                   EVAL      L = %CHAR(T0) + ' ' + %CHAR(T1) + ' ' +
     C                             %CHAR(T2) + ' ' + %CHAR(T3) + ' ' +
     C                             %CHAR(T4) + ' ' + %CHAR(T5) + ' ' +
     C                             %CHAR(T6) + ' ' + %CHAR(T7) + ' ' +
     C                             %CHAR(T8) + ' ' + %CHAR(T9)
     C     L             DSPLY
     C                   ENDSR
      * Small targets: zoned S2 (7S 2), packed P3 (9P 3), zoned Z0 (5S 0),
      * integer II (10I 0); MVR into zoned RS (9S 4) and integer RI.
     C     GSMALL        BEGSR
     C     X6            DIV       Y2            S2
     C     X6            DIV       Y2            P3
     C     X6            DIV       Y2            Z0
     C     X6            DIV       Y2            II
     C                   EVAL      L = %CHAR(S2) + ' ' + %CHAR(P3) + ' ' +
     C                             %CHAR(Z0) + ' ' + %CHAR(II)
     C     L             DSPLY
     C     X6            DIV(H)    Y2            S2
     C     X6            DIV(H)    Y2            P3
     C     X6            DIV(H)    Y2            Z0
     C     X6            DIV(H)    Y2            II
     C                   EVAL      L = %CHAR(S2) + ' ' + %CHAR(P3) + ' ' +
     C                             %CHAR(Z0) + ' ' + %CHAR(II)
     C     L             DSPLY
     C     X6            DIV       Y2            P3
     C                   MVR                     RS
     C     X6            DIV       Y2            II
     C                   MVR                     RI
     C                   EVAL      L = %CHAR(P3) + ' ' + %CHAR(RS) + ' ' +
     C                             %CHAR(II) + ' ' + %CHAR(RI)
     C     L             DSPLY
     C                   ENDSR
      * Targets of 18 digits (in a Java long): M0 (18S 0), M4 (18P 4),
      * M9 (18P 9), from X6 / Y2; truncated,
      * then rounded (H), then M9 with MVR into M0.
     C     GMED          BEGSR
     C     X6            DIV       Y2            M0
     C     X6            DIV       Y2            M4
     C     X6            DIV       Y2            M9
     C                   EVAL      L = %CHAR(M0) + ' ' + %CHAR(M4) + ' ' +
     C                             %CHAR(M9)
     C     L             DSPLY
     C     X6            DIV(H)    Y2            M0
     C     X6            DIV(H)    Y2            M4
     C     X6            DIV(H)    Y2            M9
     C                   EVAL      L = %CHAR(M0) + ' ' + %CHAR(M4) + ' ' +
     C                             %CHAR(M9)
     C     L             DSPLY
     C     X6            DIV       Y2            M9
     C                   MVR                     M0
     C                   EVAL      L = %CHAR(M9) + ' ' + %CHAR(M0)
     C     L             DSPLY
     C                   ENDSR
      * Fields of data structures, F4 (13P 4) and QD.F (20P 6): truncated,
      * then rounded (H).
     C     GDS           BEGSR
     C     X9            DIV       Y9            F4
     C     X9            DIV       Y9            QD.F
     C                   EVAL      L = %CHAR(F4) + ' ' + %CHAR(QD.F)
     C     L             DSPLY
     C     X9            DIV(H)    Y9            F4
     C     X9            DIV(H)    Y9            QD.F
     C                   EVAL      L = %CHAR(F4) + ' ' + %CHAR(QD.F)
     C     L             DSPLY
     C                   ENDSR
      * PDIV: DIV and MVR into numbers of the procedure, Q (25P 7) and R
      * (25P 9), and DIV(H) into QH (25P 2); the three as text.
     PPDIV             B
     DPDIV             PI            80    VARYING
     DpA                             15P 5 VALUE
     DpB                             15P 5 VALUE
     DQ                S             25P 7
     DR                S             25P 9
     DQH               S             25P 2
     C     pA            DIV       pB            Q
     C                   MVR                     R
     C     pA            DIV(H)    pB            QH
     C                   RETURN    %CHAR(Q) + ' ' + %CHAR(R) + ' ' +
     C                             %CHAR(QH)
     PPDIV             E
