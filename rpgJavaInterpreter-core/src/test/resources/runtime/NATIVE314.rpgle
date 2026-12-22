      * NATIVE314: a structure read and written after its storage changed.
      * The native runtime keeps the storage (value object) of each
      * structure it reads, instead of looking it up in the symbol table at
      * every statement, until the table holding it changes. Each block below
      * reads and writes fields of a structure (so that its storage is kept),
      * then gives the structure new storage, natively or on the old runtime,
      * then reads and writes its fields again: storage kept too long would
      * show the values from before the change. Run by
      * NativeRuntimeTest.structureStorageKept, which expects the same output
      * on both runtimes.
      *
      * RPG notes: see NATIVE309 (fixed format, D = declarations, DS,
      * QUALIFIED, procedures, DSPLY, SETON LR) and NATIVE312 (CLEAR, OCCURS
      * and OCCUR). 5 0 = a number of 5 digits, no decimals; MOVEL = move a
      * string into the left of the target; *BLANK = all blanks; %CHAR = a
      * number as a string; + joins strings; VALUE = a parameter by value.
     DDS1              DS
     D  A                             5
     D  N                             5  0
     DDS2              DS
     D  B                             5
     D  M                             5  0
     DQ                DS                  QUALIFIED
     D  S                             5
     D  V                             5  0
     DOCC              DS                  OCCURS(3)
     D  ON                            5  0
     DCLR              PR             7  0
     DPUT              PR             7  0
     DRCS              PR             7  0
     D  K                             7  0 VALUE
     DX                S              7  0
     DJ                S              7  0
     DR                S             80    VARYING
      * CLEAR (native): new blank storage. Expected: 12 0 [w    ]
     C                   EVAL      N = 12
     C                   EVAL      A = 'aaa'
     C                   EVAL      X = N
     C                   CLEAR                   DS1
     C                   EVAL      R = %CHAR(X) + ' ' + %CHAR(N)
     C                   EVAL      A = 'w'
     C                   EVAL      R = R + ' [' + A + ']'
     C     R             DSPLY
      * MOVEL of a string, EVAL DS = string (new storage).
      * Expected: 77 m 42 p
     C                   EVAL      X = N
     C                   MOVEL     'mmmmm00077'  DS1
     C                   EVAL      R = %CHAR(N) + ' ' + A
     C                   EVAL      DS1 = 'ppppp00042'
     C                   EVAL      R = R + ' ' + %CHAR(N) + ' ' + A
     C     R             DSPLY
      * EVAL DS1 = DS2: DS1 gets a new copy of DS2 (issue 978), so
      * writing M (of DS2) is not seen in N (of DS1), which must be
      * read from the new storage. Expected: 5 5 bbb
     C                   EVAL      M = 5
     C                   EVAL      B = 'bbb'
     C                   EVAL      X = N
     C                   EVAL      DS1 = DS2
     C                   EVAL      R = %CHAR(N)
     C                   EVAL      M = 9
     C                   EVAL      R = R + ' ' + %CHAR(N) + ' ' + A
     C     R             DSPLY
      * EVAL DS1 = *BLANK, handed to the old runtime or not, gives
      * new storage too; then CLEAR DS2. Expected: [ ] [  ] 0
     C                   EVAL      N = 3
     C                   EVAL      DS1 = *BLANK
     C                   EVAL      R = '[' + %TRIM(A) + ' ]'
     C                   EVAL      R = R + ' [' + %SUBST(DS1:6:2) + ']'
     C                   CLEAR                   DS2
     C                   EVAL      R = R + ' ' + %CHAR(M)
     C     R             DSPLY
      * Procedures: CLR clears DS1 and Q, PUT moves a string into DS1
      * and Q, both structures of the program; the main program then
      * reads their new storage. Expected: 0 0 0 55 66 put
     C                   EVAL      N = 4
     C                   EVAL      Q.V = 8
     C                   EVAL      X = N + Q.V
     C                   EVAL      J = CLR()
     C                   EVAL      R = %CHAR(J) + ' ' + %CHAR(N)
     C                   EVAL      R = R + ' ' + %CHAR(Q.V)
     C                   EVAL      J = PUT()
     C                   EVAL      R = R + ' ' + %CHAR(N) + ' ' + %CHAR(Q.V)
     C                   EVAL      R = R + ' ' + Q.S
     C     R             DSPLY
      * Recursion: RCS(3) calls RCS(2) ... RCS(0); each call writes
      * K into DS1 and Q, clears them below 2 and gives back the sum
      * of what it reads after the inner call. Expected: 3 3 3
     C                   EVAL      J = RCS(3)
     C                   EVAL      R = %CHAR(J) + ' ' + %CHAR(N)
     C                   EVAL      R = R + ' ' + %CHAR(Q.V)
     C     R             DSPLY
      * OCC: each OCCUR picks another copy of the structure; CLEAR
      * clears the current one. Expected: 1 2 3 0 2
     C     1             OCCUR     OCC
     C                   EVAL      ON = 1
     C     2             OCCUR     OCC
     C                   EVAL      ON = 2
     C     3             OCCUR     OCC
     C                   EVAL      ON = 3
     C     1             OCCUR     OCC
     C                   EVAL      R = %CHAR(ON)
     C     2             OCCUR     OCC
     C                   EVAL      R = R + ' ' + %CHAR(ON)
     C     3             OCCUR     OCC
     C                   EVAL      R = R + ' ' + %CHAR(ON)
     C                   CLEAR                   OCC
     C                   EVAL      R = R + ' ' + %CHAR(ON)
     C     2             OCCUR     OCC
     C                   EVAL      R = R + ' ' + %CHAR(ON)
     C     R             DSPLY
     C                   SETON                                        LR
      * CLR: clears DS1 and Q (new storage for both), gives 0
     PCLR              B
     DCLR              PI             7  0
     C                   EVAL      N = N + 1
     C                   CLEAR                   DS1
     C                   CLEAR                   Q
     C                   RETURN    N
     PCLR              E
      * PUT: N = 55 and Q.V = 66 through new storage, gives 0
     PPUT              B
     DPUT              PI             7  0
     C                   EVAL      X = N + Q.V
     C                   MOVEL     'ppppp00055'  DS1
     C                   EVAL      Q = 'put  00066'
     C                   RETURN    0
     PPUT              E
      * RCS(K): N and Q.V = K, then RCS(K - 1); after it, K < 2 clears
      * both, else they are set to K again; gives back N, so the outer
      * call sees what the inner ones left: RCS(3) = 3, N = Q.V = 3
     PRCS              B
     DRCS              PI             7  0
     D  K                             7  0 VALUE
     DT                S              7  0
     C                   EVAL      N = K
     C                   EVAL      Q.V = K
     C                   IF        K > 0
     C                   EVAL      T = RCS(K - 1)
     C                   ENDIF
     C                   IF        K < 2
     C                   CLEAR                   DS1
     C                   CLEAR                   Q
     C                   ELSE
     C                   MOVEL     'rrrrr'       DS1
     C                   EVAL      N = K
     C                   EVAL      Q.V = K
     C                   ENDIF
     C                   RETURN    N
     PRCS              E
