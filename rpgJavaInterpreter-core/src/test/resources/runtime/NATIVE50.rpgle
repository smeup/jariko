      * Declarations among statements, natively: *ENTRY PLIST, *LIKE
      * DEFINE, KLIST and DEALLOC, which run nothing or almost nothing.
      * Run by NativeRuntimeTest, with the native runtime off and on: the
      * output must be the same (expected values in the comments). RPG
      * notes: fixed format, D = declarations (* = pointer), C = code.
      * *ENTRY PLIST / PARM = the parameters of the program (the test
      * passes blanks); *LIKE DEFINE A B = B declared like A; KLIST / KFLD
      * = a list of key fields for file access; DEALLOC = free memory
      * (jariko does not run it). EVAL = assignment, %CHAR = number as
      * text, + of strings joins them, FOR = loop, DSPLY = displayed output
      * (what the test checks), SETON LR = end of program.
     DN                S              5  2
     DPTR              S               *
     DK                S              3  0
     DR                S             30    VARYING
     C     *ENTRY        PLIST
     C                   PARM                    P                10
     C     *LIKE         DEFINE    N             M
     C     KEY           KLIST
     C                   KFLD                    N
     C                   KFLD                    M
      * M, declared like N (2 decimals), gets 0.5 + K: [1.50] [2.50]
      * [3.50]; P is blank: []
     C                   FOR       K = 1 TO 3
     C                   EVAL      M = 0.5 + K
     C                   DEALLOC                 PTR
     C                   EVAL      R = '[' + %CHAR(M) + ']'
     C     R             DSPLY
     C                   ENDFOR
     C                   EVAL      R = '[' + %TRIM(P) + ']'
     C     R             DSPLY
     C                   SETON                                        LR
