      * NATIVE144: SUBDUR into a local of a procedure too short for the
      * result: the same error on both runtimes. Run by
      * NativeRuntimeTest.subDurIntoShortLocal. The difference of the two
      * dates, 395 days, does not fit the 2 digits of the local N.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; D = date, INZ(D'...') its initial value; 2 0 = number of
      * 2 digits; PR = prototype of a procedure, PI = its interface); C =
      * code; P ... B and P ... E = start and end of a procedure, whose D
      * lines are its own (local) data. A SUBDUR B N:*D = A - B in days
      * into N; CALLP = call of a procedure; SETON LR = end of program.
     DD1               S               D   INZ(D'2024-01-31')
     DD2               S               D   INZ(D'2025-03-01')
     DSHORT            PR
     C                   CALLP     SHORT()
     C                   SETON                                        LR
      * SHORT: D2 - D1 in days into N, which fails
     PSHORT            B
     DSHORT            PI
     DN                S              2  0
     C     D2            SUBDUR    D1            N:*D
     PSHORT            E
