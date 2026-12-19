      * NATIVE232: LOOKUP from starting indexes in and out of the array,
      * in a loop, in the main program, with MONITOR catching the error
      * of a start out of the array (status 00121, index not valid). Run
      * by NativeRuntimeTest.lookupsOutOfRangeCaught, which expects the
      * same output on both runtimes, and no statement left to the old
      * runtime.
      *
      * RPG notes: see NATIVE36 (V LOOKUP ARR(I) = search of V in ARR from
      * element I, which sets I to the element found; 22 = the indicator
      * set when an equal element is found; %FOUND = whether it found
      * one). D = declarations: DIM(n) = array of n elements, 5 2 = a
      * number of 5 digits with 2 decimals, DS = data structure (FLD is
      * an array field of it). C = code: DO n K ... ENDDO = loop with K
      * from 1 to n; MONITOR ... ON-ERROR 00121 ... ENDMON = try/catch of
      * that status; EVAL = assignment; DSPLY = displayed output (what the
      * test checks); SETON LR = end of program.
      *
      * The error comes before LOOKUP changes anything: the indicator 22
      * stays on (SETON just before each LOOKUP), %FOUND keeps the value
      * of the previous LOOKUP and the index its value.
     DARR              S              1    DIM(4)
     DNUM              S              5  2 DIM(3)
     DIX               S              3  0 DIM(5)
     DI                S              3  0
     DJ                S              3  0
     DK                S              3  0
     DR                S             40
     DDS               DS
     DFLD                             3  0 DIM(3)
     C                   EVAL      ARR(1) = 'A'
     C                   EVAL      ARR(2) = 'B'
     C                   EVAL      ARR(3) = 'C'
     C                   EVAL      ARR(4) = 'B'
     C                   EVAL      NUM(1) = -1.50
     C                   EVAL      NUM(2) = 2.25
     C                   EVAL      NUM(3) = -1.50
     C                   EVAL      FLD(1) = -7
     C                   EVAL      FLD(2) = 4
     C                   EVAL      FLD(3) = -7
      * The starting indexes: 3, 0, -1, 5 and 1
     C                   EVAL      IX(1) = 3
     C                   EVAL      IX(2) = 0
     C                   EVAL      IX(3) = -1
     C                   EVAL      IX(4) = 5
     C                   EVAL      IX(5) = 1
     C                   DO        5             K
     C                   EXSR      SRCHAR
     C                   EXSR      SRNUM
     C                   EXSR      SRFLD
     C                   ENDDO
     C                   SETON                                        LR
      * 'B' in ARR from IX(K): from 3 it is found at 4, from 1 at 2;
      * 0, -1 and 5 are out of the 4 elements: ERR
     C     SRCHAR        BEGSR
     C                   EVAL      I = IX(K)
     C                   MONITOR
     C                   SETON                                        22
     C     'B'           LOOKUP    ARR(I)                                 22
     C                   EVAL      R = 'C OK ' + %CHAR(I)
     C                   ON-ERROR  00121
     C                   EVAL      R = 'C ERR ' + %CHAR(I)
     C                   ENDMON
     C                   EXSR      SHOW
     C                   ENDSR
      * -1.50 in NUM from IX(K): from 3 found at 3, from 1 at 1; 0, -1
      * and 5 are out of the 3 elements: ERR
     C     SRNUM         BEGSR
     C                   EVAL      J = IX(K)
     C                   MONITOR
     C                   SETON                                        22
     C     -1.50         LOOKUP    NUM(J)                                 22
     C                   EVAL      R = 'N OK ' + %CHAR(J)
     C                   ON-ERROR  00121
     C                   EVAL      R = 'N ERR ' + %CHAR(J)
     C                   ENDMON
     C                   EXSR      SHOW
     C                   ENDSR
      * 5 in the field FLD of DS from IX(K): never found (I set to 1,
      * indicator and %FOUND off); out of range as for NUM. So the next
      * C ERR shows no F: %FOUND is still the one of this LOOKUP
     C     SRFLD         BEGSR
     C                   EVAL      I = IX(K)
     C                   MONITOR
     C                   SETON                                        22
     C     5             LOOKUP    FLD(I)                                 22
     C                   EVAL      R = 'F OK ' + %CHAR(I)
     C                   ON-ERROR  00121
     C                   EVAL      R = 'F ERR ' + %CHAR(I)
     C                   ENDMON
     C                   EXSR      SHOW
     C                   ENDSR
      * Shows R, then EQ when the indicator 22 is on and F when %FOUND
     C     SHOW          BEGSR
     C                   IF        *IN22
     C                   EVAL      R = %TRIM(R) + ' EQ'
     C                   ENDIF
     C                   IF        %FOUND
     C                   EVAL      R = %TRIM(R) + ' F'
     C                   ENDIF
     C     R             DSPLY
     C                   ENDSR
