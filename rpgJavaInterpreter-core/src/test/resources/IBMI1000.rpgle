      * IBMI1000: CLEAR of a data structure sets every subfield to the default
      * value of its type, in the order of declaration. Run by Ibmi1000Test;
      * the expected lines are the output on IBM i V7R5
      * (docs/ibmi-proof/IBMI1000B.rpgle).
      *
      * RPG notes: fixed format; D = declarations (DS = data structure, its
      * subfields follow; S = standalone variable); C = code. Types: A =
      * character, N = indicator, S = zoned, P = packed, I = integer, U =
      * unsigned, B = binary. OVERLAY = a subfield on the
      * bytes of another one; two numbers before the type = from/to
      * positions (the whole length of an array); OCCURS = the
      * structure has more copies, OCCUR picks the
      * current one; DIM = array. *ALL'x' fills the structure before CLEAR.
      * EVAL M = tag + value and DSPLY M print the lines the test asserts
      * on. SETON LR = end of program.
     D M               S             52A
     D DA              DS
     D AC                             3A
     D AF                             1N
     D AA                             1N   DIM(3)
     D AZ                             2S 0
     D D1              DS
     D O1                             8A
     D O1N                            4S 0 OVERLAY(O1:3)
     D O1A                            1A   DIM(4) OVERLAY(O1)
     D D2              DS
     D O2                             8A
     D O2N                            4S 0 OVERLAY(O2:3)
     D O2A                            2A   DIM(4) OVERLAY(O2)
     D D3              DS
     D O3                             8A
     D O3A                            2A   DIM(4) OVERLAY(O3)
     D O3N                            4S 0 OVERLAY(O3:3)
     D D4              DS
     D O4F                            1N
     D O4A                            1N   DIM(3)
     D O4C                     1      4A
     D D5              DS
     D O5C                            4A
     D O5F                            1N   OVERLAY(O5C:2)
     D D6              DS
     D O6N                            4S 0
     D O6F                            1N   OVERLAY(O6N:2)
     D D7              DS
     D O7C                            4A
     D O7F                            1N   OVERLAY(O7C:2)
     D O7N                            2S 0 OVERLAY(O7C:2)
     D D8              DS
     D O8X                            4A
     D O8F                            1N   DIM(4) OVERLAY(O8X)
     D O8A                            1A   DIM(4) OVERLAY(O8X)
     D D9              DS
     D O9A                            8A
     D O9F                            1N   OVERLAY(O9A:3)
     D O9B                            2A   DIM(4) OVERLAY(O9A)
     D DF              DS
     D OFX                            4A
     D OFN                            2S 0 DIM(2) OVERLAY(OFX)
     D OFA                            1A   DIM(4) OVERLAY(OFX)
     D DG              DS
     D OGV                            4A   VARYING
     D OGC                     1      6A
     D DH              DS
     D OHA                     1      2A
     D OHF                     5      5N
     D DI              DS
     D OIN                            2S 0
     D OIA                     3      6A   DIM(4)
     D OIT                     7      8A
     D DJ              DS
     D OJV                            4    VARYING
     D OJC                     1      6A
     D DK              DS
     D OKN                            4S 0
     D OKA                     1      4A   DIM(4)
     D DL              DS
     D OLC                            4A
     D OLF                     1      4N   DIM(4)
     D OLT                     5      6A
     D DN              DS
     D NP                             5P 2
     D NI                             5I 0
     D NU                             3U 0
     D NB                             4B 0
     D NG                             9B 2
     D NF                             1N
     D E2              DS                  OCCURS(2)
     D E2C                            2A
     D E2F                            1N
      * A01: indicators become 0, the zoned field 00
     C                   EVAL      DA = *ALL'x'
     C                   CLEAR                   DA
     C                   EVAL      M = 'A01 [' + DA + ']'
     C     M             DSPLY
      * D01: array over the first 4 bytes: zeros stay in 5-6
     C                   EVAL      D1 = *ALL'x'
     C                   CLEAR                   D1
     C                   EVAL      M = 'D01 [' + D1 + ']'
     C     M             DSPLY
      * D02: array over all 8 bytes: all blank
     C                   EVAL      D2 = *ALL'x'
     C                   CLEAR                   D2
     C                   EVAL      M = 'D02 [' + D2 + ']'
     C     M             DSPLY
      * D03: zoned declared last: its zeros stay
     C                   EVAL      D3 = *ALL'x'
     C                   CLEAR                   D3
     C                   EVAL      M = 'D03 [' + D3 + ']'
     C     M             DSPLY
      * D04: characters declared after indicators: blank
     C                   EVAL      D4 = *ALL'x'
     C                   CLEAR                   D4
     C                   EVAL      M = 'D04 [' + D4 + ']'
     C     M             DSPLY
      * D05: indicator declared last: 0 in byte 2
     C                   EVAL      D5 = *ALL'x'
     C                   CLEAR                   D5
     C                   EVAL      M = 'D05 [' + D5 + ']'
     C     M             DSPLY
      * D06: indicator over a zoned byte: 0000
     C                   EVAL      D6 = *ALL'x'
     C                   CLEAR                   D6
     C                   EVAL      M = 'D06 [' + D6 + ']'
     C     M             DSPLY
      * D07: indicator, then zoned over the same byte: zeros
     C                   EVAL      D7 = *ALL'x'
     C                   CLEAR                   D7
     C                   EVAL      M = 'D07 [' + D7 + ']'
     C     M             DSPLY
      * D08: character array over an indicator array: blank
     C                   EVAL      D8 = *ALL'x'
     C                   CLEAR                   D8
     C                   EVAL      M = 'D08 [' + D8 + ']'
     C     M             DSPLY
      * D09: character array over an indicator: blank
     C                   EVAL      D9 = *ALL'x'
     C                   CLEAR                   D9
     C                   EVAL      M = 'D09 [' + D9 + ']'
     C     M             DSPLY
      * D12: character array over a zoned array: blank
     C                   EVAL      DF = *ALL'x'
     C                   CLEAR                   DF
     C                   EVAL      M = 'D12 [' + DF + ']'
     C     M             DSPLY
      * D13: varying then characters: all blank
     C                   EVAL      DG = *ALL'x'
     C                   CLEAR                   DG
     C                   EVAL      M = 'D13 [' + DG + ']'
     C     M             DSPLY
      * D16: gap is blank, indicator in position 5 is 0
     C                   EVAL      DH = *ALL'x'
     C                   CLEAR                   DH
     C                   EVAL      M = 'D16 [' + DH + ']'
     C     M             DSPLY
      * D17: from/to array after a zoned field: 00 stays
     C                   EVAL      DI = *ALL'x'
     C                   CLEAR                   DI
     C                   EVAL      M = 'D17 [' + DI + ']'
     C     M             DSPLY
      * D18: VARYING with no type, then characters: blank
     C                   EVAL      DJ = *ALL'x'
     C                   CLEAR                   DJ
     C                   EVAL      M = 'D18 [' + DJ + ']'
     C     M             DSPLY
      * D19: from/to array over a zoned field: blank
     C                   EVAL      DK = *ALL'x'
     C                   CLEAR                   DK
     C                   EVAL      M = 'D19 [' + DK + ']'
     C     M             DSPLY
      * D20: from/to indicator array: 0000 then blanks
     C                   EVAL      DL = *ALL'x'
     C                   CLEAR                   DL
     C                   EVAL      M = 'D20 [' + DL + ']'
     C     M             DSPLY
      * N01: packed, integer, unsigned, binary: zero
     C                   CLEAR                   DN
     C                   EVAL      M = 'N01 [' + %CHAR(NP) + ']'
     C     M             DSPLY
     C                   EVAL      M = 'N02 [' + %CHAR(NI) + ']'
     C     M             DSPLY
     C                   EVAL      M = 'N03 [' + %CHAR(NU) + ']'
     C     M             DSPLY
     C                   EVAL      M = 'N04 [' + %CHAR(NB) + ']'
     C     M             DSPLY
     C                   EVAL      M = 'N05 [' + %CHAR(NG) + ']'
     C     M             DSPLY
     C                   EVAL      M = 'N06 [' + NF + ']'
     C     M             DSPLY
      * E05: multiple occurrence: only the current one
     C     1             OCCUR     E2
     C                   EVAL      E2C = 'zz'
     C                   EVAL      E2F = *ON
     C     2             OCCUR     E2
     C                   EVAL      E2C = 'zz'
     C                   EVAL      E2F = *ON
     C     1             OCCUR     E2
     C                   CLEAR                   E2
     C                   EVAL      M = 'E05 [' + E2C + E2F + ']'
     C     M             DSPLY
     C     2             OCCUR     E2
     C                   EVAL      M = 'E06 [' + E2C + E2F + ']'
     C     M             DSPLY
      * F03: CLEAR of one element of an indicator array
     C                   EVAL      AA(1) = *ON
     C                   EVAL      AA(2) = *ON
     C                   EVAL      AA(3) = *ON
     C                   CLEAR                   AA(2)
     C                   EVAL      M = 'F03 [' + AA(1) + AA(2) + AA(3) + ']'
     C     M             DSPLY
      * F02: CLEAR of the whole indicator array
     C                   CLEAR                   AA
     C                   EVAL      M = 'F02 [' + AA(1) + AA(2) + AA(3) + ']'
     C     M             DSPLY
     C                   SETON                                        LR
