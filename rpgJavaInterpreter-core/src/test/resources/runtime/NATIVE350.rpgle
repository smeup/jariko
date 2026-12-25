      * NATIVE350: an array field of a data structure passed by
      * reference, run by NativeRuntimeTest.arrayFieldParameter,
      * which expects the same output on both runtimes and the
      * calls running natively. The procedure gets a copy of the
      * field; at the end of the call the copy goes back into the
      * data structure only when the procedure changed it (issue
      * #957), as the copy differs from the field as it was at the
      * call: always for a parameter of another type (PDBL: 5 2, the
      * elements have other decimals), so a change the procedure made
      * directly to the field, through its name in the program, is
      * kept only when the parameter has the type of the field and
      * the procedure left it alone (PDIR).
      *
      * RPG notes: see NATIVE347. DS = data structure, its fields below it
      * (DH, DF and DT, one after the other in its storage; S = zoned;
      * DM: positions 4 to 6, the storage of DF(1)).
     DDS               DS
     D DH                             3
     D DF                             3S 0 DIM(3)
     D DT                             3
     D DM                      4      6S 0
     DR                S            100    VARYING
     DX                S              5  0
     DPDBL             PR
     DpA                              5  2 DIM(3)
     DPDIR             PR
     DpA                              3S 0 DIM(3)
     DPBOTH            PR
     DpA                              3S 0 DIM(3)
     DPDM              PR             5  0
     DpA                              3S 0 DIM(3)
     C                   EVAL      DH = 'ABC'
     C                   EVAL      DF(1) = 1
     C                   EVAL      DF(2) = 2
     C                   EVAL      DF(3) = 3
     C                   EVAL      DT = 'XYZ'
      * PDBL doubles its copy: DF comes back 2 4 6, DH and DT
      * unchanged (ABC002004006XYZ)
     C                   CALLP     PDBL(DF)
     C                   EVAL      R = DH + %CHAR(DF(1)) + ' ' + %CHAR(DF(3))
     C                   EVAL      R = R + ' ' + DT
     C     R             DSPLY
      * PDIR writes DF(1) = 50 by its name and leaves its copy:
      * the 50 is kept (50 4 6)
     C                   CALLP     PDIR(DF)
     C                   EVAL      R = %CHAR(DF(1)) + ' ' + %CHAR(DF(2))
     C                   EVAL      R = R + ' ' + %CHAR(DF(3))
     C     R             DSPLY
      * PBOTH writes DF(1) = 70 by its name, then changes its copy
      * (still 50 4 6) to 50 4 9: the copy comes back over the 70
     C                   CALLP     PBOTH(DF)
     C                   EVAL      R = %CHAR(DF(1)) + ' ' + %CHAR(DF(2))
     C                   EVAL      R = R + ' ' + %CHAR(DF(3))
     C     R             DSPLY
      * PDM, in an expression, writes DM (the storage of DF(1)) =
      * 60 and leaves its copy: the 60 is kept (60 4 9)
     C                   EVAL      X = PDM(DF)
     C                   EVAL      R = %CHAR(DF(1)) + ' ' + %CHAR(DF(2))
     C                   EVAL      R = R + ' ' + %CHAR(DF(3))
     C     R             DSPLY
     C                   SETON                                        LR
      * PDBL: each element of pA doubled
     PPDBL             B
     DPDBL             PI
     DpA                              5  2 DIM(3)
     DK                S              5  0
     C                   FOR       K = 1 TO 3
     C                   EVAL      pA(K) = pA(K) * 2
     C                   ENDFOR
     PPDBL             E
      * PDIR: the first element of the field DF itself set to 50
     PPDIR             B
     DPDIR             PI
     DpA                              3S 0 DIM(3)
     C                   EVAL      DF(1) = 50
     PPDIR             E
      * PBOTH: DF(1) set to 70, then the third element of pA to 9
     PPBOTH            B
     DPBOTH            PI
     DpA                              3S 0 DIM(3)
     C                   EVAL      DF(1) = 70
     C                   EVAL      pA(3) = 9
     PPBOTH            E
      * PDM: DM, the first element of DF by another name, set to 60
     PPDM              B
     DPDM              PI             5  0
     DpA                              3S 0 DIM(3)
     C                   EVAL      DM = 60
     C                   RETURN    1
     PPDM              E
