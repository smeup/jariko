      * jariko #998: a longer string into a data structure.
      * Run by Ibmi998Test. Lines are 'nn length [content]'.
      * RPG notes: fixed format; D = declarations (DS = data structure, a fixed
      * length string of subfields), C = code; %LEN = length; MOVEL/MOVE copy a
      * string from the left/right, (P) pads; OCCUR picks the current
      * occurrence of a structure declared OCCURS; SETON LR = end of program.
     DPgm              S             21    INZ('IBMI998E')
     DDS1              DS
     D  A                             5
     D  B                             6
     DDS2              DS
     D  C                            20
     DDSL              DS            20
     D  E                             5
     DDSN              DS
     D  N1                            5  0
     D  T1                            3
     DDSO              DS                  OCCURS(2)
     D  O1                            4
     DSTR              S             30
     DVSTR             S             30    VARYING
     DV                S             40    VARYING
     DTxt              S             52
     DInfo             S             40
     C                   EVAL      STR = 'abcdefghijklmnopqrstuvwxyz0123'
     C                   EVAL      VSTR = 'klmnopqrstuvwxyz'
      * 01-04: EVAL cuts or pads to the 11 bytes of DS1
     C                   EVAL      DS1 = STR
     C                   EVAL      V = DS1
     C                   EVAL      Txt = '01 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
     C                   EVAL      DS1 = 'ponmlkjihgfedcba'
     C                   EVAL      V = DS1
     C                   EVAL      Txt = '02 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
     C                   EVAL      DS1 = 'xy'
     C                   EVAL      V = DS1
     C                   EVAL      Txt = '03 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
     C                   EVAL      DS1 = VSTR
     C                   EVAL      V = DS1
     C                   EVAL      Txt = '04 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
      * 05-06: from and to another data structure
     C                   EVAL      DS2 = STR
     C                   EVAL      DS1 = DS2
     C                   EVAL      V = DS1
     C                   EVAL      Txt = '05 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
     C                   EVAL      DS1 = 'ABCDEFGHIJK'
     C                   EVAL      DS2 = DS1
     C                   EVAL      V = DS2
     C                   EVAL      Txt = '06 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
     C                   EVAL      DS1 = 'ABCDEFGHIJK'
      * 07-12: MOVEL and MOVE over the current content
     C                   MOVEL     STR           DS1
     C                   EVAL      V = DS1
     C                   EVAL      Txt = '07 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
     C                   EVAL      DS1 = 'ABCDEFGHIJK'
     C                   MOVE      STR           DS1
     C                   EVAL      V = DS1
     C                   EVAL      Txt = '08 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
     C                   EVAL      DS1 = 'ABCDEFGHIJK'
     C                   MOVEL     'xy'          DS1
     C                   EVAL      V = DS1
     C                   EVAL      Txt = '09 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
     C                   EVAL      DS1 = 'ABCDEFGHIJK'
     C                   MOVE      'xy'          DS1
     C                   EVAL      V = DS1
     C                   EVAL      Txt = '10 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
     C                   EVAL      DS1 = 'ABCDEFGHIJK'
     C                   MOVEL(P)  'xy'          DS1
     C                   EVAL      V = DS1
     C                   EVAL      Txt = '11 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
     C                   EVAL      DS1 = 'ABCDEFGHIJK'
     C                   MOVE(P)   'xy'          DS1
     C                   EVAL      V = DS1
     C                   EVAL      Txt = '12 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
      * 13-15: a declared length, a literal into a zoned subfield
     C                   EVAL      DSL = STR
     C                   EVAL      V = DSL
     C                   EVAL      Txt = '13 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
     C                   EVAL      DSN = '0001234567'
     C                   EVAL      V = DSN
     C                   EVAL      Txt = '14 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
     C                   EVAL      V = %CHAR(N1) + '/' + T1
     C                   EVAL      Txt = '15 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
      * 16-17, 20-21: a string into and from the current occurrence
     C     1             OCCUR     DSO
     C                   EVAL      DSO = STR
     C     2             OCCUR     DSO
     C                   EVAL      DSO = 'zz'
     C     1             OCCUR     DSO
     C                   EVAL      V = O1
     C                   EVAL      Txt = '16 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
     C     2             OCCUR     DSO
     C                   EVAL      V = O1
     C                   EVAL      Txt = '17 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
      * A multiple-occurrence data structure read into a string.
     C     2             OCCUR     DSO
     C                   EVAL      V = DSO
     C                   EVAL      Txt = '20 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
     C     1             OCCUR     DSO
     C                   EVAL      V = DSO
     C                   EVAL      Txt = '21 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
      * A 30 bytes string passed to an 11 bytes data structure.
     C                   EVAL      STR = 'abcdefghijklmnopqrstuvwxyz0123'
      * 18-19: the callee gets 11 bytes, the caller keeps the other 19
     C                   CALL      Pgm
     C                   PARM                    STR
     C                   PARM                    Info
     C                   EVAL      V = %TRIMR(Info)
     C                   EVAL      Txt = '18 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
     C                   EVAL      V = STR
     C                   EVAL      Txt = '19 ' + %CHAR(%LEN(V)) + ' [' + V + ']'
     C     Txt           DSPLY
     C                   SETON                                        LR
