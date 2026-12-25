      * NATIVE332: a quotient of 4 digits, 1000 / 1, into Q (3S 0) of a
      * procedure (PDIV), where the native runtime checks the target as
      * the old assignment does. Run by NativeRuntimeTest.divisionErrors,
      * which expects the same error on both runtimes.
      * RPG notes: see NATIVE324 (fixed format, D = declarations, S/P/I/U =
      * zoned/packed/integer/unsigned, C = code, "A DIV B Q" = Q = A / B
      * truncated to the decimals of Q, DIV(H) rounded half up, MVR = the
      * remainder of the DIV before it, Z-ADD = assignment, %CHAR = a number
      * as text, DSPLY = output, SETON LR = end of program).
      * PR = prototype of a procedure, P ... B / P ... E its start and
      * end, PI its parameters (VALUE = by value) and return type.
     DR                S              5S 0
     DPDIV             PR             5S 0
     DpB                              5S 0 VALUE
     C                   EVAL      R = PDIV(0)
     C                   SETON                                        LR
     PPDIV             B
     DPDIV             PI             5S 0
     DpB                              5S 0 VALUE
     DQ                S              3S 0
     C                   EVAL      pB = 1
     C     1000          DIV       pB            Q
     C                   RETURN    Q
     PPDIV             E
