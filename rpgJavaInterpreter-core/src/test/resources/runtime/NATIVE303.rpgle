      * NATIVE303: EVAL of whole data structures. A structure into
      * another (a copy, issue #978: a later change of one is not seen
      * in the other; cut or completed with blanks to the target);
      * a string into a structure (new storage of the characters,
      * completed with blanks, a longer string cut: issue 998); a
      * structure into a fixed, a shorter and a varying string (all
      * its characters: packed bytes and the length a varying subfield
      * stores before its data, issue #971, copied as they are).
      * Run by NativeRuntimeTest.wholeStructureEval, which expects the
      * same output on both runtimes and checks which statements of
      * the main program run on the old runtime.
      * 
      * RPG notes: fixed format, D = declarations (DS = data
      * structure, the lines under it its fields, which share its
      * storage; S = standalone variable; 5 0 = zoned number of 5
      * digits, 0 decimals; 5P 2 = packed, 2 of them decimal; VARYING
      * = a string with a current length; LIKEDS(X) = a structure with
      * the fields of X, named X2.F). C = code: EVAL
      * assigns, DSPLY shows the value the test checks, %CHAR = a
      * number as text, %LEN = length, SETON LR = end of program.
     DDS1              DS
     D  CF                            3    INZ('abc')
     D  CN                            5  0 INZ(123)
     D  CP                            5P 2 INZ(-1.5)
     DDS7              DS                  LIKEDS(DS1)
     DDS8              DS                  LIKEDS(DS1)
     DLNG              DS
     D  L1                            6
     D  L2                           20
     DSHT              DS
     D  S1                            4
     DDSV              DS
     D  VF                           10    VARYING
     D  VT                            3
     DDSW              DS                  LIKEDS(DSV)
     DSTR              S             30
     DSHORT            S              5
     DVAR              S             40    VARYING
     DR                S             60    VARYING
      * DS7 = DS1 gives DS7 a copy of DS1: CF = 'xyz' is not seen in
      * DS7.CF. Expected: abc
     C                   EVAL      DS7 = DS1
     C                   EVAL      CF = 'xyz'
     C     DS7.CF        DSPLY
      * DS8 = DS7 copies DS7 ('abc'): changes of DS7 are seen in
      * neither DS8 nor DS1. Expected: abc xyz two 123
     C                   EVAL      DS8.CF = 'new'
     C                   EVAL      DS8 = DS7
     C                   EVAL      DS7.CF = 'two'
     C                   EVAL      DS7.CN = DS7.CN + 1
     C                   EVAL      R = DS8.CF + ' ' + CF + ' ' + DS7.CF
     C                   EVAL      R = R + ' ' + %CHAR(CN)
     C     R             DSPLY
      * A structure itself: nothing changes. Expected: xyz
     C                   EVAL      DS1 = DS1
     C     CF            DSPLY
      * DS1 into a string and back into DS8 (new storage: CP = 7.25
      * does not change it): the packed bytes are copied as they are.
      * Expected: xyz 123 -1.50 7.25
     C                   EVAL      STR = DS1
     C                   EVAL      DS8 = STR
     C                   EVAL      CP = 7.25
     C                   EVAL      R = DS8.CF + ' ' + %CHAR(DS8.CN) + ' '
     C                   EVAL      R = R + %CHAR(DS8.CP) + ' ' + %CHAR(CP)
     C     R             DSPLY
      * Into a shorter string, cut: Expected: xyz00
     C                   EVAL      SHORT = DS1
     C     SHORT         DSPLY
      * Into a varying string: the length of the storage of DS1 (11),
      * then of DS8, which kept its 11 characters when it got the 30
      * of STR (issue 998). Expected: 11 11
     C                   EVAL      VAR = DS1
     C                   EVAL      R = %CHAR(%LEN(VAR)) + ' '
     C                   EVAL      VAR = DS8
     C                   EVAL      R = R + %CHAR(%LEN(VAR))
     C     R             DSPLY
      * A literal into DS7 (new storage: DS1 keeps 'xyz'), its packed
      * field blank (read as 0), then a blank string into it.
      * Expected: lit 42 0 xyz 0
     C                   EVAL      DS7 = 'lit00042'
     C                   EVAL      R = DS7.CF + ' ' + %CHAR(DS7.CN) + ' '
     C                   EVAL      R = R + %CHAR(DS7.CP) + ' ' + CF
     C                   EVAL      DS7 = ' '
     C                   EVAL      R = R + ' ' + %CHAR(DS7.CN)
     C     R             DSPLY
      * A shorter structure into a longer one: LNG gets the 4 blanks of
      * SHT and 22 more; S1 changed after is not seen. Expected: 27
      * blanks, then 26
     C                   EVAL      LNG = SHT
     C                   EVAL      S1 = 'abcd'
     C                   EVAL      VAR = LNG
     C                   EVAL      R = VAR + ' ' + %CHAR(%LEN(VAR))
     C     R             DSPLY
      * A string into SHT: LNG keeps its blanks. Expected: 27 blanks,
      * then zz
     C                   EVAL      SHT = 'zz'
     C                   EVAL      VAR = LNG
     C                   EVAL      R = VAR + ' ' + S1
     C     R             DSPLY
      * A varying subfield: its stored length travels with the
      * structure, through a string, into DSW. Expected: hi|xyz|2
     C                   EVAL      VF = 'hi'
     C                   EVAL      VT = 'xyz'
     C                   EVAL      STR = DSV
     C                   EVAL      DSW = STR
     C                   EVAL      R = DSW.VF + '|' + DSW.VT + '|'
     C                   EVAL      R = R + %CHAR(%LEN(DSW.VF))
     C     R             DSPLY
     C                   SETON                                        LR
