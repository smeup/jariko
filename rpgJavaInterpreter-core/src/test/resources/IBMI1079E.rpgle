     D P0              S              5P 2
     D Z0              S              5S 2
     D N0              S             10I 0
     D C0              S              5
     D A0              S              3    DIM(2)
     D OUT             S             50
     C     *ENTRY        PLIST
     C                   PARM                    P1
     C                   PARM                    Z1
     C                   PARM                    N1
     C     C1            PARM                    C2
     C                   PARM                    A1
     C                   PARM                    OUT
     C     *LIKE         DEFINE    P0            P1
     C     *LIKE         DEFINE    Z0            Z1
     C     *LIKE         DEFINE    N0            N1
     C     *LIKE         DEFINE    C0            C1
     C     *LIKE         DEFINE    A0            A1
     C     *LIKE         DEFINE    C0            C2
     C                   IF        %PARMS>0
     C                   EVAL      OUT=%CHAR(P1)+'/'+%CHAR(Z1)+'/'+%CHAR(N1)
     C                   EVAL      OUT=%TRIM(OUT)+'/'+C1+'/'+C2+'/'+A1
     C                   EVAL      P1=P1+1
     C                   EVAL      Z1=Z1-1
     C                   EVAL      N1=N1+1
     C                   EVAL      C1='new'
     C                   ENDIF
     C                   RETURN
