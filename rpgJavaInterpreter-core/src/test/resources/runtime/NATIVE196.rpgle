      * NATIVE196: DIV with MVR into numbers the old runtime holds and
      * DIV into fields of a data structure, natively. P, N, Q, T and U
      * are named by a statement left to the old runtime in the loop
      * (the one with %SQRT, which
      * NativeRuntimeTest.divWithMvrIntoNumbersTheOldRuntimeHolds keeps
      * there), so the native runtime keeps no copy of them; V and E are
      * numbers the native runtime holds; F and G are fields of a data
      * structure. As the old runtime does, DIV cuts the quotient to the
      * decimals of its target (rounds it half up with (H)), and MVR
      * gives the dividend minus that quotient, cut to the decimals of
      * the target, times the divisor. The first pass divides 17.5, the
      * second -21.25 (values in the test).
      *
      * RPG notes: see NATIVE168 and NATIVE190; Z-SUB: result = -factor 2.
     DP                S              7  2 INZ(17.5)
     DN                S             10I 0 INZ(-3)
     DQ                S              5  1
     DT                S              5  2
     DU                S              5  2
     DV                S              9  2
     DE                S              9  2
     DI                S              9  0
     DK                S              9  0
     DR                S             80    VARYING
     DDS               DS
     D F                              7  2
     D G                              5  2
     C     1             DO        2             K
      * Quotient and remainder both kept by the old runtime: 17.5 / -3
      * is -5.8 (Q has 1 decimal), remainder 17.5 - 17.4 = .1
     C     P             DIV       N             Q
     C                   MVR                     T
      * Quotient held natively (V = 4.37), remainder in U (.02)
     C     P             DIV       4             V
     C                   MVR                     U
      * Quotient kept by the old runtime, remainder held natively (E)
     C     P             DIV       N             Q
     C                   MVR                     E
      * Into fields of the data structure: F = P / N rounded (-5.83),
      * remainder of the quotient cut to 2 decimals in G (.01)
     C     P             DIV(H)    N             F
     C                   MVR                     G
     C                   EVAL      R = %CHAR(K) + ':' + %CHAR(Q) + ' '
     C                             + %CHAR(T) + ' ' + %CHAR(V) + ' '
     C                             + %CHAR(U) + ' ' + %CHAR(E) + ' '
     C                             + %CHAR(F) + ' ' + %CHAR(G)
     C     R             DSPLY
      * F = F / 2 (into a field, without MVR)
     C                   DIV       2             F
     C                   EVAL      R = %CHAR(F)
     C     R             DSPLY
     C                   Z-SUB     21.25         P
      * Left to the old runtime by the test: it names P, N, Q, T and U
     C                   EVAL      I = %SQRT(I*I) + N*0 + Q*0 + P*0 + T*0
     C                             + U*0
     C                   ENDDO
     C                   SETON                                        LR
