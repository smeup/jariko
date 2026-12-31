      * IBMI1039: *ZEROS and *ALL'x' assigned to a whole data structure
      * fill all its bytes. Run by Ibmi1039Test; the expected lines are the
      * output on IBM i V7R5 (docs/ibmi-proof/IBMI1039.rpgle).
      * 
      * RPG notes: fixed format; D = declarations (DS = data structure, its
      * subfields follow; S = standalone variable); C = code. *ALL'ab' =
      * ababab..; OVERLAY = a subfield on the bytes of another one; OCCURS =
      * the structure has more copies, OCCUR picks the current one; DIM = an
      * array of structures; MOVE/MOVEL = copy to the right/left end, (P)
      * pads with blanks. EVAL R = tag + value and DSPLY R print the lines
      * the test asserts on. SETON LR = end of program.
     DDS2              DS
     D F1                             3
     D F2                             2
     DDS3              DS
     D G1                             2
     D G2                             3  0
     DDSM              DS
     D MA                             2
     D MZ                             3S 0
     D MP                             3P 0
     D MI                             5I 0
     D MU                             5U 0
     D MN                             1N
     DDSO              DS
     D OA                             6
     D OB                             3    OVERLAY(OA)
     D ON                             3S 0 OVERLAY(OA:4)
     DDSG              DS
     D GA                      3      4
     D GB                      7      8
     DDSV              DS
     D VA                             3    VARYING
     D VB                             2
     DDSC              DS                  OCCURS(2)
     D CA                             3
     DDSD              DS                  DIM(3) QUALIFIED
     D A                              2
     D B                              2
     DR                S             50    VARYING
      * Character structure of 5 bytes, set to zzzzz and then filled by
      * each operation: every byte gets the constant.
     C                   EVAL      DS2 = 'zzzzz'
     C                   EVAL      DS2 = *ZEROS
     C                   EVAL      R = 'EV-Z [' + DS2 + ']'
     C     R             DSPLY
     C                   EVAL      DS2 = 'zzzzz'
     C                   MOVE      *ZEROS        DS2
     C                   EVAL      R = 'MR-Z [' + DS2 + ']'
     C     R             DSPLY
     C                   EVAL      DS2 = 'zzzzz'
     C                   MOVE(P)   *ZEROS        DS2
     C                   EVAL      R = 'MRP-Z [' + DS2 + ']'
     C     R             DSPLY
     C                   EVAL      DS2 = 'zzzzz'
     C                   MOVEL     *ZEROS        DS2
     C                   EVAL      R = 'ML-Z [' + DS2 + ']'
     C     R             DSPLY
     C                   EVAL      DS2 = 'zzzzz'
     C                   MOVEL(P)  *ZEROS        DS2
     C                   EVAL      R = 'MLP-Z [' + DS2 + ']'
     C     R             DSPLY
     C                   EVAL      DS2 = 'zzzzz'
     C                   EVAL      DS2 = *ALL'7'
     C                   EVAL      R = 'EV-A7 [' + DS2 + ']'
     C     R             DSPLY
     C                   EVAL      DS2 = 'zzzzz'
     C                   MOVE      *ALL'7'       DS2
     C                   EVAL      R = 'MR-A7 [' + DS2 + ']'
     C     R             DSPLY
     C                   EVAL      DS2 = 'zzzzz'
     C                   MOVE(P)   *ALL'7'       DS2
     C                   EVAL      R = 'MRP-A7 [' + DS2 + ']'
     C     R             DSPLY
     C                   EVAL      DS2 = 'zzzzz'
     C                   MOVEL     *ALL'7'       DS2
     C                   EVAL      R = 'ML-A7 [' + DS2 + ']'
     C     R             DSPLY
     C                   EVAL      DS2 = 'zzzzz'
     C                   MOVEL(P)  *ALL'7'       DS2
     C                   EVAL      R = 'MLP-A7 [' + DS2 + ']'
     C     R             DSPLY
     C                   EVAL      DS2 = 'zzzzz'
     C                   EVAL      DS2 = *ALL'ab'
     C                   EVAL      R = 'EV-AB [' + DS2 + ']'
     C     R             DSPLY
     C                   EVAL      DS2 = 'zzzzz'
     C                   MOVE      *ALL'ab'      DS2
     C                   EVAL      R = 'MR-AB [' + DS2 + ']'
     C     R             DSPLY
     C                   EVAL      DS2 = 'zzzzz'
     C                   MOVE(P)   *ALL'ab'      DS2
     C                   EVAL      R = 'MRP-AB [' + DS2 + ']'
     C     R             DSPLY
     C                   EVAL      DS2 = 'zzzzz'
     C                   MOVEL     *ALL'ab'      DS2
     C                   EVAL      R = 'ML-AB [' + DS2 + ']'
     C     R             DSPLY
     C                   EVAL      DS2 = 'zzzzz'
     C                   MOVEL(P)  *ALL'ab'      DS2
     C                   EVAL      R = 'MLP-AB [' + DS2 + ']'
     C     R             DSPLY
     C                   EVAL      DS2 = 'zzzzz'
     C                   EVAL      DS2 = *ON
     C                   EVAL      R = 'EV-ON [' + DS2 + ']'
     C     R             DSPLY
     C                   EVAL      DS2 = 'zzzzz'
     C                   MOVE      *ON           DS2
     C                   EVAL      R = 'MR-ON [' + DS2 + ']'
     C     R             DSPLY
     C                   EVAL      DS2 = 'zzzzz'
     C                   MOVE(P)   *ON           DS2
     C                   EVAL      R = 'MRP-ON [' + DS2 + ']'
     C     R             DSPLY
     C                   EVAL      DS2 = 'zzzzz'
     C                   MOVEL     *ON           DS2
     C                   EVAL      R = 'ML-ON [' + DS2 + ']'
     C     R             DSPLY
     C                   EVAL      DS2 = 'zzzzz'
     C                   MOVEL(P)  *ON           DS2
     C                   EVAL      R = 'MLP-ON [' + DS2 + ']'
     C     R             DSPLY
     C                   EVAL      DS2 = 'zzzzz'
     C                   EVAL      DS2 = *OFF
     C                   EVAL      R = 'EV-OF [' + DS2 + ']'
     C     R             DSPLY
     C                   EVAL      DS2 = 'zzzzz'
     C                   MOVE      *OFF          DS2
     C                   EVAL      R = 'MR-OF [' + DS2 + ']'
     C     R             DSPLY
     C                   EVAL      DS2 = 'zzzzz'
     C                   MOVE(P)   *OFF          DS2
     C                   EVAL      R = 'MRP-OF [' + DS2 + ']'
     C     R             DSPLY
     C                   EVAL      DS2 = 'zzzzz'
     C                   MOVEL     *OFF          DS2
     C                   EVAL      R = 'ML-OF [' + DS2 + ']'
     C     R             DSPLY
     C                   EVAL      DS2 = 'zzzzz'
     C                   MOVEL(P)  *OFF          DS2
     C                   EVAL      R = 'MLP-OF [' + DS2 + ']'
     C     R             DSPLY
     C                   EVAL      DS2 = 'zzzzz'
     C                   EVAL      DS2 = *BLANKS
     C                   EVAL      R = 'EV-BL [' + DS2 + ']'
     C     R             DSPLY
     C                   EVAL      DS2 = 'zzzzz'
     C                   MOVE      *BLANKS       DS2
     C                   EVAL      R = 'MR-BL [' + DS2 + ']'
     C     R             DSPLY
     C                   EVAL      DS2 = 'zzzzz'
     C                   MOVE(P)   *BLANKS       DS2
     C                   EVAL      R = 'MRP-BL [' + DS2 + ']'
     C     R             DSPLY
     C                   EVAL      DS2 = 'zzzzz'
     C                   MOVEL     *BLANKS       DS2
     C                   EVAL      R = 'ML-BL [' + DS2 + ']'
     C     R             DSPLY
     C                   EVAL      DS2 = 'zzzzz'
     C                   MOVEL(P)  *BLANKS       DS2
     C                   EVAL      R = 'MLP-BL [' + DS2 + ']'
     C     R             DSPLY
      * The case of the issue: a zoned subfield filled with zeros or sevens
      * reads as a number: [00000], x00000, 0, [77777], 777.
     C                   EVAL      DS3 = *ZEROS
     C                   EVAL      R = 'I1 [' + %TRIM(DS3) + ']'
     C     R             DSPLY
     C                   EVAL      R = 'I2 [' + 'x' + DS3 + ']'
     C     R             DSPLY
     C                   EVAL      R = 'I3 [' + %CHAR(G2) + ']'
     C     R             DSPLY
     C                   EVAL      DS3 = *ALL'7'
     C                   EVAL      R = 'I4 [' + DS3 + ']'
     C     R             DSPLY
     C                   EVAL      R = 'I5 [' + %CHAR(G2) + ']'
     C     R             DSPLY
      * Zoned and indicator subfields of a mixed structure.
     C                   EVAL      DSM = *ZEROS
     C                   EVAL      R = 'MZ [' + %SUBST(DSM:1:5) + ']'
     C     R             DSPLY
     C                   EVAL      R = 'MZ-MZ [' + %CHAR(MZ) + ']'
     C     R             DSPLY
     C                   EVAL      R = 'MZ-MN [' + MN + ']'
     C     R             DSPLY
     C                   EVAL      DSM = *ALL'7'
     C                   EVAL      R = 'MA7 [' + %SUBST(DSM:1:5) + ']'
     C     R             DSPLY
     C                   EVAL      R = 'MA7-MZ [' + %CHAR(MZ) + ']'
     C     R             DSPLY
     C                   EVAL      DSM = *ALL'1'
     C                   EVAL      R = 'MA1 [' + %SUBST(DSM:1:5) + ']'
     C     R             DSPLY
     C                   EVAL      R = 'MA1-MZ [' + %CHAR(MZ) + ']'
     C     R             DSPLY
     C                   EVAL      R = 'MA1-MN [' + MN + ']'
     C     R             DSPLY
      * Overlay, gap between subfields, OCCURS (only the current copy
      * changes: CA of copy 2 keeps qqq) and DIM (only element 2 changes).
     C                   EVAL      DSO = *ZEROS
     C                   EVAL      R = 'OZ [' + DSO + ']'
     C     R             DSPLY
     C                   EVAL      R = 'OZ-OB [' + OB + ']'
     C     R             DSPLY
     C                   EVAL      DSG = *ZEROS
     C                   EVAL      R = 'GZ [' + DSG + ']'
     C     R             DSPLY
     C                   EVAL      R = 'GZ-GB [' + GB + ']'
     C     R             DSPLY
     C     2             OCCUR     DSC
     C                   EVAL      CA = 'qqq'
     C     1             OCCUR     DSC
     C                   EVAL      DSC = *ZEROS
     C                   EVAL      R = 'CZ-1 [' + CA + ']'
     C     R             DSPLY
     C     2             OCCUR     DSC
     C                   EVAL      R = 'CZ-2 [' + CA + ']'
     C     R             DSPLY
     C                   EVAL      DSD(1) = 'qqqq'
     C                   EVAL      DSD(3) = 'qqqq'
     C                   EVAL      DSD(2) = *ZEROS
     C                   EVAL      R = 'DZ [' + DSD(1) + DSD(2) + DSD(3) + ']'
     C     R             DSPLY
     C                   EVAL      DSO = *ALL'abc'
     C                   EVAL      R = 'OAB [' + DSO + ']'
     C     R             DSPLY
     C                   EVAL      R = 'OAB-OB [' + OB + ']'
     C     R             DSPLY
     C                   EVAL      DSG = *ALL'abc'
     C                   EVAL      R = 'GAB [' + DSG + ']'
     C     R             DSPLY
     C                   EVAL      R = 'GAB-GB [' + GB + ']'
     C     R             DSPLY
     C     2             OCCUR     DSC
     C                   EVAL      CA = 'qqq'
     C     1             OCCUR     DSC
     C                   EVAL      DSC = *ALL'abc'
     C                   EVAL      R = 'CAB-1 [' + CA + ']'
     C     R             DSPLY
     C     2             OCCUR     DSC
     C                   EVAL      R = 'CAB-2 [' + CA + ']'
     C     R             DSPLY
     C                   EVAL      DSD(1) = 'qqqq'
     C                   EVAL      DSD(3) = 'qqqq'
     C                   EVAL      DSD(2) = *ALL'abc'
     C                   EVAL      R = 'DAB [' + DSD(1) + DSD(2) + DSD(3) + ']'
     C     R             DSPLY
      * Structure with a varying subfield: the subfield after it is filled.
     C                   EVAL      DSV = *ZEROS
     C                   EVAL      R = 'VZ-VB [' + VB + ']'
     C     R             DSPLY
     C                   EVAL      DSV = *ALL'ab'
     C                   EVAL      R = 'VAB-VB [' + VB + ']'
     C     R             DSPLY
     C                   SETON                                        LR
