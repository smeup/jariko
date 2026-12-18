      * NATIVE167: IN and OUT in a procedure that declares data of the
      * name of the variable of a data area of the program: the old
      * runtime then reads the data area into that local, which the
      * native runtime leaves to it. Run by NativeRuntimeTest.dataArea-
      * NameOfALocal, with test callbacks for the data areas: the same
      * output and writes on both runtimes (values in the comments).
      *
      * S of the program is a field of the data structure DS, kept by
      * the old runtime: the last DSPLY shows what the old runtime holds.
      *
      * RPG notes: see NATIVE166; DS = data structure, its fields follow.
     DDS               DS
     DS                              10    INZ('PROGRAM')
     DR                S             80    VARYING
     DLOCAL            PR            80    VARYING
     DpN                             10I 0 VALUE
     C     *DTAARA       DEFINE    AREA1         S
      * R1:AR,R2:AR, (writes AREA1=L1, L2)
     C                   EVAL      R = LOCAL(2)
     C     R             DSPLY
      * S of the program, untouched by LOCAL: PROGRAM
     C     S             DSPLY
     C                   SETON                                        LR
      * LOCAL(n): n times, reads AREA1 into its own S and adds it to the
      * result (its S has 5 characters: R1:AR), then writes 'L' and the
      * count to AREA1 from its own S
     PLOCAL            B
     DLOCAL            PI            80    VARYING
     DpN                             10I 0 VALUE
     DK                S             10I 0
     DS                S              5
     DOUT              S             80    VARYING
     C                   DO        pN            K
     C                   IN        S
     C                   EVAL      OUT = OUT + %TRIM(S) + ','
     C                   EVAL      S = 'L' + %CHAR(K)
     C                   OUT       S
     C                   ENDDO
     C                   RETURN    OUT
     PLOCAL            E
