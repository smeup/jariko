      * jariko #1026: %SUBST on the left of EVAL: range outside the
      * string, by variables. OK = no error, 100 = status 00100,
      * ERR = another status; then the string after the statement.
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
     DARR              S              4    DIM(3)
     DDS1              DS
     D F1                             4
     D F2                             4
     DMSG              S             52
      * 01 fixed: start 0
     C                   EVAL      E='OK '
     C                   MONITOR
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      I=0
     C                   EVAL      L=2
     C                   EVAL      %SUBST(S10:I:L)='XYZ'
     C                   ON-ERROR  00100
     C                   EVAL      E='100'
     C                   ON-ERROR
     C                   EVAL      E='ERR'
     C                   ENDMON
     C                   EVAL      MSG='01 '+E+' ['+S10+']'
     C     MSG           DSPLY
      * 02 fixed: start -1
     C                   EVAL      E='OK '
     C                   MONITOR
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      I=-1
     C                   EVAL      L=2
     C                   EVAL      %SUBST(S10:I:L)='XYZ'
     C                   ON-ERROR  00100
     C                   EVAL      E='100'
     C                   ON-ERROR
     C                   EVAL      E='ERR'
     C                   ENDMON
     C                   EVAL      MSG='02 '+E+' ['+S10+']'
     C     MSG           DSPLY
      * 03 fixed: length -1
     C                   EVAL      E='OK '
     C                   MONITOR
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      I=2
     C                   EVAL      L=-1
     C                   EVAL      %SUBST(S10:I:L)='XYZ'
     C                   ON-ERROR  00100
     C                   EVAL      E='100'
     C                   ON-ERROR
     C                   EVAL      E='ERR'
     C                   ENDMON
     C                   EVAL      MSG='03 '+E+' ['+S10+']'
     C     MSG           DSPLY
      * 04 fixed: last char past the end
     C                   EVAL      E='OK '
     C                   MONITOR
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      I=9
     C                   EVAL      L=3
     C                   EVAL      %SUBST(S10:I:L)='XYZ'
     C                   ON-ERROR  00100
     C                   EVAL      E='100'
     C                   ON-ERROR
     C                   EVAL      E='ERR'
     C                   ENDMON
     C                   EVAL      MSG='04 '+E+' ['+S10+']'
     C     MSG           DSPLY
      * 05 fixed: start at end + 1
     C                   EVAL      E='OK '
     C                   MONITOR
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      I=11
     C                   EVAL      L=1
     C                   EVAL      %SUBST(S10:I:L)='XYZ'
     C                   ON-ERROR  00100
     C                   EVAL      E='100'
     C                   ON-ERROR
     C                   EVAL      E='ERR'
     C                   ENDMON
     C                   EVAL      MSG='05 '+E+' ['+S10+']'
     C     MSG           DSPLY
      * 06 fixed: start at end + 1, length 0
     C                   EVAL      E='OK '
     C                   MONITOR
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      I=11
     C                   EVAL      L=0
     C                   EVAL      %SUBST(S10:I:L)='XYZ'
     C                   ON-ERROR  00100
     C                   EVAL      E='100'
     C                   ON-ERROR
     C                   EVAL      E='ERR'
     C                   ENDMON
     C                   EVAL      MSG='06 '+E+' ['+S10+']'
     C     MSG           DSPLY
      * 07 fixed: start at end + 2, length 0
     C                   EVAL      E='OK '
     C                   MONITOR
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      I=12
     C                   EVAL      L=0
     C                   EVAL      %SUBST(S10:I:L)='XYZ'
     C                   ON-ERROR  00100
     C                   EVAL      E='100'
     C                   ON-ERROR
     C                   EVAL      E='ERR'
     C                   ENDMON
     C                   EVAL      MSG='07 '+E+' ['+S10+']'
     C     MSG           DSPLY
      * 08 fixed: start 0, length 0
     C                   EVAL      E='OK '
     C                   MONITOR
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      I=0
     C                   EVAL      L=0
     C                   EVAL      %SUBST(S10:I:L)='XYZ'
     C                   ON-ERROR  00100
     C                   EVAL      E='100'
     C                   ON-ERROR
     C                   EVAL      E='ERR'
     C                   ENDMON
     C                   EVAL      MSG='08 '+E+' ['+S10+']'
     C     MSG           DSPLY
      * 09 fixed: length more than the string
     C                   EVAL      E='OK '
     C                   MONITOR
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      I=1
     C                   EVAL      L=11
     C                   EVAL      %SUBST(S10:I:L)='XYZ'
     C                   ON-ERROR  00100
     C                   EVAL      E='100'
     C                   ON-ERROR
     C                   EVAL      E='ERR'
     C                   ENDMON
     C                   EVAL      MSG='09 '+E+' ['+S10+']'
     C     MSG           DSPLY
      * 10 fixed, no length: start 0
     C                   EVAL      E='OK '
     C                   MONITOR
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      I=0
     C                   EVAL      L=0
     C                   EVAL      %SUBST(S10:I)='XYZ'
     C                   ON-ERROR  00100
     C                   EVAL      E='100'
     C                   ON-ERROR
     C                   EVAL      E='ERR'
     C                   ENDMON
     C                   EVAL      MSG='10 '+E+' ['+S10+']'
     C     MSG           DSPLY
      * 11 fixed, no length: start at end + 1
     C                   EVAL      E='OK '
     C                   MONITOR
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      I=11
     C                   EVAL      L=0
     C                   EVAL      %SUBST(S10:I)='XYZ'
     C                   ON-ERROR  00100
     C                   EVAL      E='100'
     C                   ON-ERROR
     C                   EVAL      E='ERR'
     C                   ENDMON
     C                   EVAL      MSG='11 '+E+' ['+S10+']'
     C     MSG           DSPLY
      * 12 fixed, no length: start at end + 2
     C                   EVAL      E='OK '
     C                   MONITOR
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      I=12
     C                   EVAL      L=0
     C                   EVAL      %SUBST(S10:I)='XYZ'
     C                   ON-ERROR  00100
     C                   EVAL      E='100'
     C                   ON-ERROR
     C                   EVAL      E='ERR'
     C                   ENDMON
     C                   EVAL      MSG='12 '+E+' ['+S10+']'
     C     MSG           DSPLY
      * 13 varying: start 0
     C                   EVAL      E='OK '
     C                   MONITOR
     C                   EVAL      V10='HELLO'
     C                   EVAL      I=0
     C                   EVAL      L=2
     C                   EVAL      %SUBST(V10:I:L)='XYZ'
     C                   ON-ERROR  00100
     C                   EVAL      E='100'
     C                   ON-ERROR
     C                   EVAL      E='ERR'
     C                   ENDMON
     C                   EVAL      MSG='13 '+E+' ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 14 varying: length -1
     C                   EVAL      E='OK '
     C                   MONITOR
     C                   EVAL      V10='HELLO'
     C                   EVAL      I=2
     C                   EVAL      L=-1
     C                   EVAL      %SUBST(V10:I:L)='XYZ'
     C                   ON-ERROR  00100
     C                   EVAL      E='100'
     C                   ON-ERROR
     C                   EVAL      E='ERR'
     C                   ENDMON
     C                   EVAL      MSG='14 '+E+' ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 15 varying: past the current length
     C                   EVAL      E='OK '
     C                   MONITOR
     C                   EVAL      V10='HELLO'
     C                   EVAL      I=4
     C                   EVAL      L=3
     C                   EVAL      %SUBST(V10:I:L)='XYZ'
     C                   ON-ERROR  00100
     C                   EVAL      E='100'
     C                   ON-ERROR
     C                   EVAL      E='ERR'
     C                   ENDMON
     C                   EVAL      MSG='15 '+E+' ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 16 varying: start at current + 1
     C                   EVAL      E='OK '
     C                   MONITOR
     C                   EVAL      V10='HELLO'
     C                   EVAL      I=6
     C                   EVAL      L=1
     C                   EVAL      %SUBST(V10:I:L)='XYZ'
     C                   ON-ERROR  00100
     C                   EVAL      E='100'
     C                   ON-ERROR
     C                   EVAL      E='ERR'
     C                   ENDMON
     C                   EVAL      MSG='16 '+E+' ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 17 varying: current + 1, length 0
     C                   EVAL      E='OK '
     C                   MONITOR
     C                   EVAL      V10='HELLO'
     C                   EVAL      I=6
     C                   EVAL      L=0
     C                   EVAL      %SUBST(V10:I:L)='XYZ'
     C                   ON-ERROR  00100
     C                   EVAL      E='100'
     C                   ON-ERROR
     C                   EVAL      E='ERR'
     C                   ENDMON
     C                   EVAL      MSG='17 '+E+' ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 18 varying: current + 2, length 0
     C                   EVAL      E='OK '
     C                   MONITOR
     C                   EVAL      V10='HELLO'
     C                   EVAL      I=7
     C                   EVAL      L=0
     C                   EVAL      %SUBST(V10:I:L)='XYZ'
     C                   ON-ERROR  00100
     C                   EVAL      E='100'
     C                   ON-ERROR
     C                   EVAL      E='ERR'
     C                   ENDMON
     C                   EVAL      MSG='18 '+E+' ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 19 varying: past the maximum length
     C                   EVAL      E='OK '
     C                   MONITOR
     C                   EVAL      V10='HELLO'
     C                   EVAL      I=9
     C                   EVAL      L=3
     C                   EVAL      %SUBST(V10:I:L)='XYZ'
     C                   ON-ERROR  00100
     C                   EVAL      E='100'
     C                   ON-ERROR
     C                   EVAL      E='ERR'
     C                   ENDMON
     C                   EVAL      MSG='19 '+E+' ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 20 varying, no length: start 0
     C                   EVAL      E='OK '
     C                   MONITOR
     C                   EVAL      V10='HELLO'
     C                   EVAL      I=0
     C                   EVAL      L=0
     C                   EVAL      %SUBST(V10:I)='XYZ'
     C                   ON-ERROR  00100
     C                   EVAL      E='100'
     C                   ON-ERROR
     C                   EVAL      E='ERR'
     C                   ENDMON
     C                   EVAL      MSG='20 '+E+' ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 21 varying, no length: start at current + 1
     C                   EVAL      E='OK '
     C                   MONITOR
     C                   EVAL      V10='HELLO'
     C                   EVAL      I=6
     C                   EVAL      L=0
     C                   EVAL      %SUBST(V10:I)='XYZ'
     C                   ON-ERROR  00100
     C                   EVAL      E='100'
     C                   ON-ERROR
     C                   EVAL      E='ERR'
     C                   ENDMON
     C                   EVAL      MSG='21 '+E+' ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 22 varying, no length: start at current + 2
     C                   EVAL      E='OK '
     C                   MONITOR
     C                   EVAL      V10='HELLO'
     C                   EVAL      I=7
     C                   EVAL      L=0
     C                   EVAL      %SUBST(V10:I)='XYZ'
     C                   ON-ERROR  00100
     C                   EVAL      E='100'
     C                   ON-ERROR
     C                   EVAL      E='ERR'
     C                   ENDMON
     C                   EVAL      MSG='22 '+E+' ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 23 varying empty: no length, start 1
     C                   EVAL      E='OK '
     C                   MONITOR
     C                   EVAL      V10=''
     C                   EVAL      I=1
     C                   EVAL      %SUBST(V10:I)='XYZ'
     C                   ON-ERROR  00100
     C                   EVAL      E='100'
     C                   ON-ERROR
     C                   EVAL      E='ERR'
     C                   ENDMON
     C                   EVAL      MSG='23 '+E+' ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 24 varying empty: start 1, length 1
     C                   EVAL      E='OK '
     C                   MONITOR
     C                   EVAL      V10=''
     C                   EVAL      I=1
     C                   EVAL      L=1
     C                   EVAL      %SUBST(V10:I:L)='XYZ'
     C                   ON-ERROR  00100
     C                   EVAL      E='100'
     C                   ON-ERROR
     C                   EVAL      E='ERR'
     C                   ENDMON
     C                   EVAL      MSG='24 '+E+' ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 25 fixed: past the end, *BLANKS
     C                   EVAL      E='OK '
     C                   MONITOR
     C                   EVAL      S10='ABCDEFGHIJ'
     C                   EVAL      I=9
     C                   EVAL      L=3
     C                   EVAL      %SUBST(S10:I:L)=*BLANKS
     C                   ON-ERROR  00100
     C                   EVAL      E='100'
     C                   ON-ERROR
     C                   EVAL      E='ERR'
     C                   ENDMON
     C                   EVAL      MSG='25 '+E+' ['+S10+']'
     C     MSG           DSPLY
      * 26 varying: past the end, *BLANKS
     C                   EVAL      E='OK '
     C                   MONITOR
     C                   EVAL      V10='HELLO'
     C                   EVAL      I=4
     C                   EVAL      L=3
     C                   EVAL      %SUBST(V10:I:L)=*BLANKS
     C                   ON-ERROR  00100
     C                   EVAL      E='100'
     C                   ON-ERROR
     C                   EVAL      E='ERR'
     C                   ENDMON
     C                   EVAL      MSG='26 '+E+' ['+V10+']'
     C                             +%CHAR(%LEN(V10))
     C     MSG           DSPLY
      * 27 element: past the end
     C                   EVAL      E='OK '
     C                   MONITOR
     C                   EVAL      ARR='abcd'
     C                   EVAL      I=3
     C                   EVAL      L=3
     C                   EVAL      %SUBST(ARR(2):I:L)='XYZ'
     C                   ON-ERROR  00100
     C                   EVAL      E='100'
     C                   ON-ERROR
     C                   EVAL      E='ERR'
     C                   ENDMON
     C                   EVAL      MSG='27 '+E+' ['+ARR(2)+'/'+ARR(3)+']'
     C     MSG           DSPLY
      * 28 subfield: past the end
     C                   EVAL      E='OK '
     C                   MONITOR
     C                   EVAL      F1='abcd'
     C                   EVAL      F2='efgh'
     C                   EVAL      I=3
     C                   EVAL      L=3
     C                   EVAL      %SUBST(F1:I:L)='XYZ'
     C                   ON-ERROR  00100
     C                   EVAL      E='100'
     C                   ON-ERROR
     C                   EVAL      E='ERR'
     C                   ENDMON
     C                   EVAL      MSG='28 '+E+' ['+F1+'/'+F2+']'
     C     MSG           DSPLY
     C                   SETON                                        LR
