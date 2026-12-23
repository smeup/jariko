      * NATIVE434: ADD, SUB and Z-ADD into elements of 21 digits (more
      * than a Java long holds), of an array field of a data structure as
      * in ZONEDARR01, and Z-ADD into whole array fields of a data
      * structure with occurrences, as in MUDRNRAPU001126. Run by
      * NativeRuntimeTest.bigElementsAndArraysOfOccurrences, which expects
      * the same output on both runtimes and no statement left to the old
      * one but the EVAL of an element of a structure with occurrences.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable: length, decimals; DIM = array; DS = data structure, its
      * fields below it; OCCURS(n) = n copies of the structure); C = code.
      * ADD X R = R + X; SUB X R = R - X; Z-ADD X R = R gets X (into a
      * whole array: every element); n OCCUR DS = copy n is the current
      * one; EVAL = assignment; %CHAR = a number as text; + joins strings;
      * DSPLY = the output the test asserts on; SETON LR = end of program.
     DDSX              DS
     D XIM                           21  6 DIM(2) INZ
     DWI               S             21  6 DIM(2)
     DOC               DS                  OCCURS(2) INZ
     D FL                             2  0 DIM(3)
     DN                S              3  0
     DRES              S             80    VARYING
      * 11473.3 + 123456789012345.6 into XIM(1), minus 0.5 =
      * 123456789023818.4; XIM(2) gets -2294.67
     C                   EVAL      WI(1) = 11473.3
     C                   EVAL      WI(2) = 123456789012345.6
     C                   ADD       WI(1)         XIM(1)
     C                   ADD       WI(2)         XIM(1)
     C                   SUB       0.5           XIM(1)
     C                   Z-ADD     -2294.67      XIM(2)
     C                   EVAL      RES = %CHAR(XIM(1)) + ' ' + %CHAR(XIM(2))
     C     RES           DSPLY
      * Z-ADD into the array field of each occurrence: 1 1 1 then 2 2 2
     C     1             OCCUR     OC
     C                   Z-ADD     1             FL
     C     2             OCCUR     OC
     C                   Z-ADD     2             FL
     C                   EVAL      N = 1
     C     N             OCCUR     OC
      * OC shown: its characters, the zoned digits 010101, then 020202
     C     OC            DSPLY
     C     2             OCCUR     OC
     C     OC            DSPLY
     C                   SETON                                        LR
