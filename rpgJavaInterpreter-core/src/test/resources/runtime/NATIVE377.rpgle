      * NATIVE377: named constants of the program (C lines) read in
      * the main program and in procedures, arrays a procedure
      * declares with INZ, and strings assigned to numbers (%CHAR of
      * a number or of an indicator into a number), run by
      * NativeRuntimeTest.constantsInzArraysAndStringsIntoNumbers,
      * which expects the same output on both runtimes and checks
      * which statements of the main program run on the old runtime:
      * only the statements calling PST, whose STATIC array keeps it
      * there.
      *
      * RPG notes: fixed format, D = declarations (C = a named
      * constant, its value after it; S = standalone variable; 5 2 =
      * a number of 5 digits, 2 of them decimal; 10 = a string of 10
      * characters; VARYING = a string whose length changes; DIM(3) =
      * an array of 3 elements, A(I) its element I, from 1; INZ(x) =
      * the initial value, of every element of an array; STATIC = kept
      * between calls), C = code. EVAL = assignment; + of strings
      * joins them; %CHAR = number as text; %TRIM = without blanks
      * around; DO n = loop n times; *IN35 = indicator 35, *ON = '1';
      * DSPLY = displayed output (what the test checks); SETON LR =
      * end. P ... B and P ... E = start and end of a procedure (PR =
      * its prototype, PI = its interface; RETURN = its value).
     DNUM              C                   CONST(5)
     DDEC              C                   1.25
     DNEG              C                   -3
     DBIG              C                   922337203670000
     DSTR              C                   CONST('AB')
     DHEX              C                   X'C1C2'
     DN                S              5  2
     DM                S              5  2
     DI                S              5  0
     DT                S             15  0
     DS                S             10
     DR                S             80    VARYING
     DPN               PR             5  2
     D P                              5  2
     DPS               PR            10
     D P                             10
     DPH               PR             5  0
     DPA               PR            60    VARYING
     DPST              PR             5  0
     DPW               PR            10    VARYING
     DPC               PR            40    VARYING
      * Constants in EVAL, in a DO limit and in an IF: N = 2 * 5 +
      * 1.25 + 3, T = BIG + 5, S = 'AB' + the hex constant (jariko
      * keeps the characters C1C2, see old-runtime notes of the test),
      * I counts 5 loops, M = %CHAR(2.50) as a number.
      * Expected: 14.25 922337203670005 ABC1C2 5 1.25 2.50
     C                   EVAL      N = 2 * NUM + DEC - NEG
     C                   EVAL      T = BIG + NUM
     C                   EVAL      S = STR + HEX
     C                   EVAL      I = 0
     C                   DO        NUM
     C                   EVAL      I = I + 1
     C                   ENDDO
     C                   EVAL      M = %CHAR(DEC * 2)
     C                   IF        N > NUM
     C                   EVAL      R = %CHAR(N) + ' ' + %CHAR(T)
     C                             + ' ' + %TRIM(S) + ' ' + %CHAR(I)
     C                             + ' ' + %CHAR(DEC) + ' ' + %CHAR(M)
     C                   ENDIF
     C     R             DSPLY
      * Constants read in procedures: PN = N * 5 + 1.25, PS = S
      * trimmed + 'AB' + C1C2, PH reads its own NUM (9), which hides
      * the constant. Expected: 72.50 ABC1C2ABC1 18
     C                   EVAL      M = PN(N)
     C                   EVAL      S = PS(S)
     C                   EVAL      I = PH()
     C                   EVAL      R = %CHAR(M) + ' ' + S + ' ' + %CHAR(I)
     C     R             DSPLY
      * Arrays of PA with INZ, called twice: the second call gets
      * them new, with the initial values again.
      * Expected: 7 7 1.50 [ab ||0] twice
     C                   EVAL      R = PA()
     C     R             DSPLY
     C                   EVAL      R = PA()
     C     R             DSPLY
      * PST: its STATIC array keeps its values between calls (5,
      * then 6); it runs on the old runtime. Expected: 5 6
     C                   EVAL      I = PST()
     C                   EVAL      R = %CHAR(I) + ' ' + %CHAR(PST())
     C     R             DSPLY
      * PW: a varying array with INZ without a value.
      * Expected: []
     C                   EVAL      R = PW()
     C     R             DSPLY
      * PC: strings into numbers; then PST (7, on the old runtime)
      * reads I with it: 7 + 42. Expected: 15.25 1 0 42 49
     C                   EVAL      R = PC()
     C                   EVAL      R = R + ' ' + %CHAR(PST() + I)
     C     R             DSPLY
     C                   SETON                   LR
      * PN: P * NUM + DEC, constants of the program
     PPN               B
     DPN               PI             5  2
     D P                              5  2
     C                   RETURN    P * NUM + DEC
     PPN               E
      * PS: P trimmed, then the string constants
     PPS               B
     DPS               PI            10
     D P                             10
     C                   RETURN    %TRIM(P) + STR + HEX
     PPS               E
      * PH: its own NUM hides the constant of the program: 9 * 2
     PPH               B
     DPH               PI             5  0
     DNUM              S              5  0 INZ(9)
     C                   RETURN    NUM * 2
     PPH               E
      * PA: arrays with INZ of a number (AN), a decimal (AD), a
      * string (AS), a varying string (AV) and INZ without a value
      * (AZ), and a varying array without INZ (AV): it shows them,
      * then changes them; the next call gets them with their initial
      * values again
     PPA               B
     DPA               PI            60    VARYING
     DAN               S              3  0 DIM(3) INZ(7)
     DAD               S              5  2 DIM(2) INZ(1.5)
     DAS               S              3    DIM(2) INZ('ab')
     DAV               S              4    VARYING DIM(2)
     DAZ               S              3  0 DIM(2) INZ
     DX                S             60    VARYING
     C                   EVAL      X = %CHAR(AN(1)) + ' ' + %CHAR(AN(3))
     C                             + ' ' + %CHAR(AD(2)) + ' [' + AS(1)
     C                             + '|' + AV(2) + '|' + %CHAR(AZ(1)) + ']'
     C                   EVAL      AN(1) = AN(1) + 1
     C                   EVAL      AD(2) = 9
     C                   EVAL      AS(1) = 'zz'
     C                   EVAL      AV(2) = 'q'
     C                   EVAL      AZ(1) = 4
     C                   RETURN    X
     PPA               E
      * PST: a STATIC array with INZ(4), its first element + 1
     PPST              B
     DPST              PI             5  0
     DSA               S              3  0 DIM(2) INZ(4) STATIC
     C                   EVAL      SA(1) = SA(1) + 1
     C                   RETURN    SA(1)
     PPST              E
      * PC: %CHAR of a number (N + 1 = 15.25) into L, of the
      * indicator *IN35 on and off into K, a string of digits into I
      * of the program: 42
     PPC               B
     DPC               PI            40    VARYING
     DL                S              7  2
     DK                S              3  0
     DJ                S              3  0
     DC                S              5
     DY                S             40    VARYING
     C                   EVAL      L = %CHAR(N + 1)
     C                   EVAL      *IN35 = *ON
     C                   EVAL      K = %CHAR(*IN35)
     C                   EVAL      *IN35 = *OFF
     C                   EVAL      J = %CHAR(*IN35)
     C                   EVAL      C = '00042'
     C                   EVAL      I = C
     C                   EVAL      Y = %CHAR(L) + ' ' + %CHAR(K)
     C                             + ' ' + %CHAR(J)
     C                   RETURN    Y + ' ' + %CHAR(I)
     PPC               E
      * PW: a varying array with INZ (no value: empty elements)
     PPW               B
     DPW               PI            10    VARYING
     DAW               S              4    VARYING DIM(2) INZ
     C                   RETURN    '[' + AW(1) + ']'
     PPW               E
