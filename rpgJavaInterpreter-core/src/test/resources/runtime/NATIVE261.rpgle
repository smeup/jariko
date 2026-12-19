      * NATIVE261: procedures that write a field of a data structure
      * while a statement reads another field over the same storage,
      * run by NativeRuntimeTest.callsReachingOverlaidFields, which
      * expects the same output on both runtimes and checks which
      * statements run on the old runtime. The old runtime reads F1
      * in Y = F1 + W2(1) before W2 runs; the native runtime makes
      * the calls first. F1 and F2 share positions 1-5 of DS1, so a
      * call writing F2 (or DS1, or F1) changes F1: such statements
      * stay on the old runtime. Where F1 is read at the same point
      * in both runtimes (as an argument, after the calls) or the
      * call reaches another data structure, they run natively.
      * W1 adds 100 to F1, W2 adds 100 to F2, W4 adds 100 to F4 (an
      * OVERLAY of F3), WQ adds 100 to Q.B (same positions as Q.A),
      * WD writes the whole DS1, CD clears it, WG writes G1 of DS2;
      * all return their parameter. PQ has its own F1 and reads it
      * around W2 (native); RP reads the F1 of the program around W2
      * and runs on the old runtime (it has a CALLP).
      *
      * RPG notes: fixed format, D = declarations (DS = data
      * structure: its fields below it, by from-to positions, 5 0 =
      * a number of 5 digits, none decimal, stored as text in the
      * DS; OVERLAY(F3) = a field over the positions of F3; DIM(2) =
      * an array of 2 elements; QUALIFIED = fields named Q.A; S =
      * standalone variable), C = code. EVAL = assignment (F1 += x
      * is F1 = F1 + x); %CHAR = number as text; DSPLY = displayed
      * output (what the test checks); SETON LR = end.
      * P ... B and P ... E = start and end of a procedure (PR = its
      * prototype, PI = its interface, a parameter line below them:
      * VALUE = passed by value; RETURN = its value, CALLP = call).
     DDS1              DS
     D F1                      1      5  0
     D F2                      1      5  0
     D F3                      6     10  0
     D F4                             5  0 OVERLAY(F3)
     D AR                      1     10  0 DIM(2)
     DDS2              DS
     D G1                      1      5  0
     DQ                DS                  QUALIFIED
     D A                       1      5  0
     D B                       1      5  0
     DY                S              7  0
     DZ                S              7  0
     DR                S            100    VARYING
     DW1               PR             7  0
     DpN                              7  0 VALUE
     DW2               PR             7  0
     DpN                              7  0 VALUE
     DW4               PR             7  0
     DpN                              7  0 VALUE
     DWQ               PR             7  0
     DpN                              7  0 VALUE
     DWD               PR             7  0
     DpN                              7  0 VALUE
     DCD               PR             7  0
     DpN                              7  0 VALUE
     DWG               PR             7  0
     DpN                              7  0 VALUE
     DPQ               PR             7  0
     DRP               PR
     DNOP              PR
      * On the old runtime, F1 (10) read before the call: Y = 11,
      * then F1 = 110 (W1, W2), 5 (WD), 0 (CD)
     C                   EVAL      F1 = 10
     C                   EVAL      Y = F1 + W2(1)
     C                   EVAL      R = %CHAR(Y) + ' ' + %CHAR(F1)
     C     R             DSPLY
     C                   EVAL      F1 = 10
     C                   EVAL      Y = F1 + W1(1)
     C                   EVAL      R = %CHAR(Y) + ' ' + %CHAR(F1)
     C     R             DSPLY
     C                   EVAL      F1 = 10
     C                   EVAL      Y = F1 + WD(1)
     C                   EVAL      R = %CHAR(Y) + ' ' + %CHAR(F1)
     C     R             DSPLY
     C                   EVAL      F1 = 10
     C                   EVAL      Y = F1 + CD(1)
     C                   EVAL      R = %CHAR(Y) + ' ' + %CHAR(F1)
     C     R             DSPLY
      * Also on the old runtime: F1 += W2(1) (10 + 1: the 110 W2
      * wrote is lost), F3 read before W4 writes F4 (20 + 1, F3 =
      * 120), Q.A before WQ writes Q.B (30 + 1), AR(1) (the
      * positions of F1) before W2 (40 + 1)
     C                   EVAL      F1 = 10
     C                   EVAL      F1 += W2(1)
     C                   EVAL      F3 = 20
     C                   EVAL      Y = F3 + W4(1)
     C                   EVAL      Q.A = 30
     C                   EVAL      Z = Q.A + WQ(1)
     C                   EVAL      R = %CHAR(F1) + ' ' + %CHAR(Y) + ' '
     C                             + %CHAR(F3) + ' ' + %CHAR(Z) + ' '
     C                             + %CHAR(Q.A)
     C     R             DSPLY
     C                   EVAL      F1 = 40
     C                   EVAL      Y = AR(1) + W2(1)
     C                   EVAL      R = %CHAR(Y) + ' ' + %CHAR(F1)
     C     R             DSPLY
      * Native: F1 as an argument (read just before W2: 50, then F1
      * = 150), after W2 (1 + 250), G1 of DS2 (not reached by W2:
      * 60 + 1, F1 = 250), F1 around WG (writes DS2 only: 250 + 2)
     C                   EVAL      F1 = 50
     C                   EVAL      Y = W2(F1)
     C                   EVAL      Z = W2(1) + F1
     C                   EVAL      R = %CHAR(Y) + ' ' + %CHAR(Z)
     C     R             DSPLY
     C                   EVAL      F1 = 150
     C                   EVAL      G1 = 60
     C                   EVAL      Y = G1 + W2(1)
     C                   EVAL      Z = F1 + WG(2)
     C                   EVAL      R = %CHAR(Y) + ' ' + %CHAR(Z) + ' '
     C                             + %CHAR(F1) + ' ' + %CHAR(G1)
     C     R             DSPLY
      * PQ: its own F1 (7) + W2(1) = 8, the F1 of the program 70
      * becomes 170. RP: the F1 of the program (80) + W2(1) = 81
     C                   EVAL      F1 = 70
     C                   EVAL      Y = PQ()
     C                   EVAL      R = %CHAR(Y) + ' ' + %CHAR(F1)
     C     R             DSPLY
     C                   EVAL      F1 = 80
     C                   CALLP     RP()
     C                   EVAL      R = R + ' ' + %CHAR(F1)
     C     R             DSPLY
     C                   SETON                                        LR
      * W1: adds 100 to F1
     PW1               B
     DW1               PI             7  0
     DpN                              7  0 VALUE
     C                   EVAL      F1 = F1 + 100
     C                   RETURN    pN
     PW1               E
      * W2: adds 100 to F2 (the positions of F1)
     PW2               B
     DW2               PI             7  0
     DpN                              7  0 VALUE
     C                   EVAL      F2 = F2 + 100
     C                   RETURN    pN
     PW2               E
      * W4: adds 100 to F4 (the positions of F3)
     PW4               B
     DW4               PI             7  0
     DpN                              7  0 VALUE
     C                   EVAL      F4 = F4 + 100
     C                   RETURN    pN
     PW4               E
      * WQ: adds 100 to Q.B (the positions of Q.A)
     PWQ               B
     DWQ               PI             7  0
     DpN                              7  0 VALUE
     C                   EVAL      Q.B = Q.B + 100
     C                   RETURN    pN
     PWQ               E
      * WD: writes the whole DS1 (F1 = 5, F3 = 0)
     PWD               B
     DWD               PI             7  0
     DpN                              7  0 VALUE
     C                   EVAL      DS1 = '0000500000'
     C                   RETURN    pN
     PWD               E
      * CD: clears DS1
     PCD               B
     DCD               PI             7  0
     DpN                              7  0 VALUE
     C                   CLEAR                   DS1
     C                   RETURN    pN
     PCD               E
      * WG: writes G1 of DS2 (99)
     PWG               B
     DWG               PI             7  0
     DpN                              7  0 VALUE
     C                   EVAL      G1 = 99
     C                   RETURN    pN
     PWG               E
      * PQ: its own F1 (7) read before W2, which writes the F2 of
      * the program
     PPQ               B
     DPQ               PI             7  0
     DF1               S              7  0 INZ(7)
     C                   RETURN    F1 + W2(1)
     PPQ               E
      * RP: the F1 of the program read before W2; R gets the value.
      * NOP, called by CALLP, only makes RP run on the old runtime
     PRP               B
     DRP               PI
     DJ                S              7  0
     C                   EVAL      J = F1 + W2(1)
     C                   EVAL      R = %CHAR(J)
     C                   CALLP     NOP()
     PRP               E
     PNOP              B
     DNOP              PI
     PNOP              E
