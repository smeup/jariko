      * NATIVE376: data structure subfields passed by reference, run by
      * NativeRuntimeTest.subfieldArguments, which expects the same
      * output on both runtimes and checks which statements run on the
      * old runtime. The procedure gets a copy of the subfield; at the
      * end of the call the copy goes back into the data structure,
      * converted to the subfield, only when the procedure changed it
      * (issue #957), to the occurrence current at the call for a data
      * structure with OCCURS. A change the procedure makes directly to
      * the subfield, through its name in the program, is kept when the
      * copy did not change. Such calls (by CALLP and in expressions, in
      * the main program and inside a procedure) stay on the old runtime.
      *
      * RPG notes: see NATIVE372. DS = data structure, its subfields below
      * it (QUALIFIED: named DS.FIELD; OCCURS(2) = 2 occurrences, OCCUR =
      * which one the subfields name); S = zoned number.
     DD1               DS
     D FC                             6
     D FV                             8    VARYING
     D FN                             5S 2
     DQ1               DS                  QUALIFIED
     D QC                             4
     D QN                             5  0
     DO1               DS                  OCCURS(2)
     D OC                             5  0
     DX                S              5  0
     DR                S            100    VARYING
     DPSTR             PR
     DpS                              6
     DPVAR             PR
     DpV                              8    VARYING
     DPNUM             PR
     DpN                              5  2
     DPOCC             PR
     DpN                              5  0
     DPDIR             PR
     DpS                              6
     DPBOTH            PR
     DpS                              6
     DPNEXT            PR             5  0
     DpN                              5  0
     DPIN              PR
      * CALLP: FC 'abc' -> 'new', FV 'xy' -> 'xyz' (length 3), FN
      * 1.25 -> 2.50 (the copy is 5 2 as FN)
     C                   EVAL      FC = 'abc'
     C                   EVAL      FV = 'xy'
     C                   EVAL      FN = 1.25
     C                   CALLP     PSTR(FC)
     C                   CALLP     PVAR(FV)
     C                   CALLP     PNUM(FN)
     C                   EVAL      R = FC + '|' + FV + '|' + %CHAR(%LEN(FV))
     C                   EVAL      R = R + '|' + %CHAR(FN)
     C     R             DSPLY
      * Qualified: Q1.QC 'ab' -> 'new' (cut to 4), Q1.QN 10 -> 11
     C                   EVAL      Q1.QC = 'ab'
     C                   EVAL      Q1.QN = 10
     C                   CALLP     PSTR(Q1.QC)
     C                   CALLP     POCC(Q1.QN)
     C                   EVAL      R = Q1.QC + '|' + %CHAR(Q1.QN)
     C     R             DSPLY
      * OCCURS: OC of occurrence 2 (20) passed; POCC turns to
      * occurrence 1 and adds 1 to its copy: occurrence 2 gets 21,
      * occurrence 1 keeps 5
     C     1             OCCUR     O1
     C                   EVAL      OC = 5
     C     2             OCCUR     O1
     C                   EVAL      OC = 20
     C                   CALLP     POCC(OC)
     C     2             OCCUR     O1
     C                   EVAL      R = %CHAR(OC)
     C     1             OCCUR     O1
     C                   EVAL      R = R + ' ' + %CHAR(OC)
     C     R             DSPLY
      * Changed directly: PDIR writes FC = 'dir' and leaves its copy
      * (kept: dir); PBOTH writes FC = 'dir2', then its copy to 'par'
      * (the copy comes back: par)
     C                   CALLP     PDIR(FC)
     C                   EVAL      R = FC
     C                   CALLP     PBOTH(FC)
     C                   EVAL      R = R + '|' + FC
     C     R             DSPLY
      * In an expression: PNEXT gives its argument + 1 back and
      * returns it * 2: Q1.QN 11 -> 12, X = 24 + 12 (read after)
     C                   EVAL      X = PNEXT(Q1.QN) + Q1.QN
     C                   EVAL      R = %CHAR(X) + ' ' + %CHAR(Q1.QN)
     C     R             DSPLY
      * Inside a procedure: PIN passes FC, FN and Q1.QN (see PIN)
     C                   CALLP     PIN()
     C                   EVAL      R = FC + '|' + %CHAR(FN)
     C                   EVAL      R = R + '|' + %CHAR(Q1.QN)
     C     R             DSPLY
     C                   SETON                                        LR
      * PSTR: its parameter set to 'new'
     PPSTR             B
     DPSTR             PI
     DpS                              6
     C                   EVAL      pS = 'new'
     PPSTR             E
      * PVAR: 'z' added to its varying parameter
     PPVAR             B
     DPVAR             PI
     DpV                              8    VARYING
     C                   EVAL      pV = pV + 'z'
     PPVAR             E
      * PNUM: its parameter doubled
     PPNUM             B
     DPNUM             PI
     DpN                              5  2
     C                   EVAL      pN = pN * 2
     PPNUM             E
      * POCC: occurrence 1 of O1 made current, 1 added to its parameter
     PPOCC             B
     DPOCC             PI
     DpN                              5  0
     C     1             OCCUR     O1
     C                   EVAL      pN = pN + 1
     PPOCC             E
      * PDIR: FC written by its name, the parameter left alone
     PPDIR             B
     DPDIR             PI
     DpS                              6
     C                   EVAL      FC = 'dir'
     PPDIR             E
      * PBOTH: FC written by its name, then the parameter set to 'par'
     PPBOTH            B
     DPBOTH            PI
     DpS                              6
     C                   EVAL      FC = 'dir2'
     C                   EVAL      pS = 'par'
     PPBOTH            E
      * PNEXT: 1 added to its parameter, which it returns doubled
     PPNEXT            B
     DPNEXT            PI             5  0
     DpN                              5  0
     C                   EVAL      pN = pN + 1
     C                   RETURN    pN * 2
     PPNEXT            E
      * PIN: FC -> 'new' and FN 2.50 -> 5.00 by CALLP, Q1.QN 12 -> 13
      * in an expression (L = 26): the program sees new|5.00|13
     PPIN              B
     DPIN              PI
     DL                S              5  0
     C                   CALLP     PSTR(FC)
     C                   CALLP     PNUM(FN)
     C                   EVAL      L = PNEXT(Q1.QN)
     PPIN              E
