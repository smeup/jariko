      * jariko #1026: %SUBST on the left of EVAL, fixed and varying
      * strings. Value longer, equal, shorter; with and without length.
      * The number after ] is the current length of a varying string.
     DS10              S             10
     DV10              S             10    VARYING
     DW10              S             10    VARYING
     DC3               S              3
     DC10              S             10
     DI                S             10I 0
     DL                S             10I 0
     DPS               S              5P 0
     DZL               S              3S 0
     DE                S              3
     DMSG              S             52
      * 01 fixed: longer, start 1
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      %SUBST(S10:1:2)='1234'
     C                   EVAL      MSG='01 ['+S10+']'
     C     MSG           DSPLY
      * 02 fixed: longer, middle
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      %SUBST(S10:4:2)='1234'
     C                   EVAL      MSG='02 ['+S10+']'
     C     MSG           DSPLY
      * 03 fixed: longer, last char
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      %SUBST(S10:10:1)='1234'
     C                   EVAL      MSG='03 ['+S10+']'
     C     MSG           DSPLY
      * 04 fixed: longer, up to the end
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      %SUBST(S10:8:3)='12345'
     C                   EVAL      MSG='04 ['+S10+']'
     C     MSG           DSPLY
      * 05 fixed: equal
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      %SUBST(S10:4:2)='12'
     C                   EVAL      MSG='05 ['+S10+']'
     C     MSG           DSPLY
      * 06 fixed: shorter
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      %SUBST(S10:4:4)='1'
     C                   EVAL      MSG='06 ['+S10+']'
     C     MSG           DSPLY
      * 07 fixed: whole field, longer
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      %SUBST(S10:1:10)='123456789012'
     C                   EVAL      MSG='07 ['+S10+']'
     C     MSG           DSPLY
      * 08 fixed: no length, longer
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      %SUBST(S10:8)='12345'
     C                   EVAL      MSG='08 ['+S10+']'
     C     MSG           DSPLY
      * 09 fixed: no length, equal
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      %SUBST(S10:8)='123'
     C                   EVAL      MSG='09 ['+S10+']'
     C     MSG           DSPLY
      * 10 fixed: no length, shorter
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      %SUBST(S10:4)='1'
     C                   EVAL      MSG='10 ['+S10+']'
     C     MSG           DSPLY
      * 11 fixed: no length, start 1
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      %SUBST(S10:1)='1'
     C                   EVAL      MSG='11 ['+S10+']'
     C     MSG           DSPLY
      * 12 fixed: empty literal
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      %SUBST(S10:4:2)=''
     C                   EVAL      MSG='12 ['+S10+']'
     C     MSG           DSPLY
      * 13 fixed: empty literal no length
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      %SUBST(S10:4)=''
     C                   EVAL      MSG='13 ['+S10+']'
     C     MSG           DSPLY
      * 14 fixed: start and length integers
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      I=3
     C                   EVAL      L=2
     C                   EVAL      %SUBST(S10:I:L)='1234'
     C                   EVAL      MSG='14 ['+S10+']'
     C     MSG           DSPLY
      * 15 fixed: packed start, zoned length
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      PS=3
     C                   EVAL      ZL=2
     C                   EVAL      %SUBST(S10:PS:ZL)='1234'
     C                   EVAL      MSG='15 ['+S10+']'
     C     MSG           DSPLY
      * 16 fixed: start and length expressions
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      I=3
     C                   EVAL      L=2
     C                   EVAL      %SUBST(S10:I+1:L*2-1)='12345'
     C                   EVAL      MSG='16 ['+S10+']'
     C     MSG           DSPLY
      * 17 fixed: no length, start variable
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      I=3
     C                   EVAL      L=2
     C                   EVAL      %SUBST(S10:I)='123456789'
     C                   EVAL      MSG='17 ['+S10+']'
     C     MSG           DSPLY
      * 18 fixed: value from a longer field
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      C3='XYZ'
     C                   EVAL      %SUBST(S10:2:1)=C3
     C                   EVAL      MSG='18 ['+S10+']'
     C     MSG           DSPLY
      * 19 fixed: value from a varying
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      W10='1234'
     C                   EVAL      %SUBST(S10:2:2)=W10
     C                   EVAL      MSG='19 ['+S10+']'
     C     MSG           DSPLY
      * 20 fixed: value from a shorter varying
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      W10='1'
     C                   EVAL      %SUBST(S10:2:3)=W10
     C                   EVAL      MSG='20 ['+S10+']'
     C     MSG           DSPLY
      * 21 fixed: value from an empty varying
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      W10=''
     C                   EVAL      %SUBST(S10:2:3)=W10
     C                   EVAL      MSG='21 ['+S10+']'
     C     MSG           DSPLY
      * 22 fixed: concatenation
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      C3='XYZ'
     C                   EVAL      %SUBST(S10:2:4)=C3+'12'+C3
     C                   EVAL      MSG='22 ['+S10+']'
     C     MSG           DSPLY
      * 23 fixed: concatenation no length
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      C3='XYZ'
     C                   EVAL      %SUBST(S10:7)=C3+'12'+C3
     C                   EVAL      MSG='23 ['+S10+']'
     C     MSG           DSPLY
      * 24 fixed: concatenation, shorter
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      %SUBST(S10:2:4)='X'+'1'
     C                   EVAL      MSG='24 ['+S10+']'
     C     MSG           DSPLY
      * 25 fixed: %TRIM of a field
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      C10='  1234'
     C                   EVAL      %SUBST(S10:2:2)=%TRIM(C10)
     C                   EVAL      MSG='25 ['+S10+']'
     C     MSG           DSPLY
      * 26 fixed: %CHAR of a number
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      I=12345
     C                   EVAL      %SUBST(S10:2:2)=%CHAR(I)
     C                   EVAL      MSG='26 ['+S10+']'
     C     MSG           DSPLY
      * 27 fixed: itself
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      %SUBST(S10:4:3)=S10
     C                   EVAL      MSG='27 ['+S10+']'
     C     MSG           DSPLY
      * 28 fixed: itself, overlap to the right
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      %SUBST(S10:2:5)=%SUBST(S10:1:5)
     C                   EVAL      MSG='28 ['+S10+']'
     C     MSG           DSPLY
      * 29 fixed: itself, overlap to the left
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      %SUBST(S10:1:5)=%SUBST(S10:2:6)
     C                   EVAL      MSG='29 ['+S10+']'
     C     MSG           DSPLY
      * 30 fixed: itself, no length
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      %SUBST(S10:3)=S10
     C                   EVAL      MSG='30 ['+S10+']'
     C     MSG           DSPLY
      * 31 fixed: length 0
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      L=0
     C                   EVAL      %SUBST(S10:2:L)='XY'
     C                   EVAL      MSG='31 ['+S10+']'
     C     MSG           DSPLY
      * 32 varying: longer, start 1
     C                   EVAL      V10='HELLO'
     C                   EVAL      %SUBST(V10:1:1)='XY'
     C                   EVAL      MSG='32 ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 33 varying: longer, middle
     C                   EVAL      V10='HELLO'
     C                   EVAL      %SUBST(V10:2:2)='1234'
     C                   EVAL      MSG='33 ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 34 varying: longer, up to the end
     C                   EVAL      V10='HELLO'
     C                   EVAL      %SUBST(V10:4:2)='1234'
     C                   EVAL      MSG='34 ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 35 varying: equal
     C                   EVAL      V10='HELLO'
     C                   EVAL      %SUBST(V10:2:2)='12'
     C                   EVAL      MSG='35 ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 36 varying: shorter
     C                   EVAL      V10='HELLO'
     C                   EVAL      %SUBST(V10:2:3)='1'
     C                   EVAL      MSG='36 ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 37 varying: whole string, longer
     C                   EVAL      V10='HELLO'
     C                   EVAL      %SUBST(V10:1:5)='1234567'
     C                   EVAL      MSG='37 ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 38 varying: no length, longer
     C                   EVAL      V10='HELLO'
     C                   EVAL      %SUBST(V10:4)='12345'
     C                   EVAL      MSG='38 ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 39 varying: no length, much longer
     C                   EVAL      V10='HELLO'
     C                   EVAL      %SUBST(V10:1)='123456789012'
     C                   EVAL      MSG='39 ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 40 varying: no length, equal
     C                   EVAL      V10='HELLO'
     C                   EVAL      %SUBST(V10:4)='12'
     C                   EVAL      MSG='40 ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 41 varying: no length, shorter
     C                   EVAL      V10='HELLO'
     C                   EVAL      %SUBST(V10:3)='1'
     C                   EVAL      MSG='41 ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 42 varying: no length, start 1
     C                   EVAL      V10='HELLO'
     C                   EVAL      %SUBST(V10:1)='1'
     C                   EVAL      MSG='42 ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 43 varying: empty literal
     C                   EVAL      V10='HELLO'
     C                   EVAL      %SUBST(V10:2:2)=''
     C                   EVAL      MSG='43 ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 44 varying: empty literal no length
     C                   EVAL      V10='HELLO'
     C                   EVAL      %SUBST(V10:2)=''
     C                   EVAL      MSG='44 ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 45 varying: start and length variables
     C                   EVAL      V10='HELLO'
     C                   EVAL      I=3
     C                   EVAL      L=2
     C                   EVAL      %SUBST(V10:I:L)='1234'
     C                   EVAL      MSG='45 ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 46 varying: concatenation
     C                   EVAL      V10='HELLO'
     C                   EVAL      C3='XYZ'
     C                   EVAL      %SUBST(V10:2:2)=C3+C3
     C                   EVAL      MSG='46 ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 47 varying: itself
     C                   EVAL      V10='HELLO'
     C                   EVAL      %SUBST(V10:2:2)=V10
     C                   EVAL      MSG='47 ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 48 varying: length 0
     C                   EVAL      V10='HELLO'
     C                   EVAL      L=0
     C                   EVAL      %SUBST(V10:2:L)='XY'
     C                   EVAL      MSG='48 ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 49 varying: full (10), longer
     C                   EVAL      V10='ABCDEFGHIJ'
     C                   EVAL      %SUBST(V10:9:1)='1234'
     C                   EVAL      MSG='49 ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
     C                   SETON                                        LR
