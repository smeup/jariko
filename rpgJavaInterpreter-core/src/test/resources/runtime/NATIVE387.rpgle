      * NATIVE387: procedures that return a data structure (RETURN DS,
      * the procedure declared LIKEDS(GDS) on its PR and PI lines), and
      * EVAL X = P() of a whole structure X. The structure returned is
      * one of the procedure (new at every call) or one of the program;
      * X gets a copy of it, cut or completed with blanks to the size of
      * X (issue #978), in the main program and in a procedure. The
      * procedures run natively; the results are those of the old
      * runtime. Run by NativeRuntimeTest.structureReturns, which expects
      * the same output on both runtimes and no statement left to the old
      * runtime.
      *
      * RPG notes: see NATIVE383; LIKEDS(GDS) = the same fields as GDS;
      * a data structure (DS) is a record whose fields share its storage.
     DGDS              DS                  QUALIFIED
     D F                              6
     D N                              3  0
     DCPY              DS                  LIKEDS(GDS)
     DSHORT            DS                  QUALIFIED
     D S                              4
     DLONG             DS                  QUALIFIED
     D T                             12
     DOUT              S             80    VARYING
     DPLOC             PR                  LIKEDS(GDS)
     D pN                             3  0 VALUE
     DPGLB             PR                  LIKEDS(GDS)
     DPUSE             PR             3  0
      * A structure of PLOC into GDS, twice (PLOC starts again from
      * its INZ), then into a shorter and a longer structure.
      * Expected: local5|5|local6|6|loca|local7007   |
     C                   EVAL      GDS = PLOC(5)
     C                   EVAL      OUT = GDS.F + '|' + %CHAR(GDS.N)
     C                   EVAL      GDS = PLOC(6)
     C                   EVAL      OUT = OUT + '|' + GDS.F + '|' + %CHAR(GDS.N)
     C                   EVAL      SHORT = PLOC(1)
     C                   EVAL      LONG = PLOC(7)
     C                   EVAL      OUT = OUT + '|' + SHORT.S + '|' + LONG.T
     C                             + '|'
     C     OUT           DSPLY
      * PGLB returns GDS itself: CPY gets a copy, GDS changed after
      * the call does not change it. PUSE: a structure of PUSE gets
      * the one of PLOC(8). Expected: glob|42|43|8
     C                   EVAL      CPY = PGLB()
     C                   EVAL      GDS.N = 43
     C                   EVAL      OUT = %TRIM(CPY.F) + '|' + %CHAR(CPY.N) + '|'
     C                             + %CHAR(GDS.N)
     C                   EVAL      OUT = OUT + '|' + %CHAR(PUSE())
     C     OUT           DSPLY
     C                   SETON                                        LR
      * PLOC: its structure LOUT, 'local' + pN in F and pN in N
     PPLOC             B
     DPLOC             PI                  LIKEDS(GDS)
     D pN                             3  0 VALUE
     DLOUT             DS                  LIKEDS(GDS)
     C                   EVAL      LOUT.F = 'local' + %CHAR(pN)
     C                   EVAL      LOUT.N = pN
     C                   RETURN    LOUT
     PPLOC             E
      * PGLB: GDS of the program, 'glob' and 42 written first
     PPGLB             B
     DPGLB             PI                  LIKEDS(GDS)
     C                   EVAL      GDS.F = 'glob'
     C                   EVAL      GDS.N = 42
     C                   RETURN    GDS
     PPGLB             E
      * PUSE: N of the structure PLOC(8) gives, 8
     PPUSE             B
     DPUSE             PI             3  0
     DLU               DS                  LIKEDS(GDS)
     C                   EVAL      LU = PLOC(8)
     C                   RETURN    LU.N
     PPUSE             E
