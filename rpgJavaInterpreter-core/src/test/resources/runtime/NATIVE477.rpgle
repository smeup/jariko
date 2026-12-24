      * NATIVE477: whole-array operations on integer and unsigned array
      * fields of a data structure that do not start at its first byte,
      * as IBMI1008B does them on a QUALIFIED structure (where the native
      * runtime hands them to the old runtime): assignment from and to an
      * array, of a number, +=, *ZEROS, SORTA (ascending and DESCEND),
      * %SUBARR read and sorted, XFOOT, an unsigned element above 2**63.
      * Run by NativeRuntimeTest.integerArrayFieldsNotAtTheStart, which
      * expects the same output on both runtimes (the old runtime's, fixed
      * for issue #1008: such elements are stored as integers, not as text)
      * and checks which statements go to the old runtime.
      *
      * RPG notes: fixed format; D = declarations (S = standalone variable,
      * DS = data structure, its fields on the lines below; 10I 0 = a 4-byte
      * integer, 5U 0 = a 2-byte unsigned, 20U 0 = an 8-byte unsigned; a
      * length alone = a string; DIM(n) = an array of n elements; INZ =
      * initial value, INZ alone the default of the type; DESCEND = the
      * array is sorted from the largest); C = code. EVAL = assignment (+=
      * adds to the target); SORTA = sort an array in place; %SUBARR(A:S:N)
      * = N elements of A from the S-th; XFOOT = sum of the elements; %CHAR
      * = number as text; EXSR = run a subroutine (BEGSR ... ENDSR); DSPLY
      * = the output the test asserts on; SETON LR = end of program.
     DMSG              S             60    VARYING
     DN                S             20I 0
     DX                S             10I 0 DIM(3)
     D                 DS                  INZ
     DHD                              3    INZ('HHH')
     DA                              10I 0 DIM(3)
     DD                               5U 0 DIM(3) DESCEND
     DTL                              2    INZ('ZZ')
     D                 DS                  INZ
     DHB                              1    INZ('H')
     DBU                             20U 0 DIM(2)
      * A from an array, then into one. Expected: W1 HHH 1 2 -3 ZZ and
      * W2 1 2 -3
     C                   EVAL      X(1) = 1
     C                   EVAL      X(2) = 2
     C                   EVAL      X(3) = -3
     C                   EVAL      A = X
     C                   EVAL      MSG = 'W1 ' + HD
     C                   EXSR      SHOWA
     C                   EVAL      X = 0
     C                   EVAL      X = A
     C                   EVAL      MSG = 'W2 ' + %CHAR(X(1)) + ' '
     C                   EVAL      MSG = MSG + %CHAR(X(2)) + ' ' + %CHAR(X(3))
     C     MSG           DSPLY
      * A number into every element, += and a product of the array.
      * Expected: W3 5 5 5 ZZ, W4 6 6 6 ZZ, W5 12 12 12 ZZ
     C                   EVAL      A = 5
     C                   EVAL      MSG = 'W3'
     C                   EXSR      SHOWA
     C                   EVAL      A += 1
     C                   EVAL      MSG = 'W4'
     C                   EXSR      SHOWA
     C                   EVAL      A = A * 2
     C                   EVAL      MSG = 'W5'
     C                   EXSR      SHOWA
      * *ZEROS into the whole array. Expected: W6 0 0 0 ZZ
     C                   EVAL      A = *ZEROS
     C                   EVAL      MSG = 'W6'
     C                   EXSR      SHOWA
      * SORTA of A (ascending) and XFOOT. Expected: W7 -10 20 30 ZZ and
      * W8 40
     C                   EVAL      A(1) = 30
     C                   EVAL      A(2) = -10
     C                   EVAL      A(3) = 20
     C                   SORTA     A
     C                   EVAL      MSG = 'W7'
     C                   EXSR      SHOWA
     C                   XFOOT     A             N
     C                   EVAL      MSG = 'W8 ' + %CHAR(N)
     C     MSG           DSPLY
      * SORTA of the unsigned D (DESCEND), values above 255 (more than one
      * byte), then, D(2) and D(3) swapped, of its last 2 elements only
      * (%SUBARR), and the sum of those 2. Expected: W9 65535 300 7,
      * W10 65535 300 7 and W11 307
     C                   EVAL      D(1) = 7
     C                   EVAL      D(2) = 65535
     C                   EVAL      D(3) = 300
     C                   SORTA     D
     C                   EVAL      MSG = 'W9'
     C                   EXSR      SHOWD
     C                   EVAL      D(2) = 7
     C                   EVAL      D(3) = 300
     C                   SORTA     %SUBARR(D:2:2)
     C                   EVAL      MSG = 'W10'
     C                   EXSR      SHOWD
     C                   EVAL      X = %SUBARR(D:2:2)
     C                   EVAL      MSG = 'W11 ' + %CHAR(X(1) + X(2))
     C     MSG           DSPLY
      * %SUBARR of A from its 2nd element: ascending sort of those 2 only,
      * then copied into X. Expected: W12 30 -10 20 ZZ and W13 -10 20 30 ZZ
     C                   EVAL      A(1) = 30
     C                   EVAL      A(2) = 20
     C                   EVAL      A(3) = -10
     C                   SORTA     %SUBARR(A:2)
     C                   EVAL      MSG = 'W12'
     C                   EXSR      SHOWA
     C                   SORTA     A
     C                   EVAL      MSG = 'W13'
     C                   EXSR      SHOWA
      * Unsigned elements of 8 bytes above 2**63 (the first EVAL, of a
      * literal larger than a Java long, runs on the old runtime).
      * Expected: W14 H 18446744073709551615 9223372036854775808
     C                   EVAL      BU(1) = 18446744073709551615
     C                   EVAL      BU(2) = 9223372036854775807
     C                   EVAL      BU(2) += 1
     C                   EVAL      MSG = 'W14 ' + HB + ' ' + %CHAR(BU(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(BU(2))
     C     MSG           DSPLY
     C                   SETON                                        LR
      * SHOWA: MSG, the elements of A and TL (the field after A, never
      * changed), displayed.
     C     SHOWA         BEGSR
     C                   EVAL      MSG = MSG + ' ' + %CHAR(A(1)) + ' '
     C                   EVAL      MSG = MSG + %CHAR(A(2)) + ' ' + %CHAR(A(3))
     C                   EVAL      MSG = MSG + ' ' + TL
     C     MSG           DSPLY
     C                   ENDSR
      * SHOWD: MSG and the elements of D, displayed.
     C     SHOWD         BEGSR
     C                   EVAL      MSG = MSG + ' ' + %CHAR(D(1)) + ' '
     C                   EVAL      MSG = MSG + %CHAR(D(2)) + ' ' + %CHAR(D(3))
     C     MSG           DSPLY
     C                   ENDSR
