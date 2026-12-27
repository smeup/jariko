      * A keyed file statement with a KLIST, in a program with a procedure
      * whose data structure has an array subfield with overlays.
      * Run by NativeFileDBTest.klistWithProcedureDataStructure on table
      * NATF457 (keys KY1TST, KY2TST). The native runtime reads the whole
      * program, procedures included, to find the fields of the KLIST.
      * RPG notes: fixed format, F = file declaration (K = keyed), D =
      * declarations (PR = prototype, PI = interface, DS = data structure,
      * DIM = array, OVERLAY = a subfield on the bytes of another), C =
      * code, KLIST/KFLD = a key made of fields, CHAIN 71-72 = indicator
      * set when not found, DSPLY = the output, P B/E = procedure.
     FNATF457   IF   E           K DISK
     D MSG             S             60
     D FILL            PR
     C     KEY           KLIST
     C                   KFLD                    KY1TST
     C                   KFLD                    KY2TST
     C                   EVAL      KY1TST = 'ABC'
     C                   EVAL      KY2TST = 12
     C     KEY           CHAIN     NATF457                            50
     C                   EVAL      MSG = %CHAR(*IN50) + ' ' + DESTST
     C                   DSPLY                   MSG
     C                   CALLP     FILL()
     C                   SETON                                        LR
     PFILL             B
     D FILL            PI
     D                 DS
     D ATT                            9    DIM(3)
     D  ATT_A                         4    OVERLAY(ATT:1)
     D  ATT_V                         5    OVERLAY(ATT:*NEXT)
     D TXT             S             60
     C                   EVAL      ATT_A(2) = 'NAME'
     C                   EVAL      ATT_V(2) = 'VALUE'
     C                   EVAL      TXT = ATT(2)
     C                   DSPLY                   TXT
     PFILL             E
