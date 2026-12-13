      * Fields of a data structure declared with a length and A, natively.
      * jariko gives them their own type (CharacterType, not the one of
      * strings). Run by NativeRuntimeTest, with the native runtime off
      * and on: the output must be the same. RPG notes: fixed format, D =
      * declarations; DS = data structure, CA and CB its fields of 5 and 3
      * characters, one after the other. C = code. EVAL = assignment;
      * F:T XLATE S R = S with each character of F turned into the one of
      * T, into R; MOVEL F2 R = F2 over the left end of R; + of strings
      * joins them; IF = condition; EXSR/BEGSR = subroutine call; FOR =
      * loop; DSPLY = displayed output (what the test checks); SETON LR =
      * end of program.
     DDS2              DS
     D CA                             5A
     D CB                             3A   INZ('zzz')
     DK                S              3  0
     DR                S             60    VARYING
     C                   FOR       K = 1 TO 2
      * A shorter value: [XY   ][zzz]; CB read: [zzzq ][zzz] (a longer
      * value fails in jariko: see NATIVE62)
     C                   EVAL      CA = 'XY'
     C                   EXSR      SHOW
     C                   EVAL      CA = CB + 'q'
     C                   EXSR      SHOW
      * A condition on the field: EQ; XLATE of CB into CA: [ZZZ  ][zzz];
      * MOVEL into CB: [ZZZ  ][Mzz]
     C                   EVAL      R = 'NE'
     C                   IF        CB = 'zzz'
     C                   EVAL      R = 'EQ'
     C                   ENDIF
     C     R             DSPLY
     C     'z':'Z'       XLATE     CB            CA
     C                   EXSR      SHOW
     C                   MOVEL     'M'           CB
     C                   EXSR      SHOW
     C                   EVAL      CB = 'zzz'
     C                   ENDFOR
     C                   SETON                                        LR
      * SHOW: displays the two fields
     C     SHOW          BEGSR
     C                   EVAL      R = '[' + CA + '][' + CB + ']'
     C     R             DSPLY
     C                   ENDSR
