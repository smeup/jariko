      * Local variables of a procedure start from their initial value at
      * every call, even when the previous call changed them in place.
      * From the second call on they are copied from a template recorded
      * at the first call: the copy must not share anything with it.
      * Run by NativeRuntimeTest, with the native runtime off and on: the
      * output must be the same (the expected values are in the comments).
      * RPG notes: fixed format, D = declarations (S = standalone, DS =
      * data structure, its fields follow it; the number = length, then
      * the decimals; PR/PI = prototype and interface of a procedure, the
      * lines after them are its parameters), C = code, P ... B / P ... E
      * = start and end of a procedure. INZ = initial value, DIM(n) = array
      * of n elements. EVAL = assignment, %SUBST(X:1:3) = 'XYZ' changes the
      * first 3 characters of X, %CHAR = number as text, DSPLY = displayed
      * output (what the test checks), RETURN = value of the procedure,
      * SETON LR = end.
     D R               S              5  0
     D PROC            PR             5  0
     D  pN                            5  0 VALUE
      * Two calls: each one displays the initial values, then changes them
     C                   EVAL      R = PROC(1)
     C                   DSPLY                   R
     C                   EVAL      R = PROC(2)
     C                   DSPLY                   R
     C                   SETON                                        LR
      * Displays its variables (ABCDEFGHIJ|AAA|HELLO|7|0 at every call),
      * changes all of them and returns the counter: 1, then 2
     P PROC            B
     D PROC            PI             5  0
     D  pN                            5  0 VALUE
     D TXT             S             10    INZ('ABCDEFGHIJ')
     D ARR             S              3    DIM(3) INZ('AAA')
     D CNT             S              5  0
     D W               S             40
     D DS              DS
     D  F1                            5    INZ('HELLO')
     D  F2                            3  0 INZ(7)
     C                   EVAL      W = TXT + '|' + ARR(1) + '|' + F1 + '|' +
     C                                 %CHAR(F2) + '|' + %CHAR(CNT)
     C     W             DSPLY
     C                   EVAL      %SUBST(TXT:1:3) = 'XYZ'
     C                   EVAL      %SUBST(ARR(1):1:1) = 'Q'
     C                   EVAL      F1 = 'WORLD'
     C                   EVAL      F2 = F2 + pN
     C                   EVAL      CNT = CNT + pN
     C                   RETURN    CNT
     P PROC            E
