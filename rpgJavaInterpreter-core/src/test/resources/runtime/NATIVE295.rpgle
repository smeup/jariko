      * NATIVE295: a procedure writing numeric fields of data structures of the
      * program (a zoned and a packed field, and a QUALIFIED one), called from
      * the main program, from a native procedure and from OLD (native; on the
      * old runtime when the test keeps CALLP inside procedures there), both
      * with their own variables named as those fields. Run by
      * NativeRuntimeTest.numericFieldsWrittenByProcedures, which expects the
      * same output on both runtimes and checks that no statement of the main
      * program runs on the old runtime (but CALLP OLD with that hook).
      *
      * RPG notes: see NATIVE294 for the declarations. P ... B and
      * P ... E = start and end of a procedure (PR = its prototype,
      * PI = its interface, VALUE = parameter passed by value; its
      * own D lines are its local variables, which hide those of the
      * program with the same name); CALLP = call; RETURN = the value
      * of the procedure.
     DPGM              DS
     D  F                             7  2
     D  G                             5P 0
     DQD               DS                  QUALIFIED
     D  N                             7  2
     DR                S             80    VARYING
     DJ                S              5  0
     DWR               PR             5  0
     D  V                             7  2 VALUE
     DNAT              PR             5  0
     DOLD              PR
     DNOP              PR
      * WR from the main program: F = 0 + 1.25, G = 0 - 1, QD.N = 2.5
      * Expected: 1.25 -1 2.50 -1
     C                   EVAL      J = WR(1.25)
     C                   EVAL      R = %CHAR(F) + ' ' + %CHAR(G) + ' '
     C                             + %CHAR(QD.N) + ' ' + %CHAR(J)
     C     R             DSPLY
      * NAT (native) has its own F and G; WR still writes those of the
      * program: F = 3.75, G = -2, QD.N = 7.5. NAT returns WR's -2
      * plus its own G (7): 5; its own F stays 100.00
      * Expected: 3.75 -2 7.50 5 100.00
     C                   EVAL      J = NAT()
     C                   EVAL      R = %CHAR(F) + ' ' + %CHAR(G) + ' '
     C                             + %CHAR(QD.N) + ' ' + %CHAR(J) + ' ' + R
     C     R             DSPLY
      * OLD (old runtime only with the test hook) has its own F and
      * G too and calls WR(-3.5) with CALLP: F = .25, G = -3,
      * QD.N = .5; R gets OLD's own F (50.00) and the QD.N it reads
      * Expected: .25 -3 .50 50.00 .50
     C                   CALLP     OLD()
     C                   EVAL      R = %CHAR(F) + ' ' + %CHAR(G) + ' '
     C                             + %CHAR(QD.N) + ' ' + R
     C     R             DSPLY
     C                   SETON                                        LR
      * WR: adds V to F, takes 1 from G, writes F * 2 into QD.N (all
      * fields of the program) and returns G
     PWR               B
     DWR               PI             5  0
     D  V                             7  2 VALUE
     C                   EVAL      F = F + V
     C                   EVAL      G = G - 1
     C                   EVAL      QD.N = F * 2
     C                   RETURN    G
     PWR               E
      * NAT: its own F and G; calls WR in an expression; R gets its F
     PNAT              B
     DNAT              PI             5  0
     DF                S              7  2 INZ(100)
     DG                S              5  0 INZ(7)
     DX                S              5  0
     C                   EVAL      X = WR(2.5)
     C                   EVAL      R = %CHAR(F)
     C                   RETURN    X + G
     PNAT              E
      * OLD: its own F and G; calls WR with CALLP; R gets its F
      * and the QD.N of the program. NOP (by CALLP) does
      * nothing
     POLD              B
     DOLD              PI
     DF                S              7  2 INZ(50)
     DG                S              5  0 INZ(9)
     C                   CALLP     WR(-3.5)
     C                   EVAL      R = %CHAR(F) + ' ' + %CHAR(QD.N)
     C                   CALLP     NOP()
     POLD              E
     PNOP              B
     DNOP              PI
     PNOP              E
