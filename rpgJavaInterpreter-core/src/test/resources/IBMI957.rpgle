      * Checks that a subfield of a data structure passed by reference to a procedure
      * gets the value the procedure stores in the parameter (jariko issue 957).
      * Run by Ibmi957Test. Each procedure changes its parameter; the line shows the
      * field after the call.
      * RPG notes: fixed format, D lines declare data (DS a data structure, PR and PI
      * the parameters of a procedure), C lines are code, P lines open and close a
      * procedure. Parameters are passed by reference. CALLP calls, OCCUR selects one
      * copy of an OCCURS structure, DSPLY prints R, SETON LR ends the program.
      * The procedures are at the end: each one only changes its parameter N, except
      * where the block comment of the calls says otherwise.
      * DS1: one subfield of each type; OV covers the same bytes as CH
     DDS1              DS                  INZ
     D ZN                             5S 2 INZ(10.5)
     D PK                             7P 2 INZ(-20.25)
     D IN                            10I 0 INZ(30)
     D UN                             5U 0 INZ(40)
     D BN                             9B 0 INZ(50)
     D BD                             9B 2 INZ(-6.75)
     D CH                             6    INZ('abcdef')
     D OV                             3    OVERLAY(CH)
     D VC                             8    VARYING INZ('xy')
     D AR                             3P 0 DIM(3)
     D AI                             5I 0 DIM(2)
      * DSQ is qualified, DSO has two occurrences
     DDSQ              DS                  QUALIFIED INZ
     D N                              5P 0 INZ(7)
     D C                              3    INZ('q')
     D AQ                             3P 0 DIM(3)
      * DSL has the layout of DSQ; N is a variable with the name of one of its subfields
     DDSL              DS                  LIKEDS(DSQ) INZ
     DN                S              5P 0 INZ(99)
     DDSO              DS                  INZ OCCURS(2)
     D OC                             5P 0
     D OA                             3P 0 DIM(3)
     DR                S             60    VARYING
     DPZ               PR
     D X                              5S 2
     DPP               PR
     D X                              7P 2
     DPI               PR
     D X                             10I 0
     DPU               PR
     D X                              5U 0
     DPB               PR
     D X                              9B 0
     DPD               PR
     D X                              9B 2
     DPC               PR
     D X                              6
     DP3               PR
     D X                              3
     DPV               PR
     D X                              8    VARYING
     DPA               PR
     D X                              3P 0 DIM(3)
     DPAI              PR
     D X                              5I 0 DIM(2)
     DPN               PR
     D X                              5P 0
     DPX               PR
     D X                              3P 0 DIM(3)
     DPY               PR
     D X                              3P 0 DIM(3)
     DPW               PR
     D X                              5P 0
     DPO               PR
     D X                              5P 0
     DPQ               PR
     D X                              3
     DPL               PR
      * A: scalar subfields; expected: the field with the change of the procedure
     C                   CALLP     PZ(ZN)
     C                   EVAL      R = 'A01 ' + %CHAR(ZN)
     C     R             DSPLY
     C                   CALLP     PP(PK)
     C                   EVAL      R = 'A02 ' + %CHAR(PK)
     C     R             DSPLY
     C                   CALLP     PI(IN)
     C                   EVAL      R = 'A03 ' + %CHAR(IN)
     C     R             DSPLY
     C                   CALLP     PU(UN)
     C                   EVAL      R = 'A04 ' + %CHAR(UN)
     C     R             DSPLY
     C                   CALLP     PB(BN)
     C                   EVAL      R = 'A05 ' + %CHAR(BN)
     C     R             DSPLY
     C                   CALLP     PD(BD)
     C                   EVAL      R = 'A06 ' + %CHAR(BD)
     C     R             DSPLY
     C                   CALLP     PC(CH)
     C                   EVAL      R = 'A07 ' + '[' + CH + ']'
     C     R             DSPLY
     C                   EVAL      R = 'A08 ' + '[' + OV + ']'
     C     R             DSPLY
     C                   CALLP     P3(OV)
     C                   EVAL      R = 'A09 ' + '[' + CH + ']'
     C     R             DSPLY
     C                   CALLP     PV(VC)
     C                   EVAL      R = 'A10 ' + %CHAR(%LEN(VC)) + '[' + VC + ']'
     C     R             DSPLY
      * B: whole array subfields; expected: the elements set by the procedure
     C                   CALLP     PA(AR)
     C                   EVAL      R = 'B01 ' + %CHAR(AR(1))
     C     R             DSPLY
     C                   EVAL      R = 'B02 ' + %CHAR(AR(3))
     C     R             DSPLY
     C                   CALLP     PAI(AI)
     C                   EVAL      R = 'B04 ' + %CHAR(AI(1))
     C     R             DSPLY
     C                   EVAL      R = 'B05 ' + %CHAR(AI(2))
     C     R             DSPLY
      * C: subfields of a qualified structure (DSL is LIKEDS of DSQ) and of one
      * occurrence; expected: only the structure passed changes
     C                   CALLP     PN(DSQ.N)
     C                   EVAL      R = 'C01 ' + %CHAR(DSQ.N)
     C     R             DSPLY
     C                   CALLP     PQ(DSQ.C)
     C                   EVAL      R = 'C02 ' + '[' + DSQ.C + ']'
     C     R             DSPLY
     C                   CALLP     PN(DSL.N)
     C                   EVAL      R = 'C05 ' + %CHAR(DSL.N)
     C     R             DSPLY
     C                   EVAL      R = 'C06 ' + %CHAR(DSQ.N)
     C     R             DSPLY
     C                   EVAL      R = 'C07 ' + %CHAR(N)
     C     R             DSPLY
     C     2             OCCUR     DSO
     C                   CALLP     PN(OC)
     C                   EVAL      R = 'C03 ' + %CHAR(OC)
     C     R             DSPLY
     C     1             OCCUR     DSO
     C                   EVAL      R = 'C04 ' + %CHAR(OC)
     C     R             DSPLY
     C                   CALLP     PA(DSQ.AQ)
     C                   EVAL      R = 'C08 ' + %CHAR(DSQ.AQ(1))
     C     R             DSPLY
     C                   EVAL      R = 'C09 ' + %CHAR(DSQ.AQ(3))
     C     R             DSPLY
      * D: a subfield of a structure local to a procedure, expected 6; then A01 is
      * called again, expected 13.00
     C                   CALLP     PL()
     C                   CALLP     PZ(ZN)
     C                   EVAL      R = 'D02 ' + %CHAR(ZN)
     C     R             DSPLY
      * E: the procedure changes the subfield itself and leaves the parameter alone:
      * the change stays
     C                   CALLP     PX(DSQ.AQ)
     C                   EVAL      R = 'E01 ' + %CHAR(DSQ.AQ(1))
     C     R             DSPLY
     C                   CALLP     PY(AR)
     C                   EVAL      R = 'E02 ' + %CHAR(AR(1))
     C     R             DSPLY
     C                   CALLP     PW(DSQ.N)
     C                   EVAL      R = 'E03 ' + %CHAR(DSQ.N)
     C     R             DSPLY
      * F: the procedure selects the other occurrence: the value goes to the one
      * that was current at the call
     C     2             OCCUR     DSO
     C                   CALLP     PO(OC)
     C                   EVAL      R = 'F01 ' + %CHAR(OC)
     C     R             DSPLY
     C     2             OCCUR     DSO
     C                   EVAL      R = 'F02 ' + %CHAR(OC)
     C     R             DSPLY
      * G: an array subfield of the second occurrence
     C     2             OCCUR     DSO
     C                   CALLP     PA(OA)
     C                   EVAL      R = 'G01 ' + %CHAR(OA(1))
     C     R             DSPLY
     C     1             OCCUR     DSO
     C                   EVAL      R = 'G02 ' + %CHAR(OA(1))
     C     R             DSPLY
     C                   SETON                                        LR
     PPZ               B
     DPZ               PI
     D N                              5S 2
     C                   EVAL      N = N + 1.25
     PPZ               E
     PPP               B
     DPP               PI
     D N                              7P 2
     C                   EVAL      N = N * 2
     PPP               E
     PPI               B
     DPI               PI
     D N                             10I 0
     C                   EVAL      N = N - 100
     PPI               E
     PPU               B
     DPU               PI
     D N                              5U 0
     C                   EVAL      N = N + 2
     PPU               E
     PPB               B
     DPB               PI
     D N                              9B 0
     C                   EVAL      N = -N
     PPB               E
     PPD               B
     DPD               PI
     D N                              9B 2
     C                   EVAL      N = N - 0.3
     PPD               E
     PPC               B
     DPC               PI
     D N                              6
     C                   EVAL      N = 'ZYXWVU'
     PPC               E
     PP3               B
     DP3               PI
     D N                              3
     C                   EVAL      N = '123'
     PP3               E
     PPV               B
     DPV               PI
     D N                              8    VARYING
     C                   EVAL      N = %TRIMR(N) + 'z'
     PPV               E
     PPA               B
     DPA               PI
     D N                              3P 0 DIM(3)
     C                   EVAL      N(1) = 11
     C                   EVAL      N(3) = 13
     PPA               E
     PPAI              B
     DPAI              PI
     D N                              5I 0 DIM(2)
     C                   EVAL      N(1) = -1
     C                   EVAL      N(2) = 2
     PPAI              E
     PPN               B
     DPN               PI
     D N                              5P 0
     C                   EVAL      N = N + 5
     PPN               E
     PPX               B
     DPX               PI
     D N                              3P 0 DIM(3)
     C                   EVAL      DSQ.AQ(1) = 5
     PPX               E
     PPY               B
     DPY               PI
     D N                              3P 0 DIM(3)
     C                   EVAL      AR(1) = 6
     PPY               E
     PPW               B
     DPW               PI
     D N                              5P 0
     C                   EVAL      DSQ.N = 77
     PPW               E
     PPO               B
     DPO               PI
     D N                              5P 0
     C                   EVAL      N = N + 5
     C     1             OCCUR     DSO
     PPO               E
     PPQ               B
     DPQ               PI
     D N                              3
     C                   EVAL      N = 'new'
     PPQ               E
     PPL               B
     DPL               PI
     DLDS              DS
     D LV                             5P 0
     C                   EVAL      LV = 1
     C                   CALLP     PN(LV)
     C                   EVAL      R = 'D01 ' + %CHAR(LV)
     C     R             DSPLY
     PPL               E
