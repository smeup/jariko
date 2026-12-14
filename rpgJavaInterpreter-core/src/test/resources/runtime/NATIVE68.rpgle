      * ADD of a result too large for a field of a data structure: jariko
      * refuses it (IBM i would drop the high-order digits, issue #883). Run by
      * NativeRuntimeTest, which expects the same error with the native
      * runtime off and on. RPG notes: fixed format, D = declarations (DS =
      * data structure, FZ its zoned field of 5 digits, 2 of them
      * decimals), C = code, Z-ADD F2 R: R = F2, ADD F2 R: R = R + F2, FOR
      * = loop, SETON LR = end of program.
     DDS1              DS
     D FZ                             5S 2
     DK                S              3  0
     C                   FOR       K = 1 TO 3
     C                   ENDFOR
     C                   Z-ADD     999.99        FZ
     C                   ADD       1             FZ
     C                   SETON                                        LR
