      * NATIVE174: %EDITC with an edit code read from a variable that
      * is not a valid code (W): the same error on both runtimes. Run by
      * NativeRuntimeTest.unknownEditCodeNotLiteral.
      *
      * RPG notes: see NATIVE173. The old runtime computes the number,
      * then the code, and fails editing the number with an unknown
      * code; the first line is displayed before: [1,234.56]
     DN                S              7  2 INZ(1234.56)
     DCD               S              1    INZ('1')
     DR                S             80    VARYING
     C                   EVAL      R = '[' + %EDITC(N : CD) + ']'
     C     R             DSPLY
     C                   EVAL      CD = 'W'
     C                   EVAL      R = '[' + %EDITC(N : CD) + ']'
     C     R             DSPLY
     C                   SETON                                        LR
