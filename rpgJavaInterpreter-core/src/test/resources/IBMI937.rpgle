      * LOOKUP with HI/LO (and EQ) on ASCEND/DESCEND arrays (jariko #937)
      * Output: name-I<index>-<HI><LO><EQ indicators 21 22 23>
     DA                S              3  0 DIM(5) ASCEND
     DD                S              3  0 DIM(5) DESCEND
     DU                S              3  0 DIM(5) ASCEND
     DI                S              3  0
     DK                S              3  0
     DR                S             40    VARYING
     C                   EVAL      A(1) = 10
     C                   EVAL      A(2) = 20
     C                   EVAL      A(3) = 30
     C                   EVAL      A(4) = 40
     C                   EVAL      A(5) = 50
     C                   EVAL      D(1) = 50
     C                   EVAL      D(2) = 40
     C                   EVAL      D(3) = 30
     C                   EVAL      D(4) = 20
     C                   EVAL      D(5) = 10
     C                   EVAL      U(1) = 10
     C                   EVAL      U(2) = 20
     C                   EVAL      U(3) = 20
     C                   EVAL      U(4) = 30
     C                   EVAL      U(5) = 30
     C                   EVAL      R = 'AHI5S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 5
     C                   SETOFF                                       212223
     C     K             LOOKUP    A(I)                               21
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'AHI5S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 5
     C                   SETOFF                                       212223
     C     K             LOOKUP    A(I)                               21
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'AHI20S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 20
     C                   SETOFF                                       212223
     C     K             LOOKUP    A(I)                               21
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'AHI20S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 20
     C                   SETOFF                                       212223
     C     K             LOOKUP    A(I)                               21
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'AHI25S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 25
     C                   SETOFF                                       212223
     C     K             LOOKUP    A(I)                               21
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'AHI25S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 25
     C                   SETOFF                                       212223
     C     K             LOOKUP    A(I)                               21
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'AHI55S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 55
     C                   SETOFF                                       212223
     C     K             LOOKUP    A(I)                               21
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'AHI55S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 55
     C                   SETOFF                                       212223
     C     K             LOOKUP    A(I)                               21
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'ALO5S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 5
     C                   SETOFF                                       212223
     C     K             LOOKUP    A(I)                                 22
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'ALO5S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 5
     C                   SETOFF                                       212223
     C     K             LOOKUP    A(I)                                 22
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'ALO20S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 20
     C                   SETOFF                                       212223
     C     K             LOOKUP    A(I)                                 22
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'ALO20S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 20
     C                   SETOFF                                       212223
     C     K             LOOKUP    A(I)                                 22
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'ALO25S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 25
     C                   SETOFF                                       212223
     C     K             LOOKUP    A(I)                                 22
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'ALO25S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 25
     C                   SETOFF                                       212223
     C     K             LOOKUP    A(I)                                 22
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'ALO55S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 55
     C                   SETOFF                                       212223
     C     K             LOOKUP    A(I)                                 22
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'ALO55S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 55
     C                   SETOFF                                       212223
     C     K             LOOKUP    A(I)                                 22
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'AHE5S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 5
     C                   SETOFF                                       212223
     C     K             LOOKUP    A(I)                               21  23
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'AHE5S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 5
     C                   SETOFF                                       212223
     C     K             LOOKUP    A(I)                               21  23
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'AHE20S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 20
     C                   SETOFF                                       212223
     C     K             LOOKUP    A(I)                               21  23
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'AHE20S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 20
     C                   SETOFF                                       212223
     C     K             LOOKUP    A(I)                               21  23
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'AHE25S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 25
     C                   SETOFF                                       212223
     C     K             LOOKUP    A(I)                               21  23
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'AHE25S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 25
     C                   SETOFF                                       212223
     C     K             LOOKUP    A(I)                               21  23
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'AHE55S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 55
     C                   SETOFF                                       212223
     C     K             LOOKUP    A(I)                               21  23
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'AHE55S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 55
     C                   SETOFF                                       212223
     C     K             LOOKUP    A(I)                               21  23
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'ALE5S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 5
     C                   SETOFF                                       212223
     C     K             LOOKUP    A(I)                                 2223
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'ALE5S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 5
     C                   SETOFF                                       212223
     C     K             LOOKUP    A(I)                                 2223
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'ALE20S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 20
     C                   SETOFF                                       212223
     C     K             LOOKUP    A(I)                                 2223
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'ALE20S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 20
     C                   SETOFF                                       212223
     C     K             LOOKUP    A(I)                                 2223
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'ALE25S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 25
     C                   SETOFF                                       212223
     C     K             LOOKUP    A(I)                                 2223
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'ALE25S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 25
     C                   SETOFF                                       212223
     C     K             LOOKUP    A(I)                                 2223
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'ALE55S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 55
     C                   SETOFF                                       212223
     C     K             LOOKUP    A(I)                                 2223
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'ALE55S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 55
     C                   SETOFF                                       212223
     C     K             LOOKUP    A(I)                                 2223
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'DHI5S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 5
     C                   SETOFF                                       212223
     C     K             LOOKUP    D(I)                               21
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'DHI5S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 5
     C                   SETOFF                                       212223
     C     K             LOOKUP    D(I)                               21
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'DHI20S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 20
     C                   SETOFF                                       212223
     C     K             LOOKUP    D(I)                               21
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'DHI20S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 20
     C                   SETOFF                                       212223
     C     K             LOOKUP    D(I)                               21
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'DHI25S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 25
     C                   SETOFF                                       212223
     C     K             LOOKUP    D(I)                               21
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'DHI25S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 25
     C                   SETOFF                                       212223
     C     K             LOOKUP    D(I)                               21
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'DHI55S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 55
     C                   SETOFF                                       212223
     C     K             LOOKUP    D(I)                               21
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'DHI55S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 55
     C                   SETOFF                                       212223
     C     K             LOOKUP    D(I)                               21
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'DLO5S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 5
     C                   SETOFF                                       212223
     C     K             LOOKUP    D(I)                                 22
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'DLO5S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 5
     C                   SETOFF                                       212223
     C     K             LOOKUP    D(I)                                 22
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'DLO20S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 20
     C                   SETOFF                                       212223
     C     K             LOOKUP    D(I)                                 22
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'DLO20S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 20
     C                   SETOFF                                       212223
     C     K             LOOKUP    D(I)                                 22
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'DLO25S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 25
     C                   SETOFF                                       212223
     C     K             LOOKUP    D(I)                                 22
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'DLO25S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 25
     C                   SETOFF                                       212223
     C     K             LOOKUP    D(I)                                 22
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'DLO55S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 55
     C                   SETOFF                                       212223
     C     K             LOOKUP    D(I)                                 22
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'DLO55S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 55
     C                   SETOFF                                       212223
     C     K             LOOKUP    D(I)                                 22
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'DHE5S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 5
     C                   SETOFF                                       212223
     C     K             LOOKUP    D(I)                               21  23
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'DHE5S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 5
     C                   SETOFF                                       212223
     C     K             LOOKUP    D(I)                               21  23
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'DHE20S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 20
     C                   SETOFF                                       212223
     C     K             LOOKUP    D(I)                               21  23
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'DHE20S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 20
     C                   SETOFF                                       212223
     C     K             LOOKUP    D(I)                               21  23
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'DHE25S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 25
     C                   SETOFF                                       212223
     C     K             LOOKUP    D(I)                               21  23
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'DHE25S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 25
     C                   SETOFF                                       212223
     C     K             LOOKUP    D(I)                               21  23
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'DHE55S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 55
     C                   SETOFF                                       212223
     C     K             LOOKUP    D(I)                               21  23
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'DHE55S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 55
     C                   SETOFF                                       212223
     C     K             LOOKUP    D(I)                               21  23
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'DLE5S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 5
     C                   SETOFF                                       212223
     C     K             LOOKUP    D(I)                                 2223
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'DLE5S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 5
     C                   SETOFF                                       212223
     C     K             LOOKUP    D(I)                                 2223
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'DLE20S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 20
     C                   SETOFF                                       212223
     C     K             LOOKUP    D(I)                                 2223
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'DLE20S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 20
     C                   SETOFF                                       212223
     C     K             LOOKUP    D(I)                                 2223
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'DLE25S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 25
     C                   SETOFF                                       212223
     C     K             LOOKUP    D(I)                                 2223
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'DLE25S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 25
     C                   SETOFF                                       212223
     C     K             LOOKUP    D(I)                                 2223
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'DLE55S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 55
     C                   SETOFF                                       212223
     C     K             LOOKUP    D(I)                                 2223
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'DLE55S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 55
     C                   SETOFF                                       212223
     C     K             LOOKUP    D(I)                                 2223
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'UHI20S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 20
     C                   SETOFF                                       212223
     C     K             LOOKUP    U(I)                               21
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'UHI20S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 20
     C                   SETOFF                                       212223
     C     K             LOOKUP    U(I)                               21
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'UHI25S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 25
     C                   SETOFF                                       212223
     C     K             LOOKUP    U(I)                               21
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'UHI25S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 25
     C                   SETOFF                                       212223
     C     K             LOOKUP    U(I)                               21
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'UHI30S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 30
     C                   SETOFF                                       212223
     C     K             LOOKUP    U(I)                               21
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'UHI30S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 30
     C                   SETOFF                                       212223
     C     K             LOOKUP    U(I)                               21
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'ULO20S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 20
     C                   SETOFF                                       212223
     C     K             LOOKUP    U(I)                                 22
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'ULO20S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 20
     C                   SETOFF                                       212223
     C     K             LOOKUP    U(I)                                 22
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'ULO25S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 25
     C                   SETOFF                                       212223
     C     K             LOOKUP    U(I)                                 22
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'ULO25S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 25
     C                   SETOFF                                       212223
     C     K             LOOKUP    U(I)                                 22
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'ULO30S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 30
     C                   SETOFF                                       212223
     C     K             LOOKUP    U(I)                                 22
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'ULO30S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 30
     C                   SETOFF                                       212223
     C     K             LOOKUP    U(I)                                 22
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'UHE20S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 20
     C                   SETOFF                                       212223
     C     K             LOOKUP    U(I)                               21  23
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'UHE20S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 20
     C                   SETOFF                                       212223
     C     K             LOOKUP    U(I)                               21  23
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'UHE25S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 25
     C                   SETOFF                                       212223
     C     K             LOOKUP    U(I)                               21  23
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'UHE25S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 25
     C                   SETOFF                                       212223
     C     K             LOOKUP    U(I)                               21  23
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'UHE30S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 30
     C                   SETOFF                                       212223
     C     K             LOOKUP    U(I)                               21  23
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'UHE30S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 30
     C                   SETOFF                                       212223
     C     K             LOOKUP    U(I)                               21  23
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'ULE20S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 20
     C                   SETOFF                                       212223
     C     K             LOOKUP    U(I)                                 2223
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'ULE20S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 20
     C                   SETOFF                                       212223
     C     K             LOOKUP    U(I)                                 2223
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'ULE25S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 25
     C                   SETOFF                                       212223
     C     K             LOOKUP    U(I)                                 2223
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'ULE25S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 25
     C                   SETOFF                                       212223
     C     K             LOOKUP    U(I)                                 2223
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'ULE30S1'
     C                   EVAL      I = 1
     C                   EVAL      K = 30
     C                   SETOFF                                       212223
     C     K             LOOKUP    U(I)                                 2223
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   EVAL      R = 'ULE30S3'
     C                   EVAL      I = 3
     C                   EVAL      K = 30
     C                   SETOFF                                       212223
     C     K             LOOKUP    U(I)                                 2223
     C                   EVAL      R = R+'-I'+%CHAR(I)+'-'+*IN21+*IN22+*IN23
     C     R             DSPLY
     C                   SETON                                        LR
