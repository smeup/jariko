      * MOVE of a negative number between integer variables: the old
      * runtime refuses it, the native runtime must fail the same way.
      * Run by NativeRuntimeTest, which compares the errors of the two
      * runtimes. RPG notes: fixed format, C = code; Z-ADD = assignment
      * (a field declared in the statement, after the result, has the
      * digits given there), MOVE copies the digits of the source over
      * the rightmost digits of the target; SETON LR = end.
     C                   Z-ADD     -5            NEG               2 0
     C                   Z-ADD     987           SIX               6 0
     C                   MOVE      NEG           SIX
     C                   SETON                                        LR
