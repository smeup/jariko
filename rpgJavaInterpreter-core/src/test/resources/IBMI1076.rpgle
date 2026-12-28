     D S               S             20    INZ('Sch() SchPar()')
     D V               S             20    VARYING INZ('Sch() SchPar()')
     D R               S             20    VARYING
     D F               S             20
     D L               S              5I 0 INZ(0)
     D P               S              5P 0 INZ(0)
     D A               S              5    DIM(3)
     D DS1             DS                  QUALIFIED
     D  F1                            6
     D  F2                            4
     D E               S             10    VARYING
     D W               S             10    VARYING INZ('abcde')
     D N               S             10I 0
     D MSG             S             50
     C                   EVAL      R=%SUBST(S:5:L)
     C                   EVAL      MSG='01 FIX L=0 ['+R+'] '+%CHAR(%LEN(R))
     C     MSG           DSPLY
     C                   EVAL      R=%SUBST(V:5:L)
     C                   EVAL      MSG='02 VAR L=0 ['+R+'] '+%CHAR(%LEN(R))
     C     MSG           DSPLY
     C                   EVAL      F=%SUBST(S:5:L)
     C                   EVAL      MSG='03 TO FIX ['+%TRIM(F)+']'
     C     MSG           DSPLY
     C                   EVAL      L=6
     C                   EVAL      R=%SUBST(S:5:L-5-1)
     C                   EVAL      MSG='04 EXPR ['+R+'] '+%CHAR(%LEN(R))
     C     MSG           DSPLY
     C                   EVAL      R=%SUBST(S:5:P)
     C                   EVAL      MSG='05 PACKED ['+R+'] '+%CHAR(%LEN(R))
     C     MSG           DSPLY
     C                   EVAL      MSG='06 CONC ['+%SUBST(S:5:P)+']'
     C     MSG           DSPLY
     C                   IF        %SUBST(S:5:P)=''
     C                   EVAL      MSG='07 EQ BLANK'
     C                   ELSE
     C                   EVAL      MSG='07 NE BLANK'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      R=%SUBST(S:5:1)
     C                   EVAL      MSG='09 LEN 1 ['+R+'] '+%CHAR(%LEN(R))
     C     MSG           DSPLY
     C                   EVAL      R=%SUBST(S:7)
     C                   EVAL      MSG='10 NO LEN ['+%TRIM(R)+']'
     C     MSG           DSPLY
     C                   EVAL      A(2)='xyz'
     C                   EVAL      R=%SUBST(A(2):2:P)
     C                   EVAL      MSG='11 ARRAY ['+R+'] '+%CHAR(%LEN(R))
     C     MSG           DSPLY
     C                   EVAL      DS1.F1='uvwxyz'
     C                   EVAL      R=%SUBST(DS1.F1:2:P)
     C                   EVAL      MSG='12 DS FIELD ['+R+'] '+%CHAR(%LEN(R))
     C     MSG           DSPLY
     C                   EVAL      R=%SUBST(DS1:2:P)
     C                   EVAL      MSG='13 DS ['+R+'] '+%CHAR(%LEN(R))
     C     MSG           DSPLY
     C                   EVAL      N=%LEN(%SUBST(S:5:P))
     C                   EVAL      MSG='14 LEN '+%CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      MSG='15 TRIM ['+%TRIM(%SUBST(S:5:P))+']'
     C     MSG           DSPLY
     C                   EVAL      N=%SCAN(')':%SUBST(S:5:P))
     C                   EVAL      MSG='16 SCAN '+%CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      R=%SUBST(S:1:P)
     C                   EVAL      MSG='17 START 1 ['+R+'] '+%CHAR(%LEN(R))
     C     MSG           DSPLY
     C                   EVAL      R=%SUBST(S:20:P)
     C                   EVAL      MSG='18 LAST ['+R+'] '+%CHAR(%LEN(R))
     C     MSG           DSPLY
     C                   SETON                                        LR
