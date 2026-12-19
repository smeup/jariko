      * MOVE and MOVEL of negative numbers (issue #880), natively: the
      * digits move without sign, and the result takes the sign of the
      * source when its rightmost digit is moved (MOVE always, MOVEL when
      * the source is as long as the target), the sign the target had
      * otherwise; into characters a negative number moves in zoned form,
      * the sign in its last character. Run by NativeRuntimeTest, which
      * expects the same output on both runtimes:
      * -905 -50987 -12 -4305 [ab0N], then -910 -100987 -12 -4310 [ab1I].
      * RPG notes: fixed format, D = declarations (DS1: data structure,
      * ZF a zoned field of 6 digits, CF 4 characters; S = standalone
      * variable, length and decimals), C = code. MOVE copies the source
      * over the rightmost positions of the target, MOVEL over the
      * leftmost; EVAL = assignment; %CHAR = number as text; DO = counted
      * loop; DSPLY = the output; SETON LR = end of program.
     DDS1              DS
     D ZF                             6S 0
     D CF                             4A
     DNEG              S              2  0
     DSIX              S              6  0
     DT3               S              6  0
     DBIG              S              6  0
     DSMALL            S              2  0
     DK                S              3  0
     DR                S             50
     C     1             DO        2             K
     C                   EVAL      NEG = -5 * K
     C                   EVAL      SIX = 987
     C                   EVAL      T3 = -987
     C                   EVAL      BIG = -123456
     C                   EVAL      SMALL = 7
     C                   EVAL      ZF = 4321
     C                   EVAL      CF = 'abcd'
      * MOVE: sign of the source; MOVEL of a shorter source: the target's
     C                   MOVE      NEG           SIX
     C                   MOVEL     NEG           T3
      * MOVEL of a source as long as the target: sign of the source
     C                   MOVEL     BIG           SMALL
      * into a zoned field and into characters of a data structure
     C                   MOVE      NEG           ZF
     C                   MOVE      NEG           CF
     C                   EVAL      R = %CHAR(SIX) + ' ' + %CHAR(T3) + ' ' +
     C                             %CHAR(SMALL) + ' ' + %CHAR(ZF) +
     C                             ' [' + CF + ']'
     C     R             DSPLY
     C                   ENDDO
     C                   SETON                                        LR
