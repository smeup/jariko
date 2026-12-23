      * NATIVE446: %TRIML and %TRIMR with characters to trim, ** of a
      * negated number and **=, %INTH of a division, %SCAN with a start
      * and a length the old runtime holds. Run by NativeRuntimeTest.
      * trimsWithCharactersPowersInthOfDivisionsAndScanOfOldNumbers, which
      * keeps the statement with KEPT on the old runtime (it names F, X
      * and L, so the old runtime holds them) and expects the same output
      * on both runtimes and only the KEPT statement left to the old one.
      *
      * The old runtime removes the characters to trim as a whole string,
      * not as a set of characters as IBM i does, and %TRIMR keeps what is
      * before their FIRST occurrence: %TRIMR('a!b!':'!') gives 'a' (IBM
      * i: 'a!b'). The native runtime does the same.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable: length, decimals; VARYING = variable length; INZ =
      * initial value); C = code. EVAL = assignment; DO n ... ENDDO =
      * loop of n passes; %TRIML(s:c) and %TRIMR(s:c) = s without c on
      * the left and on the right; ** = power; **= = power assignment;
      * %INTH = integer part, rounded half up; %SCAN(n:s:start:length) =
      * position of n in s; %CHAR = a value as text; + joins strings;
      * DSPLY = the output the test asserts on; SETON LR = end of program.
     DV                S             10    VARYING INZ('xxyxz')
     DN                S              3  0 INZ(5)
     DW                S             12  0 INZ(18)
     DD                S              7  2
     DA                S             15  5 INZ(219120.38)
     DF                S              5  0 INZ(1)
     DX                S              5  2 INZ(2.70)
     DL                S              5  0 INZ(3)
     DKEPT             S              9  2
     DI                S              5  0
     DR                S             60    VARYING
      * Kept on the old runtime: it names F, X and L
     C                   DO        1
     C                   EVAL      KEPT = F + X + L
     C                   ENDDO
      * %TRIML of literals and of a varying string. Expected: ello|c|yxz
     C                   EVAL      R = %TRIML('HHHHello':'H') + '|'
     C                             + %TRIML('abababc':'ab') + '|'
     C                             + %TRIML(V:'x')
     C     R             DSPLY
      * %TRIMR: 'a!b!' keeps what is before the first '!'. Expected:
      * Hello world|a|Hello worl
     C                   EVAL      R = %TRIMR('Hello world!!!':'!') + '|'
     C                             + %TRIMR('a!b!':'!') + '|'
     C                             + %TRIMR('Hello world!':'d!')
     C     R             DSPLY
      * -N ** 2 is (-N) ** 2, then + 1; W **= 3 twice: 18 ** 3 ** 3.
      * Expected: 25.00 26.00 5832 198359290368
     C                   EVAL      D = -N ** 2
     C                   EVAL      R = %CHAR(D)
     C                   EVAL      D = -N ** 2 + 1
     C                   EVAL      R = R + ' ' + %CHAR(D)
     C                   EVAL      W **= 3
     C                   EVAL      R = R + ' ' + %CHAR(W)
     C                   EVAL      W **= 3
     C                   EVAL      R = R + ' ' + %CHAR(W)
     C     R             DSPLY
      * %INTH of A / 60 (3652.0063...) and of A / 36 (6086.6772...), each
      * times the divisor. Expected: 219120.00000 219132.00000
     C                   EVAL      A = %INTH(A / 60) * 60
     C                   EVAL      R = %CHAR(A)
     C                   EVAL      A = 219120.38
     C                   EVAL      A = %INTH(A / 36) * 36
     C                   EVAL      R = R + ' ' + %CHAR(A)
     C     R             DSPLY
      * %SCAN from F + 2 = 3, from X = 2.70 (read as 2) and in the first
      * L = 3 characters. Expected: 5 3 3
     C                   EVAL      I = %SCAN('b':'abcabc':F + 2)
     C                   EVAL      R = %CHAR(I)
     C                   EVAL      I = %SCAN('c':'abcabc':X)
     C                   EVAL      R = R + ' ' + %CHAR(I)
     C                   EVAL      I = %SCAN('c':'abcabc':1:L)
     C                   EVAL      R = R + ' ' + %CHAR(I)
     C     R             DSPLY
     C                   SETON                                        LR
