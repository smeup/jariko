      * jariko #998: a procedure changes its parameter and, directly, a byte of
      * the caller variable after it. Run by Ibmi998Test.
      * RPG notes: PR declares a procedure, P is its start and end, PI its
      * parameters, passed by reference; %SUBST = a part of a string.
     D Tail            PR
     D  Arg                           4
     D S               S             10
     D Txt             S             52
      * The procedure changes the first 4 bytes and byte 9
     C                   EVAL      S = '0123456789'
     C                   CALLP     Tail(S)
     C                   EVAL      Txt = '04 [' + S + ']'
     C     Txt           DSPLY
     C                   SETON                                        LR
     PTail             B
     DTail             PI
     D  Arg                           4
     C                   EVAL      Arg = 'zz'
     C                   EVAL      %SUBST(S : 9 : 1) = 'X'
     PTail             E
