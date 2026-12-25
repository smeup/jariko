      * An element at an index out of the array: the program stops with the
      * same error on both runtimes (the native one hands the statement to
      * the old one, which reports it).
      * Run by NativeRuntimeTest. RPG notes: see NATIVE12; ARR has 3
      * elements, so ARR(4) does not exist.
     D ARR             S              5    DIM(3)
     D I               S              3  0
     C                   EVAL      I = 4
     C                   EVAL      ARR(I) = 'Q'
     C                   SETON                                        LR
