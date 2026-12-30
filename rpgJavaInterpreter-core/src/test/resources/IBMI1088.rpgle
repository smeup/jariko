      * IBMI1088: %EDITC with every edit code on numbers with and
      * without decimals: a zero without decimals prints 0 with codes
      * A, C, J and L (jariko issue 1088).
      * Run by Ibmi1088Test.editCodes.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * field, P = packed, S 0 = zoned, I = integer, U = unsigned,
      * then length and decimals); C = code. %EDITC writes a number as
      * text, as the edit code in its second argument says. Each case
      * shows its result between [ ] with DSPLY, and has the expected
      * one in its comment.
     D M               S             52
     D V               S             30    VARYING
     D P10             S              1P 0
     D P50             S              5P 0
     D Z30             S              3S 0
     D P150            S             15P 0
     D I10             S             10I 0
     D U5              S              5U 0
     D P72             S              7P 2
     D P33             S              3P 3
     C                   EVAL      P10 = 0
      * K001 %EDITC(P10:'1') of 0 [0]
     C                   EVAL      V = %EDITC(P10:'1')
     C                   EVAL      M = 'K001 [' + V + ']'
     C     M             DSPLY
      * K002 %EDITC(P10:'2') of 0 [ ]
     C                   EVAL      V = %EDITC(P10:'2')
     C                   EVAL      M = 'K002 [' + V + ']'
     C     M             DSPLY
      * K003 %EDITC(P10:'3') of 0 [0]
     C                   EVAL      V = %EDITC(P10:'3')
     C                   EVAL      M = 'K003 [' + V + ']'
     C     M             DSPLY
      * K004 %EDITC(P10:'4') of 0 [ ]
     C                   EVAL      V = %EDITC(P10:'4')
     C                   EVAL      M = 'K004 [' + V + ']'
     C     M             DSPLY
      * K005 %EDITC(P10:'A') of 0 [0  ]
     C                   EVAL      V = %EDITC(P10:'A')
     C                   EVAL      M = 'K005 [' + V + ']'
     C     M             DSPLY
      * K006 %EDITC(P10:'B') of 0 [   ]
     C                   EVAL      V = %EDITC(P10:'B')
     C                   EVAL      M = 'K006 [' + V + ']'
     C     M             DSPLY
      * K007 %EDITC(P10:'C') of 0 [0  ]
     C                   EVAL      V = %EDITC(P10:'C')
     C                   EVAL      M = 'K007 [' + V + ']'
     C     M             DSPLY
      * K008 %EDITC(P10:'D') of 0 [   ]
     C                   EVAL      V = %EDITC(P10:'D')
     C                   EVAL      M = 'K008 [' + V + ']'
     C     M             DSPLY
      * K009 %EDITC(P10:'J') of 0 [0 ]
     C                   EVAL      V = %EDITC(P10:'J')
     C                   EVAL      M = 'K009 [' + V + ']'
     C     M             DSPLY
      * K010 %EDITC(P10:'K') of 0 [  ]
     C                   EVAL      V = %EDITC(P10:'K')
     C                   EVAL      M = 'K010 [' + V + ']'
     C     M             DSPLY
      * K011 %EDITC(P10:'L') of 0 [0 ]
     C                   EVAL      V = %EDITC(P10:'L')
     C                   EVAL      M = 'K011 [' + V + ']'
     C     M             DSPLY
      * K012 %EDITC(P10:'M') of 0 [  ]
     C                   EVAL      V = %EDITC(P10:'M')
     C                   EVAL      M = 'K012 [' + V + ']'
     C     M             DSPLY
      * K013 %EDITC(P10:'N') of 0 [ 0]
     C                   EVAL      V = %EDITC(P10:'N')
     C                   EVAL      M = 'K013 [' + V + ']'
     C     M             DSPLY
      * K014 %EDITC(P10:'O') of 0 [  ]
     C                   EVAL      V = %EDITC(P10:'O')
     C                   EVAL      M = 'K014 [' + V + ']'
     C     M             DSPLY
      * K015 %EDITC(P10:'P') of 0 [ 0]
     C                   EVAL      V = %EDITC(P10:'P')
     C                   EVAL      M = 'K015 [' + V + ']'
     C     M             DSPLY
      * K016 %EDITC(P10:'Q') of 0 [  ]
     C                   EVAL      V = %EDITC(P10:'Q')
     C                   EVAL      M = 'K016 [' + V + ']'
     C     M             DSPLY
      * K017 %EDITC(P10:'X') of 0 [0]
     C                   EVAL      V = %EDITC(P10:'X')
     C                   EVAL      M = 'K017 [' + V + ']'
     C     M             DSPLY
      * K018 %EDITC(P10:'Z') of 0 [ ]
     C                   EVAL      V = %EDITC(P10:'Z')
     C                   EVAL      M = 'K018 [' + V + ']'
     C     M             DSPLY
     C                   EVAL      P10 = 5
      * K019 %EDITC(P10:'1') of 5 [5]
     C                   EVAL      V = %EDITC(P10:'1')
     C                   EVAL      M = 'K019 [' + V + ']'
     C     M             DSPLY
      * K020 %EDITC(P10:'2') of 5 [5]
     C                   EVAL      V = %EDITC(P10:'2')
     C                   EVAL      M = 'K020 [' + V + ']'
     C     M             DSPLY
      * K021 %EDITC(P10:'3') of 5 [5]
     C                   EVAL      V = %EDITC(P10:'3')
     C                   EVAL      M = 'K021 [' + V + ']'
     C     M             DSPLY
      * K022 %EDITC(P10:'4') of 5 [5]
     C                   EVAL      V = %EDITC(P10:'4')
     C                   EVAL      M = 'K022 [' + V + ']'
     C     M             DSPLY
      * K023 %EDITC(P10:'A') of 5 [5  ]
     C                   EVAL      V = %EDITC(P10:'A')
     C                   EVAL      M = 'K023 [' + V + ']'
     C     M             DSPLY
      * K024 %EDITC(P10:'B') of 5 [5  ]
     C                   EVAL      V = %EDITC(P10:'B')
     C                   EVAL      M = 'K024 [' + V + ']'
     C     M             DSPLY
      * K025 %EDITC(P10:'C') of 5 [5  ]
     C                   EVAL      V = %EDITC(P10:'C')
     C                   EVAL      M = 'K025 [' + V + ']'
     C     M             DSPLY
      * K026 %EDITC(P10:'D') of 5 [5  ]
     C                   EVAL      V = %EDITC(P10:'D')
     C                   EVAL      M = 'K026 [' + V + ']'
     C     M             DSPLY
      * K027 %EDITC(P10:'J') of 5 [5 ]
     C                   EVAL      V = %EDITC(P10:'J')
     C                   EVAL      M = 'K027 [' + V + ']'
     C     M             DSPLY
      * K028 %EDITC(P10:'K') of 5 [5 ]
     C                   EVAL      V = %EDITC(P10:'K')
     C                   EVAL      M = 'K028 [' + V + ']'
     C     M             DSPLY
      * K029 %EDITC(P10:'L') of 5 [5 ]
     C                   EVAL      V = %EDITC(P10:'L')
     C                   EVAL      M = 'K029 [' + V + ']'
     C     M             DSPLY
      * K030 %EDITC(P10:'M') of 5 [5 ]
     C                   EVAL      V = %EDITC(P10:'M')
     C                   EVAL      M = 'K030 [' + V + ']'
     C     M             DSPLY
      * K031 %EDITC(P10:'N') of 5 [ 5]
     C                   EVAL      V = %EDITC(P10:'N')
     C                   EVAL      M = 'K031 [' + V + ']'
     C     M             DSPLY
      * K032 %EDITC(P10:'O') of 5 [ 5]
     C                   EVAL      V = %EDITC(P10:'O')
     C                   EVAL      M = 'K032 [' + V + ']'
     C     M             DSPLY
      * K033 %EDITC(P10:'P') of 5 [ 5]
     C                   EVAL      V = %EDITC(P10:'P')
     C                   EVAL      M = 'K033 [' + V + ']'
     C     M             DSPLY
      * K034 %EDITC(P10:'Q') of 5 [ 5]
     C                   EVAL      V = %EDITC(P10:'Q')
     C                   EVAL      M = 'K034 [' + V + ']'
     C     M             DSPLY
      * K035 %EDITC(P10:'X') of 5 [5]
     C                   EVAL      V = %EDITC(P10:'X')
     C                   EVAL      M = 'K035 [' + V + ']'
     C     M             DSPLY
      * K036 %EDITC(P10:'Z') of 5 [5]
     C                   EVAL      V = %EDITC(P10:'Z')
     C                   EVAL      M = 'K036 [' + V + ']'
     C     M             DSPLY
     C                   EVAL      P10 = -5
      * K037 %EDITC(P10:'1') of -5 [5]
     C                   EVAL      V = %EDITC(P10:'1')
     C                   EVAL      M = 'K037 [' + V + ']'
     C     M             DSPLY
      * K038 %EDITC(P10:'2') of -5 [5]
     C                   EVAL      V = %EDITC(P10:'2')
     C                   EVAL      M = 'K038 [' + V + ']'
     C     M             DSPLY
      * K039 %EDITC(P10:'3') of -5 [5]
     C                   EVAL      V = %EDITC(P10:'3')
     C                   EVAL      M = 'K039 [' + V + ']'
     C     M             DSPLY
      * K040 %EDITC(P10:'4') of -5 [5]
     C                   EVAL      V = %EDITC(P10:'4')
     C                   EVAL      M = 'K040 [' + V + ']'
     C     M             DSPLY
      * K041 %EDITC(P10:'A') of -5 [5CR]
     C                   EVAL      V = %EDITC(P10:'A')
     C                   EVAL      M = 'K041 [' + V + ']'
     C     M             DSPLY
      * K042 %EDITC(P10:'B') of -5 [5CR]
     C                   EVAL      V = %EDITC(P10:'B')
     C                   EVAL      M = 'K042 [' + V + ']'
     C     M             DSPLY
      * K043 %EDITC(P10:'C') of -5 [5CR]
     C                   EVAL      V = %EDITC(P10:'C')
     C                   EVAL      M = 'K043 [' + V + ']'
     C     M             DSPLY
      * K044 %EDITC(P10:'D') of -5 [5CR]
     C                   EVAL      V = %EDITC(P10:'D')
     C                   EVAL      M = 'K044 [' + V + ']'
     C     M             DSPLY
      * K045 %EDITC(P10:'J') of -5 [5-]
     C                   EVAL      V = %EDITC(P10:'J')
     C                   EVAL      M = 'K045 [' + V + ']'
     C     M             DSPLY
      * K046 %EDITC(P10:'K') of -5 [5-]
     C                   EVAL      V = %EDITC(P10:'K')
     C                   EVAL      M = 'K046 [' + V + ']'
     C     M             DSPLY
      * K047 %EDITC(P10:'L') of -5 [5-]
     C                   EVAL      V = %EDITC(P10:'L')
     C                   EVAL      M = 'K047 [' + V + ']'
     C     M             DSPLY
      * K048 %EDITC(P10:'M') of -5 [5-]
     C                   EVAL      V = %EDITC(P10:'M')
     C                   EVAL      M = 'K048 [' + V + ']'
     C     M             DSPLY
      * K049 %EDITC(P10:'N') of -5 [-5]
     C                   EVAL      V = %EDITC(P10:'N')
     C                   EVAL      M = 'K049 [' + V + ']'
     C     M             DSPLY
      * K050 %EDITC(P10:'O') of -5 [-5]
     C                   EVAL      V = %EDITC(P10:'O')
     C                   EVAL      M = 'K050 [' + V + ']'
     C     M             DSPLY
      * K051 %EDITC(P10:'P') of -5 [-5]
     C                   EVAL      V = %EDITC(P10:'P')
     C                   EVAL      M = 'K051 [' + V + ']'
     C     M             DSPLY
      * K052 %EDITC(P10:'Q') of -5 [-5]
     C                   EVAL      V = %EDITC(P10:'Q')
     C                   EVAL      M = 'K052 [' + V + ']'
     C     M             DSPLY
      * K053 %EDITC(P10:'X') of -5 [N]
     C                   EVAL      V = %EDITC(P10:'X')
     C                   EVAL      M = 'K053 [' + V + ']'
     C     M             DSPLY
      * K054 %EDITC(P10:'Z') of -5 [5]
     C                   EVAL      V = %EDITC(P10:'Z')
     C                   EVAL      M = 'K054 [' + V + ']'
     C     M             DSPLY
     C                   EVAL      P50 = 0
      * K055 %EDITC(P50:'1') of 0 [     0]
     C                   EVAL      V = %EDITC(P50:'1')
     C                   EVAL      M = 'K055 [' + V + ']'
     C     M             DSPLY
      * K056 %EDITC(P50:'2') of 0 [      ]
     C                   EVAL      V = %EDITC(P50:'2')
     C                   EVAL      M = 'K056 [' + V + ']'
     C     M             DSPLY
      * K057 %EDITC(P50:'3') of 0 [    0]
     C                   EVAL      V = %EDITC(P50:'3')
     C                   EVAL      M = 'K057 [' + V + ']'
     C     M             DSPLY
      * K058 %EDITC(P50:'4') of 0 [     ]
     C                   EVAL      V = %EDITC(P50:'4')
     C                   EVAL      M = 'K058 [' + V + ']'
     C     M             DSPLY
      * K059 %EDITC(P50:'A') of 0 [     0  ]
     C                   EVAL      V = %EDITC(P50:'A')
     C                   EVAL      M = 'K059 [' + V + ']'
     C     M             DSPLY
      * K060 %EDITC(P50:'B') of 0 [        ]
     C                   EVAL      V = %EDITC(P50:'B')
     C                   EVAL      M = 'K060 [' + V + ']'
     C     M             DSPLY
      * K061 %EDITC(P50:'C') of 0 [    0  ]
     C                   EVAL      V = %EDITC(P50:'C')
     C                   EVAL      M = 'K061 [' + V + ']'
     C     M             DSPLY
      * K062 %EDITC(P50:'D') of 0 [       ]
     C                   EVAL      V = %EDITC(P50:'D')
     C                   EVAL      M = 'K062 [' + V + ']'
     C     M             DSPLY
      * K063 %EDITC(P50:'J') of 0 [     0 ]
     C                   EVAL      V = %EDITC(P50:'J')
     C                   EVAL      M = 'K063 [' + V + ']'
     C     M             DSPLY
      * K064 %EDITC(P50:'K') of 0 [       ]
     C                   EVAL      V = %EDITC(P50:'K')
     C                   EVAL      M = 'K064 [' + V + ']'
     C     M             DSPLY
      * K065 %EDITC(P50:'L') of 0 [    0 ]
     C                   EVAL      V = %EDITC(P50:'L')
     C                   EVAL      M = 'K065 [' + V + ']'
     C     M             DSPLY
      * K066 %EDITC(P50:'M') of 0 [      ]
     C                   EVAL      V = %EDITC(P50:'M')
     C                   EVAL      M = 'K066 [' + V + ']'
     C     M             DSPLY
      * K067 %EDITC(P50:'N') of 0 [      0]
     C                   EVAL      V = %EDITC(P50:'N')
     C                   EVAL      M = 'K067 [' + V + ']'
     C     M             DSPLY
      * K068 %EDITC(P50:'O') of 0 [       ]
     C                   EVAL      V = %EDITC(P50:'O')
     C                   EVAL      M = 'K068 [' + V + ']'
     C     M             DSPLY
      * K069 %EDITC(P50:'P') of 0 [     0]
     C                   EVAL      V = %EDITC(P50:'P')
     C                   EVAL      M = 'K069 [' + V + ']'
     C     M             DSPLY
      * K070 %EDITC(P50:'Q') of 0 [      ]
     C                   EVAL      V = %EDITC(P50:'Q')
     C                   EVAL      M = 'K070 [' + V + ']'
     C     M             DSPLY
      * K071 %EDITC(P50:'X') of 0 [00000]
     C                   EVAL      V = %EDITC(P50:'X')
     C                   EVAL      M = 'K071 [' + V + ']'
     C     M             DSPLY
      * K072 %EDITC(P50:'Z') of 0 [     ]
     C                   EVAL      V = %EDITC(P50:'Z')
     C                   EVAL      M = 'K072 [' + V + ']'
     C     M             DSPLY
     C                   EVAL      P50 = 5
      * K073 %EDITC(P50:'1') of 5 [     5]
     C                   EVAL      V = %EDITC(P50:'1')
     C                   EVAL      M = 'K073 [' + V + ']'
     C     M             DSPLY
      * K074 %EDITC(P50:'2') of 5 [     5]
     C                   EVAL      V = %EDITC(P50:'2')
     C                   EVAL      M = 'K074 [' + V + ']'
     C     M             DSPLY
      * K075 %EDITC(P50:'3') of 5 [    5]
     C                   EVAL      V = %EDITC(P50:'3')
     C                   EVAL      M = 'K075 [' + V + ']'
     C     M             DSPLY
      * K076 %EDITC(P50:'4') of 5 [    5]
     C                   EVAL      V = %EDITC(P50:'4')
     C                   EVAL      M = 'K076 [' + V + ']'
     C     M             DSPLY
      * K077 %EDITC(P50:'A') of 5 [     5  ]
     C                   EVAL      V = %EDITC(P50:'A')
     C                   EVAL      M = 'K077 [' + V + ']'
     C     M             DSPLY
      * K078 %EDITC(P50:'B') of 5 [     5  ]
     C                   EVAL      V = %EDITC(P50:'B')
     C                   EVAL      M = 'K078 [' + V + ']'
     C     M             DSPLY
      * K079 %EDITC(P50:'C') of 5 [    5  ]
     C                   EVAL      V = %EDITC(P50:'C')
     C                   EVAL      M = 'K079 [' + V + ']'
     C     M             DSPLY
      * K080 %EDITC(P50:'D') of 5 [    5  ]
     C                   EVAL      V = %EDITC(P50:'D')
     C                   EVAL      M = 'K080 [' + V + ']'
     C     M             DSPLY
      * K081 %EDITC(P50:'J') of 5 [     5 ]
     C                   EVAL      V = %EDITC(P50:'J')
     C                   EVAL      M = 'K081 [' + V + ']'
     C     M             DSPLY
      * K082 %EDITC(P50:'K') of 5 [     5 ]
     C                   EVAL      V = %EDITC(P50:'K')
     C                   EVAL      M = 'K082 [' + V + ']'
     C     M             DSPLY
      * K083 %EDITC(P50:'L') of 5 [    5 ]
     C                   EVAL      V = %EDITC(P50:'L')
     C                   EVAL      M = 'K083 [' + V + ']'
     C     M             DSPLY
      * K084 %EDITC(P50:'M') of 5 [    5 ]
     C                   EVAL      V = %EDITC(P50:'M')
     C                   EVAL      M = 'K084 [' + V + ']'
     C     M             DSPLY
      * K085 %EDITC(P50:'N') of 5 [      5]
     C                   EVAL      V = %EDITC(P50:'N')
     C                   EVAL      M = 'K085 [' + V + ']'
     C     M             DSPLY
      * K086 %EDITC(P50:'O') of 5 [      5]
     C                   EVAL      V = %EDITC(P50:'O')
     C                   EVAL      M = 'K086 [' + V + ']'
     C     M             DSPLY
      * K087 %EDITC(P50:'P') of 5 [     5]
     C                   EVAL      V = %EDITC(P50:'P')
     C                   EVAL      M = 'K087 [' + V + ']'
     C     M             DSPLY
      * K088 %EDITC(P50:'Q') of 5 [     5]
     C                   EVAL      V = %EDITC(P50:'Q')
     C                   EVAL      M = 'K088 [' + V + ']'
     C     M             DSPLY
      * K089 %EDITC(P50:'X') of 5 [00005]
     C                   EVAL      V = %EDITC(P50:'X')
     C                   EVAL      M = 'K089 [' + V + ']'
     C     M             DSPLY
      * K090 %EDITC(P50:'Z') of 5 [    5]
     C                   EVAL      V = %EDITC(P50:'Z')
     C                   EVAL      M = 'K090 [' + V + ']'
     C     M             DSPLY
     C                   EVAL      P50 = -5
      * K091 %EDITC(P50:'1') of -5 [     5]
     C                   EVAL      V = %EDITC(P50:'1')
     C                   EVAL      M = 'K091 [' + V + ']'
     C     M             DSPLY
      * K092 %EDITC(P50:'2') of -5 [     5]
     C                   EVAL      V = %EDITC(P50:'2')
     C                   EVAL      M = 'K092 [' + V + ']'
     C     M             DSPLY
      * K093 %EDITC(P50:'3') of -5 [    5]
     C                   EVAL      V = %EDITC(P50:'3')
     C                   EVAL      M = 'K093 [' + V + ']'
     C     M             DSPLY
      * K094 %EDITC(P50:'4') of -5 [    5]
     C                   EVAL      V = %EDITC(P50:'4')
     C                   EVAL      M = 'K094 [' + V + ']'
     C     M             DSPLY
      * K095 %EDITC(P50:'A') of -5 [     5CR]
     C                   EVAL      V = %EDITC(P50:'A')
     C                   EVAL      M = 'K095 [' + V + ']'
     C     M             DSPLY
      * K096 %EDITC(P50:'B') of -5 [     5CR]
     C                   EVAL      V = %EDITC(P50:'B')
     C                   EVAL      M = 'K096 [' + V + ']'
     C     M             DSPLY
      * K097 %EDITC(P50:'C') of -5 [    5CR]
     C                   EVAL      V = %EDITC(P50:'C')
     C                   EVAL      M = 'K097 [' + V + ']'
     C     M             DSPLY
      * K098 %EDITC(P50:'D') of -5 [    5CR]
     C                   EVAL      V = %EDITC(P50:'D')
     C                   EVAL      M = 'K098 [' + V + ']'
     C     M             DSPLY
      * K099 %EDITC(P50:'J') of -5 [     5-]
     C                   EVAL      V = %EDITC(P50:'J')
     C                   EVAL      M = 'K099 [' + V + ']'
     C     M             DSPLY
      * K100 %EDITC(P50:'K') of -5 [     5-]
     C                   EVAL      V = %EDITC(P50:'K')
     C                   EVAL      M = 'K100 [' + V + ']'
     C     M             DSPLY
      * K101 %EDITC(P50:'L') of -5 [    5-]
     C                   EVAL      V = %EDITC(P50:'L')
     C                   EVAL      M = 'K101 [' + V + ']'
     C     M             DSPLY
      * K102 %EDITC(P50:'M') of -5 [    5-]
     C                   EVAL      V = %EDITC(P50:'M')
     C                   EVAL      M = 'K102 [' + V + ']'
     C     M             DSPLY
      * K103 %EDITC(P50:'N') of -5 [     -5]
     C                   EVAL      V = %EDITC(P50:'N')
     C                   EVAL      M = 'K103 [' + V + ']'
     C     M             DSPLY
      * K104 %EDITC(P50:'O') of -5 [     -5]
     C                   EVAL      V = %EDITC(P50:'O')
     C                   EVAL      M = 'K104 [' + V + ']'
     C     M             DSPLY
      * K105 %EDITC(P50:'P') of -5 [    -5]
     C                   EVAL      V = %EDITC(P50:'P')
     C                   EVAL      M = 'K105 [' + V + ']'
     C     M             DSPLY
      * K106 %EDITC(P50:'Q') of -5 [    -5]
     C                   EVAL      V = %EDITC(P50:'Q')
     C                   EVAL      M = 'K106 [' + V + ']'
     C     M             DSPLY
      * K107 %EDITC(P50:'X') of -5 [0000N]
     C                   EVAL      V = %EDITC(P50:'X')
     C                   EVAL      M = 'K107 [' + V + ']'
     C     M             DSPLY
      * K108 %EDITC(P50:'Z') of -5 [    5]
     C                   EVAL      V = %EDITC(P50:'Z')
     C                   EVAL      M = 'K108 [' + V + ']'
     C     M             DSPLY
     C                   EVAL      P50 = 1000
      * K109 %EDITC(P50:'1') of 1000 [ 1,000]
     C                   EVAL      V = %EDITC(P50:'1')
     C                   EVAL      M = 'K109 [' + V + ']'
     C     M             DSPLY
      * K110 %EDITC(P50:'2') of 1000 [ 1,000]
     C                   EVAL      V = %EDITC(P50:'2')
     C                   EVAL      M = 'K110 [' + V + ']'
     C     M             DSPLY
      * K111 %EDITC(P50:'3') of 1000 [ 1000]
     C                   EVAL      V = %EDITC(P50:'3')
     C                   EVAL      M = 'K111 [' + V + ']'
     C     M             DSPLY
      * K112 %EDITC(P50:'4') of 1000 [ 1000]
     C                   EVAL      V = %EDITC(P50:'4')
     C                   EVAL      M = 'K112 [' + V + ']'
     C     M             DSPLY
      * K113 %EDITC(P50:'A') of 1000 [ 1,000  ]
     C                   EVAL      V = %EDITC(P50:'A')
     C                   EVAL      M = 'K113 [' + V + ']'
     C     M             DSPLY
      * K114 %EDITC(P50:'B') of 1000 [ 1,000  ]
     C                   EVAL      V = %EDITC(P50:'B')
     C                   EVAL      M = 'K114 [' + V + ']'
     C     M             DSPLY
      * K115 %EDITC(P50:'C') of 1000 [ 1000  ]
     C                   EVAL      V = %EDITC(P50:'C')
     C                   EVAL      M = 'K115 [' + V + ']'
     C     M             DSPLY
      * K116 %EDITC(P50:'D') of 1000 [ 1000  ]
     C                   EVAL      V = %EDITC(P50:'D')
     C                   EVAL      M = 'K116 [' + V + ']'
     C     M             DSPLY
      * K117 %EDITC(P50:'J') of 1000 [ 1,000 ]
     C                   EVAL      V = %EDITC(P50:'J')
     C                   EVAL      M = 'K117 [' + V + ']'
     C     M             DSPLY
      * K118 %EDITC(P50:'K') of 1000 [ 1,000 ]
     C                   EVAL      V = %EDITC(P50:'K')
     C                   EVAL      M = 'K118 [' + V + ']'
     C     M             DSPLY
      * K119 %EDITC(P50:'L') of 1000 [ 1000 ]
     C                   EVAL      V = %EDITC(P50:'L')
     C                   EVAL      M = 'K119 [' + V + ']'
     C     M             DSPLY
      * K120 %EDITC(P50:'M') of 1000 [ 1000 ]
     C                   EVAL      V = %EDITC(P50:'M')
     C                   EVAL      M = 'K120 [' + V + ']'
     C     M             DSPLY
      * K121 %EDITC(P50:'N') of 1000 [  1,000]
     C                   EVAL      V = %EDITC(P50:'N')
     C                   EVAL      M = 'K121 [' + V + ']'
     C     M             DSPLY
      * K122 %EDITC(P50:'O') of 1000 [  1,000]
     C                   EVAL      V = %EDITC(P50:'O')
     C                   EVAL      M = 'K122 [' + V + ']'
     C     M             DSPLY
      * K123 %EDITC(P50:'P') of 1000 [  1000]
     C                   EVAL      V = %EDITC(P50:'P')
     C                   EVAL      M = 'K123 [' + V + ']'
     C     M             DSPLY
      * K124 %EDITC(P50:'Q') of 1000 [  1000]
     C                   EVAL      V = %EDITC(P50:'Q')
     C                   EVAL      M = 'K124 [' + V + ']'
     C     M             DSPLY
      * K125 %EDITC(P50:'X') of 1000 [01000]
     C                   EVAL      V = %EDITC(P50:'X')
     C                   EVAL      M = 'K125 [' + V + ']'
     C     M             DSPLY
      * K126 %EDITC(P50:'Z') of 1000 [ 1000]
     C                   EVAL      V = %EDITC(P50:'Z')
     C                   EVAL      M = 'K126 [' + V + ']'
     C     M             DSPLY
     C                   EVAL      P50 = -1000
      * K127 %EDITC(P50:'1') of -1000 [ 1,000]
     C                   EVAL      V = %EDITC(P50:'1')
     C                   EVAL      M = 'K127 [' + V + ']'
     C     M             DSPLY
      * K128 %EDITC(P50:'2') of -1000 [ 1,000]
     C                   EVAL      V = %EDITC(P50:'2')
     C                   EVAL      M = 'K128 [' + V + ']'
     C     M             DSPLY
      * K129 %EDITC(P50:'3') of -1000 [ 1000]
     C                   EVAL      V = %EDITC(P50:'3')
     C                   EVAL      M = 'K129 [' + V + ']'
     C     M             DSPLY
      * K130 %EDITC(P50:'4') of -1000 [ 1000]
     C                   EVAL      V = %EDITC(P50:'4')
     C                   EVAL      M = 'K130 [' + V + ']'
     C     M             DSPLY
      * K131 %EDITC(P50:'A') of -1000 [ 1,000CR]
     C                   EVAL      V = %EDITC(P50:'A')
     C                   EVAL      M = 'K131 [' + V + ']'
     C     M             DSPLY
      * K132 %EDITC(P50:'B') of -1000 [ 1,000CR]
     C                   EVAL      V = %EDITC(P50:'B')
     C                   EVAL      M = 'K132 [' + V + ']'
     C     M             DSPLY
      * K133 %EDITC(P50:'C') of -1000 [ 1000CR]
     C                   EVAL      V = %EDITC(P50:'C')
     C                   EVAL      M = 'K133 [' + V + ']'
     C     M             DSPLY
      * K134 %EDITC(P50:'D') of -1000 [ 1000CR]
     C                   EVAL      V = %EDITC(P50:'D')
     C                   EVAL      M = 'K134 [' + V + ']'
     C     M             DSPLY
      * K135 %EDITC(P50:'J') of -1000 [ 1,000-]
     C                   EVAL      V = %EDITC(P50:'J')
     C                   EVAL      M = 'K135 [' + V + ']'
     C     M             DSPLY
      * K136 %EDITC(P50:'K') of -1000 [ 1,000-]
     C                   EVAL      V = %EDITC(P50:'K')
     C                   EVAL      M = 'K136 [' + V + ']'
     C     M             DSPLY
      * K137 %EDITC(P50:'L') of -1000 [ 1000-]
     C                   EVAL      V = %EDITC(P50:'L')
     C                   EVAL      M = 'K137 [' + V + ']'
     C     M             DSPLY
      * K138 %EDITC(P50:'M') of -1000 [ 1000-]
     C                   EVAL      V = %EDITC(P50:'M')
     C                   EVAL      M = 'K138 [' + V + ']'
     C     M             DSPLY
      * K139 %EDITC(P50:'N') of -1000 [ -1,000]
     C                   EVAL      V = %EDITC(P50:'N')
     C                   EVAL      M = 'K139 [' + V + ']'
     C     M             DSPLY
      * K140 %EDITC(P50:'O') of -1000 [ -1,000]
     C                   EVAL      V = %EDITC(P50:'O')
     C                   EVAL      M = 'K140 [' + V + ']'
     C     M             DSPLY
      * K141 %EDITC(P50:'P') of -1000 [ -1000]
     C                   EVAL      V = %EDITC(P50:'P')
     C                   EVAL      M = 'K141 [' + V + ']'
     C     M             DSPLY
      * K142 %EDITC(P50:'Q') of -1000 [ -1000]
     C                   EVAL      V = %EDITC(P50:'Q')
     C                   EVAL      M = 'K142 [' + V + ']'
     C     M             DSPLY
      * K144 %EDITC(P50:'Z') of -1000 [ 1000]
     C                   EVAL      V = %EDITC(P50:'Z')
     C                   EVAL      M = 'K144 [' + V + ']'
     C     M             DSPLY
     C                   EVAL      Z30 = 0
      * K145 %EDITC(Z30:'1') of 0 [  0]
     C                   EVAL      V = %EDITC(Z30:'1')
     C                   EVAL      M = 'K145 [' + V + ']'
     C     M             DSPLY
      * K146 %EDITC(Z30:'2') of 0 [   ]
     C                   EVAL      V = %EDITC(Z30:'2')
     C                   EVAL      M = 'K146 [' + V + ']'
     C     M             DSPLY
      * K147 %EDITC(Z30:'3') of 0 [  0]
     C                   EVAL      V = %EDITC(Z30:'3')
     C                   EVAL      M = 'K147 [' + V + ']'
     C     M             DSPLY
      * K148 %EDITC(Z30:'4') of 0 [   ]
     C                   EVAL      V = %EDITC(Z30:'4')
     C                   EVAL      M = 'K148 [' + V + ']'
     C     M             DSPLY
      * K149 %EDITC(Z30:'A') of 0 [  0  ]
     C                   EVAL      V = %EDITC(Z30:'A')
     C                   EVAL      M = 'K149 [' + V + ']'
     C     M             DSPLY
      * K150 %EDITC(Z30:'B') of 0 [     ]
     C                   EVAL      V = %EDITC(Z30:'B')
     C                   EVAL      M = 'K150 [' + V + ']'
     C     M             DSPLY
      * K151 %EDITC(Z30:'C') of 0 [  0  ]
     C                   EVAL      V = %EDITC(Z30:'C')
     C                   EVAL      M = 'K151 [' + V + ']'
     C     M             DSPLY
      * K152 %EDITC(Z30:'D') of 0 [     ]
     C                   EVAL      V = %EDITC(Z30:'D')
     C                   EVAL      M = 'K152 [' + V + ']'
     C     M             DSPLY
      * K153 %EDITC(Z30:'J') of 0 [  0 ]
     C                   EVAL      V = %EDITC(Z30:'J')
     C                   EVAL      M = 'K153 [' + V + ']'
     C     M             DSPLY
      * K154 %EDITC(Z30:'K') of 0 [    ]
     C                   EVAL      V = %EDITC(Z30:'K')
     C                   EVAL      M = 'K154 [' + V + ']'
     C     M             DSPLY
      * K155 %EDITC(Z30:'L') of 0 [  0 ]
     C                   EVAL      V = %EDITC(Z30:'L')
     C                   EVAL      M = 'K155 [' + V + ']'
     C     M             DSPLY
      * K156 %EDITC(Z30:'M') of 0 [    ]
     C                   EVAL      V = %EDITC(Z30:'M')
     C                   EVAL      M = 'K156 [' + V + ']'
     C     M             DSPLY
      * K157 %EDITC(Z30:'N') of 0 [   0]
     C                   EVAL      V = %EDITC(Z30:'N')
     C                   EVAL      M = 'K157 [' + V + ']'
     C     M             DSPLY
      * K158 %EDITC(Z30:'O') of 0 [    ]
     C                   EVAL      V = %EDITC(Z30:'O')
     C                   EVAL      M = 'K158 [' + V + ']'
     C     M             DSPLY
      * K159 %EDITC(Z30:'P') of 0 [   0]
     C                   EVAL      V = %EDITC(Z30:'P')
     C                   EVAL      M = 'K159 [' + V + ']'
     C     M             DSPLY
      * K160 %EDITC(Z30:'Q') of 0 [    ]
     C                   EVAL      V = %EDITC(Z30:'Q')
     C                   EVAL      M = 'K160 [' + V + ']'
     C     M             DSPLY
      * K161 %EDITC(Z30:'X') of 0 [000]
     C                   EVAL      V = %EDITC(Z30:'X')
     C                   EVAL      M = 'K161 [' + V + ']'
     C     M             DSPLY
      * K162 %EDITC(Z30:'Z') of 0 [   ]
     C                   EVAL      V = %EDITC(Z30:'Z')
     C                   EVAL      M = 'K162 [' + V + ']'
     C     M             DSPLY
     C                   EVAL      Z30 = -7
      * K163 %EDITC(Z30:'1') of -7 [  7]
     C                   EVAL      V = %EDITC(Z30:'1')
     C                   EVAL      M = 'K163 [' + V + ']'
     C     M             DSPLY
      * K164 %EDITC(Z30:'2') of -7 [  7]
     C                   EVAL      V = %EDITC(Z30:'2')
     C                   EVAL      M = 'K164 [' + V + ']'
     C     M             DSPLY
      * K165 %EDITC(Z30:'3') of -7 [  7]
     C                   EVAL      V = %EDITC(Z30:'3')
     C                   EVAL      M = 'K165 [' + V + ']'
     C     M             DSPLY
      * K166 %EDITC(Z30:'4') of -7 [  7]
     C                   EVAL      V = %EDITC(Z30:'4')
     C                   EVAL      M = 'K166 [' + V + ']'
     C     M             DSPLY
      * K167 %EDITC(Z30:'A') of -7 [  7CR]
     C                   EVAL      V = %EDITC(Z30:'A')
     C                   EVAL      M = 'K167 [' + V + ']'
     C     M             DSPLY
      * K168 %EDITC(Z30:'B') of -7 [  7CR]
     C                   EVAL      V = %EDITC(Z30:'B')
     C                   EVAL      M = 'K168 [' + V + ']'
     C     M             DSPLY
      * K169 %EDITC(Z30:'C') of -7 [  7CR]
     C                   EVAL      V = %EDITC(Z30:'C')
     C                   EVAL      M = 'K169 [' + V + ']'
     C     M             DSPLY
      * K170 %EDITC(Z30:'D') of -7 [  7CR]
     C                   EVAL      V = %EDITC(Z30:'D')
     C                   EVAL      M = 'K170 [' + V + ']'
     C     M             DSPLY
      * K171 %EDITC(Z30:'J') of -7 [  7-]
     C                   EVAL      V = %EDITC(Z30:'J')
     C                   EVAL      M = 'K171 [' + V + ']'
     C     M             DSPLY
      * K172 %EDITC(Z30:'K') of -7 [  7-]
     C                   EVAL      V = %EDITC(Z30:'K')
     C                   EVAL      M = 'K172 [' + V + ']'
     C     M             DSPLY
      * K173 %EDITC(Z30:'L') of -7 [  7-]
     C                   EVAL      V = %EDITC(Z30:'L')
     C                   EVAL      M = 'K173 [' + V + ']'
     C     M             DSPLY
      * K174 %EDITC(Z30:'M') of -7 [  7-]
     C                   EVAL      V = %EDITC(Z30:'M')
     C                   EVAL      M = 'K174 [' + V + ']'
     C     M             DSPLY
      * K175 %EDITC(Z30:'N') of -7 [  -7]
     C                   EVAL      V = %EDITC(Z30:'N')
     C                   EVAL      M = 'K175 [' + V + ']'
     C     M             DSPLY
      * K176 %EDITC(Z30:'O') of -7 [  -7]
     C                   EVAL      V = %EDITC(Z30:'O')
     C                   EVAL      M = 'K176 [' + V + ']'
     C     M             DSPLY
      * K177 %EDITC(Z30:'P') of -7 [  -7]
     C                   EVAL      V = %EDITC(Z30:'P')
     C                   EVAL      M = 'K177 [' + V + ']'
     C     M             DSPLY
      * K178 %EDITC(Z30:'Q') of -7 [  -7]
     C                   EVAL      V = %EDITC(Z30:'Q')
     C                   EVAL      M = 'K178 [' + V + ']'
     C     M             DSPLY
      * K179 %EDITC(Z30:'X') of -7 [00P]
     C                   EVAL      V = %EDITC(Z30:'X')
     C                   EVAL      M = 'K179 [' + V + ']'
     C     M             DSPLY
      * K180 %EDITC(Z30:'Z') of -7 [  7]
     C                   EVAL      V = %EDITC(Z30:'Z')
     C                   EVAL      M = 'K180 [' + V + ']'
     C     M             DSPLY
     C                   EVAL      P150 = 0
      * K181 %EDITC(P150:'1') of 0 [                  0]
     C                   EVAL      V = %EDITC(P150:'1')
     C                   EVAL      M = 'K181 [' + V + ']'
     C     M             DSPLY
      * K182 %EDITC(P150:'2') of 0 [                   ]
     C                   EVAL      V = %EDITC(P150:'2')
     C                   EVAL      M = 'K182 [' + V + ']'
     C     M             DSPLY
      * K183 %EDITC(P150:'3') of 0 [              0]
     C                   EVAL      V = %EDITC(P150:'3')
     C                   EVAL      M = 'K183 [' + V + ']'
     C     M             DSPLY
      * K184 %EDITC(P150:'4') of 0 [               ]
     C                   EVAL      V = %EDITC(P150:'4')
     C                   EVAL      M = 'K184 [' + V + ']'
     C     M             DSPLY
      * K185 %EDITC(P150:'A') of 0 [                  0  ]
     C                   EVAL      V = %EDITC(P150:'A')
     C                   EVAL      M = 'K185 [' + V + ']'
     C     M             DSPLY
      * K186 %EDITC(P150:'B') of 0 [                     ]
     C                   EVAL      V = %EDITC(P150:'B')
     C                   EVAL      M = 'K186 [' + V + ']'
     C     M             DSPLY
      * K187 %EDITC(P150:'C') of 0 [              0  ]
     C                   EVAL      V = %EDITC(P150:'C')
     C                   EVAL      M = 'K187 [' + V + ']'
     C     M             DSPLY
      * K188 %EDITC(P150:'D') of 0 [                 ]
     C                   EVAL      V = %EDITC(P150:'D')
     C                   EVAL      M = 'K188 [' + V + ']'
     C     M             DSPLY
      * K189 %EDITC(P150:'J') of 0 [                  0 ]
     C                   EVAL      V = %EDITC(P150:'J')
     C                   EVAL      M = 'K189 [' + V + ']'
     C     M             DSPLY
      * K190 %EDITC(P150:'K') of 0 [                    ]
     C                   EVAL      V = %EDITC(P150:'K')
     C                   EVAL      M = 'K190 [' + V + ']'
     C     M             DSPLY
      * K191 %EDITC(P150:'L') of 0 [              0 ]
     C                   EVAL      V = %EDITC(P150:'L')
     C                   EVAL      M = 'K191 [' + V + ']'
     C     M             DSPLY
      * K192 %EDITC(P150:'M') of 0 [                ]
     C                   EVAL      V = %EDITC(P150:'M')
     C                   EVAL      M = 'K192 [' + V + ']'
     C     M             DSPLY
      * K193 %EDITC(P150:'N') of 0 [                   0]
     C                   EVAL      V = %EDITC(P150:'N')
     C                   EVAL      M = 'K193 [' + V + ']'
     C     M             DSPLY
      * K194 %EDITC(P150:'O') of 0 [                    ]
     C                   EVAL      V = %EDITC(P150:'O')
     C                   EVAL      M = 'K194 [' + V + ']'
     C     M             DSPLY
      * K195 %EDITC(P150:'P') of 0 [               0]
     C                   EVAL      V = %EDITC(P150:'P')
     C                   EVAL      M = 'K195 [' + V + ']'
     C     M             DSPLY
      * K196 %EDITC(P150:'Q') of 0 [                ]
     C                   EVAL      V = %EDITC(P150:'Q')
     C                   EVAL      M = 'K196 [' + V + ']'
     C     M             DSPLY
      * K197 %EDITC(P150:'X') of 0 [000000000000000]
     C                   EVAL      V = %EDITC(P150:'X')
     C                   EVAL      M = 'K197 [' + V + ']'
     C     M             DSPLY
      * K198 %EDITC(P150:'Z') of 0 [               ]
     C                   EVAL      V = %EDITC(P150:'Z')
     C                   EVAL      M = 'K198 [' + V + ']'
     C     M             DSPLY
     C                   EVAL      P150 = -1000000
      * K199 %EDITC(P150:'1') of -1000000 [          1,000,000]
     C                   EVAL      V = %EDITC(P150:'1')
     C                   EVAL      M = 'K199 [' + V + ']'
     C     M             DSPLY
      * K200 %EDITC(P150:'2') of -1000000 [          1,000,000]
     C                   EVAL      V = %EDITC(P150:'2')
     C                   EVAL      M = 'K200 [' + V + ']'
     C     M             DSPLY
      * K201 %EDITC(P150:'3') of -1000000 [        1000000]
     C                   EVAL      V = %EDITC(P150:'3')
     C                   EVAL      M = 'K201 [' + V + ']'
     C     M             DSPLY
      * K202 %EDITC(P150:'4') of -1000000 [        1000000]
     C                   EVAL      V = %EDITC(P150:'4')
     C                   EVAL      M = 'K202 [' + V + ']'
     C     M             DSPLY
      * K203 %EDITC(P150:'A') of -1000000 [          1,000,000CR]
     C                   EVAL      V = %EDITC(P150:'A')
     C                   EVAL      M = 'K203 [' + V + ']'
     C     M             DSPLY
      * K204 %EDITC(P150:'B') of -1000000 [          1,000,000CR]
     C                   EVAL      V = %EDITC(P150:'B')
     C                   EVAL      M = 'K204 [' + V + ']'
     C     M             DSPLY
      * K205 %EDITC(P150:'C') of -1000000 [        1000000CR]
     C                   EVAL      V = %EDITC(P150:'C')
     C                   EVAL      M = 'K205 [' + V + ']'
     C     M             DSPLY
      * K206 %EDITC(P150:'D') of -1000000 [        1000000CR]
     C                   EVAL      V = %EDITC(P150:'D')
     C                   EVAL      M = 'K206 [' + V + ']'
     C     M             DSPLY
      * K207 %EDITC(P150:'J') of -1000000 [          1,000,000-]
     C                   EVAL      V = %EDITC(P150:'J')
     C                   EVAL      M = 'K207 [' + V + ']'
     C     M             DSPLY
      * K208 %EDITC(P150:'K') of -1000000 [          1,000,000-]
     C                   EVAL      V = %EDITC(P150:'K')
     C                   EVAL      M = 'K208 [' + V + ']'
     C     M             DSPLY
      * K209 %EDITC(P150:'L') of -1000000 [        1000000-]
     C                   EVAL      V = %EDITC(P150:'L')
     C                   EVAL      M = 'K209 [' + V + ']'
     C     M             DSPLY
      * K210 %EDITC(P150:'M') of -1000000 [        1000000-]
     C                   EVAL      V = %EDITC(P150:'M')
     C                   EVAL      M = 'K210 [' + V + ']'
     C     M             DSPLY
      * K211 %EDITC(P150:'N') of -1000000 [          -1,000,000]
     C                   EVAL      V = %EDITC(P150:'N')
     C                   EVAL      M = 'K211 [' + V + ']'
     C     M             DSPLY
      * K212 %EDITC(P150:'O') of -1000000 [          -1,000,000]
     C                   EVAL      V = %EDITC(P150:'O')
     C                   EVAL      M = 'K212 [' + V + ']'
     C     M             DSPLY
      * K213 %EDITC(P150:'P') of -1000000 [        -1000000]
     C                   EVAL      V = %EDITC(P150:'P')
     C                   EVAL      M = 'K213 [' + V + ']'
     C     M             DSPLY
      * K214 %EDITC(P150:'Q') of -1000000 [        -1000000]
     C                   EVAL      V = %EDITC(P150:'Q')
     C                   EVAL      M = 'K214 [' + V + ']'
     C     M             DSPLY
      * K216 %EDITC(P150:'Z') of -1000000 [        1000000]
     C                   EVAL      V = %EDITC(P150:'Z')
     C                   EVAL      M = 'K216 [' + V + ']'
     C     M             DSPLY
     C                   EVAL      I10 = 0
      * K217 %EDITC(I10:'1') of 0 [            0]
     C                   EVAL      V = %EDITC(I10:'1')
     C                   EVAL      M = 'K217 [' + V + ']'
     C     M             DSPLY
      * K218 %EDITC(I10:'2') of 0 [             ]
     C                   EVAL      V = %EDITC(I10:'2')
     C                   EVAL      M = 'K218 [' + V + ']'
     C     M             DSPLY
      * K219 %EDITC(I10:'3') of 0 [         0]
     C                   EVAL      V = %EDITC(I10:'3')
     C                   EVAL      M = 'K219 [' + V + ']'
     C     M             DSPLY
      * K220 %EDITC(I10:'4') of 0 [          ]
     C                   EVAL      V = %EDITC(I10:'4')
     C                   EVAL      M = 'K220 [' + V + ']'
     C     M             DSPLY
      * K221 %EDITC(I10:'A') of 0 [            0  ]
     C                   EVAL      V = %EDITC(I10:'A')
     C                   EVAL      M = 'K221 [' + V + ']'
     C     M             DSPLY
      * K222 %EDITC(I10:'B') of 0 [               ]
     C                   EVAL      V = %EDITC(I10:'B')
     C                   EVAL      M = 'K222 [' + V + ']'
     C     M             DSPLY
      * K223 %EDITC(I10:'C') of 0 [         0  ]
     C                   EVAL      V = %EDITC(I10:'C')
     C                   EVAL      M = 'K223 [' + V + ']'
     C     M             DSPLY
      * K224 %EDITC(I10:'D') of 0 [            ]
     C                   EVAL      V = %EDITC(I10:'D')
     C                   EVAL      M = 'K224 [' + V + ']'
     C     M             DSPLY
      * K225 %EDITC(I10:'J') of 0 [            0 ]
     C                   EVAL      V = %EDITC(I10:'J')
     C                   EVAL      M = 'K225 [' + V + ']'
     C     M             DSPLY
      * K226 %EDITC(I10:'K') of 0 [              ]
     C                   EVAL      V = %EDITC(I10:'K')
     C                   EVAL      M = 'K226 [' + V + ']'
     C     M             DSPLY
      * K227 %EDITC(I10:'L') of 0 [         0 ]
     C                   EVAL      V = %EDITC(I10:'L')
     C                   EVAL      M = 'K227 [' + V + ']'
     C     M             DSPLY
      * K228 %EDITC(I10:'M') of 0 [           ]
     C                   EVAL      V = %EDITC(I10:'M')
     C                   EVAL      M = 'K228 [' + V + ']'
     C     M             DSPLY
      * K229 %EDITC(I10:'N') of 0 [             0]
     C                   EVAL      V = %EDITC(I10:'N')
     C                   EVAL      M = 'K229 [' + V + ']'
     C     M             DSPLY
      * K230 %EDITC(I10:'O') of 0 [              ]
     C                   EVAL      V = %EDITC(I10:'O')
     C                   EVAL      M = 'K230 [' + V + ']'
     C     M             DSPLY
      * K231 %EDITC(I10:'P') of 0 [          0]
     C                   EVAL      V = %EDITC(I10:'P')
     C                   EVAL      M = 'K231 [' + V + ']'
     C     M             DSPLY
      * K232 %EDITC(I10:'Q') of 0 [           ]
     C                   EVAL      V = %EDITC(I10:'Q')
     C                   EVAL      M = 'K232 [' + V + ']'
     C     M             DSPLY
      * K233 %EDITC(I10:'X') of 0 [0000000000]
     C                   EVAL      V = %EDITC(I10:'X')
     C                   EVAL      M = 'K233 [' + V + ']'
     C     M             DSPLY
      * K234 %EDITC(I10:'Z') of 0 [          ]
     C                   EVAL      V = %EDITC(I10:'Z')
     C                   EVAL      M = 'K234 [' + V + ']'
     C     M             DSPLY
     C                   EVAL      I10 = -5
      * K235 %EDITC(I10:'1') of -5 [            5]
     C                   EVAL      V = %EDITC(I10:'1')
     C                   EVAL      M = 'K235 [' + V + ']'
     C     M             DSPLY
      * K236 %EDITC(I10:'2') of -5 [            5]
     C                   EVAL      V = %EDITC(I10:'2')
     C                   EVAL      M = 'K236 [' + V + ']'
     C     M             DSPLY
      * K237 %EDITC(I10:'3') of -5 [         5]
     C                   EVAL      V = %EDITC(I10:'3')
     C                   EVAL      M = 'K237 [' + V + ']'
     C     M             DSPLY
      * K238 %EDITC(I10:'4') of -5 [         5]
     C                   EVAL      V = %EDITC(I10:'4')
     C                   EVAL      M = 'K238 [' + V + ']'
     C     M             DSPLY
      * K239 %EDITC(I10:'A') of -5 [            5CR]
     C                   EVAL      V = %EDITC(I10:'A')
     C                   EVAL      M = 'K239 [' + V + ']'
     C     M             DSPLY
      * K240 %EDITC(I10:'B') of -5 [            5CR]
     C                   EVAL      V = %EDITC(I10:'B')
     C                   EVAL      M = 'K240 [' + V + ']'
     C     M             DSPLY
      * K241 %EDITC(I10:'C') of -5 [         5CR]
     C                   EVAL      V = %EDITC(I10:'C')
     C                   EVAL      M = 'K241 [' + V + ']'
     C     M             DSPLY
      * K242 %EDITC(I10:'D') of -5 [         5CR]
     C                   EVAL      V = %EDITC(I10:'D')
     C                   EVAL      M = 'K242 [' + V + ']'
     C     M             DSPLY
      * K243 %EDITC(I10:'J') of -5 [            5-]
     C                   EVAL      V = %EDITC(I10:'J')
     C                   EVAL      M = 'K243 [' + V + ']'
     C     M             DSPLY
      * K244 %EDITC(I10:'K') of -5 [            5-]
     C                   EVAL      V = %EDITC(I10:'K')
     C                   EVAL      M = 'K244 [' + V + ']'
     C     M             DSPLY
      * K245 %EDITC(I10:'L') of -5 [         5-]
     C                   EVAL      V = %EDITC(I10:'L')
     C                   EVAL      M = 'K245 [' + V + ']'
     C     M             DSPLY
      * K246 %EDITC(I10:'M') of -5 [         5-]
     C                   EVAL      V = %EDITC(I10:'M')
     C                   EVAL      M = 'K246 [' + V + ']'
     C     M             DSPLY
      * K247 %EDITC(I10:'N') of -5 [            -5]
     C                   EVAL      V = %EDITC(I10:'N')
     C                   EVAL      M = 'K247 [' + V + ']'
     C     M             DSPLY
      * K248 %EDITC(I10:'O') of -5 [            -5]
     C                   EVAL      V = %EDITC(I10:'O')
     C                   EVAL      M = 'K248 [' + V + ']'
     C     M             DSPLY
      * K249 %EDITC(I10:'P') of -5 [         -5]
     C                   EVAL      V = %EDITC(I10:'P')
     C                   EVAL      M = 'K249 [' + V + ']'
     C     M             DSPLY
      * K250 %EDITC(I10:'Q') of -5 [         -5]
     C                   EVAL      V = %EDITC(I10:'Q')
     C                   EVAL      M = 'K250 [' + V + ']'
     C     M             DSPLY
      * K251 %EDITC(I10:'X') of -5 [000000000N]
     C                   EVAL      V = %EDITC(I10:'X')
     C                   EVAL      M = 'K251 [' + V + ']'
     C     M             DSPLY
      * K252 %EDITC(I10:'Z') of -5 [         5]
     C                   EVAL      V = %EDITC(I10:'Z')
     C                   EVAL      M = 'K252 [' + V + ']'
     C     M             DSPLY
     C                   EVAL      U5 = 0
      * K253 %EDITC(U5:'1') of 0 [     0]
     C                   EVAL      V = %EDITC(U5:'1')
     C                   EVAL      M = 'K253 [' + V + ']'
     C     M             DSPLY
      * K254 %EDITC(U5:'2') of 0 [      ]
     C                   EVAL      V = %EDITC(U5:'2')
     C                   EVAL      M = 'K254 [' + V + ']'
     C     M             DSPLY
      * K255 %EDITC(U5:'3') of 0 [    0]
     C                   EVAL      V = %EDITC(U5:'3')
     C                   EVAL      M = 'K255 [' + V + ']'
     C     M             DSPLY
      * K256 %EDITC(U5:'4') of 0 [     ]
     C                   EVAL      V = %EDITC(U5:'4')
     C                   EVAL      M = 'K256 [' + V + ']'
     C     M             DSPLY
      * K257 %EDITC(U5:'A') of 0 [     0  ]
     C                   EVAL      V = %EDITC(U5:'A')
     C                   EVAL      M = 'K257 [' + V + ']'
     C     M             DSPLY
      * K258 %EDITC(U5:'B') of 0 [        ]
     C                   EVAL      V = %EDITC(U5:'B')
     C                   EVAL      M = 'K258 [' + V + ']'
     C     M             DSPLY
      * K259 %EDITC(U5:'C') of 0 [    0  ]
     C                   EVAL      V = %EDITC(U5:'C')
     C                   EVAL      M = 'K259 [' + V + ']'
     C     M             DSPLY
      * K260 %EDITC(U5:'D') of 0 [       ]
     C                   EVAL      V = %EDITC(U5:'D')
     C                   EVAL      M = 'K260 [' + V + ']'
     C     M             DSPLY
      * K261 %EDITC(U5:'J') of 0 [     0 ]
     C                   EVAL      V = %EDITC(U5:'J')
     C                   EVAL      M = 'K261 [' + V + ']'
     C     M             DSPLY
      * K262 %EDITC(U5:'K') of 0 [       ]
     C                   EVAL      V = %EDITC(U5:'K')
     C                   EVAL      M = 'K262 [' + V + ']'
     C     M             DSPLY
      * K263 %EDITC(U5:'L') of 0 [    0 ]
     C                   EVAL      V = %EDITC(U5:'L')
     C                   EVAL      M = 'K263 [' + V + ']'
     C     M             DSPLY
      * K264 %EDITC(U5:'M') of 0 [      ]
     C                   EVAL      V = %EDITC(U5:'M')
     C                   EVAL      M = 'K264 [' + V + ']'
     C     M             DSPLY
      * K265 %EDITC(U5:'N') of 0 [      0]
     C                   EVAL      V = %EDITC(U5:'N')
     C                   EVAL      M = 'K265 [' + V + ']'
     C     M             DSPLY
      * K266 %EDITC(U5:'O') of 0 [       ]
     C                   EVAL      V = %EDITC(U5:'O')
     C                   EVAL      M = 'K266 [' + V + ']'
     C     M             DSPLY
      * K267 %EDITC(U5:'P') of 0 [     0]
     C                   EVAL      V = %EDITC(U5:'P')
     C                   EVAL      M = 'K267 [' + V + ']'
     C     M             DSPLY
      * K268 %EDITC(U5:'Q') of 0 [      ]
     C                   EVAL      V = %EDITC(U5:'Q')
     C                   EVAL      M = 'K268 [' + V + ']'
     C     M             DSPLY
      * K269 %EDITC(U5:'X') of 0 [00000]
     C                   EVAL      V = %EDITC(U5:'X')
     C                   EVAL      M = 'K269 [' + V + ']'
     C     M             DSPLY
      * K270 %EDITC(U5:'Z') of 0 [     ]
     C                   EVAL      V = %EDITC(U5:'Z')
     C                   EVAL      M = 'K270 [' + V + ']'
     C     M             DSPLY
     C                   EVAL      U5 = 5
      * K271 %EDITC(U5:'1') of 5 [     5]
     C                   EVAL      V = %EDITC(U5:'1')
     C                   EVAL      M = 'K271 [' + V + ']'
     C     M             DSPLY
      * K272 %EDITC(U5:'2') of 5 [     5]
     C                   EVAL      V = %EDITC(U5:'2')
     C                   EVAL      M = 'K272 [' + V + ']'
     C     M             DSPLY
      * K273 %EDITC(U5:'3') of 5 [    5]
     C                   EVAL      V = %EDITC(U5:'3')
     C                   EVAL      M = 'K273 [' + V + ']'
     C     M             DSPLY
      * K274 %EDITC(U5:'4') of 5 [    5]
     C                   EVAL      V = %EDITC(U5:'4')
     C                   EVAL      M = 'K274 [' + V + ']'
     C     M             DSPLY
      * K275 %EDITC(U5:'A') of 5 [     5  ]
     C                   EVAL      V = %EDITC(U5:'A')
     C                   EVAL      M = 'K275 [' + V + ']'
     C     M             DSPLY
      * K276 %EDITC(U5:'B') of 5 [     5  ]
     C                   EVAL      V = %EDITC(U5:'B')
     C                   EVAL      M = 'K276 [' + V + ']'
     C     M             DSPLY
      * K277 %EDITC(U5:'C') of 5 [    5  ]
     C                   EVAL      V = %EDITC(U5:'C')
     C                   EVAL      M = 'K277 [' + V + ']'
     C     M             DSPLY
      * K278 %EDITC(U5:'D') of 5 [    5  ]
     C                   EVAL      V = %EDITC(U5:'D')
     C                   EVAL      M = 'K278 [' + V + ']'
     C     M             DSPLY
      * K279 %EDITC(U5:'J') of 5 [     5 ]
     C                   EVAL      V = %EDITC(U5:'J')
     C                   EVAL      M = 'K279 [' + V + ']'
     C     M             DSPLY
      * K280 %EDITC(U5:'K') of 5 [     5 ]
     C                   EVAL      V = %EDITC(U5:'K')
     C                   EVAL      M = 'K280 [' + V + ']'
     C     M             DSPLY
      * K281 %EDITC(U5:'L') of 5 [    5 ]
     C                   EVAL      V = %EDITC(U5:'L')
     C                   EVAL      M = 'K281 [' + V + ']'
     C     M             DSPLY
      * K282 %EDITC(U5:'M') of 5 [    5 ]
     C                   EVAL      V = %EDITC(U5:'M')
     C                   EVAL      M = 'K282 [' + V + ']'
     C     M             DSPLY
      * K283 %EDITC(U5:'N') of 5 [      5]
     C                   EVAL      V = %EDITC(U5:'N')
     C                   EVAL      M = 'K283 [' + V + ']'
     C     M             DSPLY
      * K284 %EDITC(U5:'O') of 5 [      5]
     C                   EVAL      V = %EDITC(U5:'O')
     C                   EVAL      M = 'K284 [' + V + ']'
     C     M             DSPLY
      * K285 %EDITC(U5:'P') of 5 [     5]
     C                   EVAL      V = %EDITC(U5:'P')
     C                   EVAL      M = 'K285 [' + V + ']'
     C     M             DSPLY
      * K286 %EDITC(U5:'Q') of 5 [     5]
     C                   EVAL      V = %EDITC(U5:'Q')
     C                   EVAL      M = 'K286 [' + V + ']'
     C     M             DSPLY
      * K287 %EDITC(U5:'X') of 5 [00005]
     C                   EVAL      V = %EDITC(U5:'X')
     C                   EVAL      M = 'K287 [' + V + ']'
     C     M             DSPLY
      * K288 %EDITC(U5:'Z') of 5 [    5]
     C                   EVAL      V = %EDITC(U5:'Z')
     C                   EVAL      M = 'K288 [' + V + ']'
     C     M             DSPLY
     C                   EVAL      P72 = 0
      * K289 %EDITC(P72:'1') of 0 [      .00]
     C                   EVAL      V = %EDITC(P72:'1')
     C                   EVAL      M = 'K289 [' + V + ']'
     C     M             DSPLY
      * K290 %EDITC(P72:'2') of 0 [         ]
     C                   EVAL      V = %EDITC(P72:'2')
     C                   EVAL      M = 'K290 [' + V + ']'
     C     M             DSPLY
      * K291 %EDITC(P72:'3') of 0 [     .00]
     C                   EVAL      V = %EDITC(P72:'3')
     C                   EVAL      M = 'K291 [' + V + ']'
     C     M             DSPLY
      * K292 %EDITC(P72:'4') of 0 [        ]
     C                   EVAL      V = %EDITC(P72:'4')
     C                   EVAL      M = 'K292 [' + V + ']'
     C     M             DSPLY
      * K293 %EDITC(P72:'A') of 0 [      .00  ]
     C                   EVAL      V = %EDITC(P72:'A')
     C                   EVAL      M = 'K293 [' + V + ']'
     C     M             DSPLY
      * K294 %EDITC(P72:'B') of 0 [           ]
     C                   EVAL      V = %EDITC(P72:'B')
     C                   EVAL      M = 'K294 [' + V + ']'
     C     M             DSPLY
      * K295 %EDITC(P72:'C') of 0 [     .00  ]
     C                   EVAL      V = %EDITC(P72:'C')
     C                   EVAL      M = 'K295 [' + V + ']'
     C     M             DSPLY
      * K296 %EDITC(P72:'D') of 0 [          ]
     C                   EVAL      V = %EDITC(P72:'D')
     C                   EVAL      M = 'K296 [' + V + ']'
     C     M             DSPLY
      * K297 %EDITC(P72:'J') of 0 [      .00 ]
     C                   EVAL      V = %EDITC(P72:'J')
     C                   EVAL      M = 'K297 [' + V + ']'
     C     M             DSPLY
      * K298 %EDITC(P72:'K') of 0 [          ]
     C                   EVAL      V = %EDITC(P72:'K')
     C                   EVAL      M = 'K298 [' + V + ']'
     C     M             DSPLY
      * K299 %EDITC(P72:'L') of 0 [     .00 ]
     C                   EVAL      V = %EDITC(P72:'L')
     C                   EVAL      M = 'K299 [' + V + ']'
     C     M             DSPLY
      * K300 %EDITC(P72:'M') of 0 [         ]
     C                   EVAL      V = %EDITC(P72:'M')
     C                   EVAL      M = 'K300 [' + V + ']'
     C     M             DSPLY
      * K301 %EDITC(P72:'N') of 0 [       .00]
     C                   EVAL      V = %EDITC(P72:'N')
     C                   EVAL      M = 'K301 [' + V + ']'
     C     M             DSPLY
      * K302 %EDITC(P72:'O') of 0 [          ]
     C                   EVAL      V = %EDITC(P72:'O')
     C                   EVAL      M = 'K302 [' + V + ']'
     C     M             DSPLY
      * K303 %EDITC(P72:'P') of 0 [      .00]
     C                   EVAL      V = %EDITC(P72:'P')
     C                   EVAL      M = 'K303 [' + V + ']'
     C     M             DSPLY
      * K304 %EDITC(P72:'Q') of 0 [         ]
     C                   EVAL      V = %EDITC(P72:'Q')
     C                   EVAL      M = 'K304 [' + V + ']'
     C     M             DSPLY
      * K305 %EDITC(P72:'X') of 0 [0000000]
     C                   EVAL      V = %EDITC(P72:'X')
     C                   EVAL      M = 'K305 [' + V + ']'
     C     M             DSPLY
      * K306 %EDITC(P72:'Z') of 0 [       ]
     C                   EVAL      V = %EDITC(P72:'Z')
     C                   EVAL      M = 'K306 [' + V + ']'
     C     M             DSPLY
     C                   EVAL      P72 = 0.07
      * K307 %EDITC(P72:'1') of 0.07 [      .07]
     C                   EVAL      V = %EDITC(P72:'1')
     C                   EVAL      M = 'K307 [' + V + ']'
     C     M             DSPLY
      * K308 %EDITC(P72:'2') of 0.07 [      .07]
     C                   EVAL      V = %EDITC(P72:'2')
     C                   EVAL      M = 'K308 [' + V + ']'
     C     M             DSPLY
      * K309 %EDITC(P72:'3') of 0.07 [     .07]
     C                   EVAL      V = %EDITC(P72:'3')
     C                   EVAL      M = 'K309 [' + V + ']'
     C     M             DSPLY
      * K310 %EDITC(P72:'4') of 0.07 [     .07]
     C                   EVAL      V = %EDITC(P72:'4')
     C                   EVAL      M = 'K310 [' + V + ']'
     C     M             DSPLY
      * K311 %EDITC(P72:'A') of 0.07 [      .07  ]
     C                   EVAL      V = %EDITC(P72:'A')
     C                   EVAL      M = 'K311 [' + V + ']'
     C     M             DSPLY
      * K312 %EDITC(P72:'B') of 0.07 [      .07  ]
     C                   EVAL      V = %EDITC(P72:'B')
     C                   EVAL      M = 'K312 [' + V + ']'
     C     M             DSPLY
      * K313 %EDITC(P72:'C') of 0.07 [     .07  ]
     C                   EVAL      V = %EDITC(P72:'C')
     C                   EVAL      M = 'K313 [' + V + ']'
     C     M             DSPLY
      * K314 %EDITC(P72:'D') of 0.07 [     .07  ]
     C                   EVAL      V = %EDITC(P72:'D')
     C                   EVAL      M = 'K314 [' + V + ']'
     C     M             DSPLY
      * K315 %EDITC(P72:'J') of 0.07 [      .07 ]
     C                   EVAL      V = %EDITC(P72:'J')
     C                   EVAL      M = 'K315 [' + V + ']'
     C     M             DSPLY
      * K316 %EDITC(P72:'K') of 0.07 [      .07 ]
     C                   EVAL      V = %EDITC(P72:'K')
     C                   EVAL      M = 'K316 [' + V + ']'
     C     M             DSPLY
      * K317 %EDITC(P72:'L') of 0.07 [     .07 ]
     C                   EVAL      V = %EDITC(P72:'L')
     C                   EVAL      M = 'K317 [' + V + ']'
     C     M             DSPLY
      * K318 %EDITC(P72:'M') of 0.07 [     .07 ]
     C                   EVAL      V = %EDITC(P72:'M')
     C                   EVAL      M = 'K318 [' + V + ']'
     C     M             DSPLY
      * K319 %EDITC(P72:'N') of 0.07 [       .07]
     C                   EVAL      V = %EDITC(P72:'N')
     C                   EVAL      M = 'K319 [' + V + ']'
     C     M             DSPLY
      * K320 %EDITC(P72:'O') of 0.07 [       .07]
     C                   EVAL      V = %EDITC(P72:'O')
     C                   EVAL      M = 'K320 [' + V + ']'
     C     M             DSPLY
      * K321 %EDITC(P72:'P') of 0.07 [      .07]
     C                   EVAL      V = %EDITC(P72:'P')
     C                   EVAL      M = 'K321 [' + V + ']'
     C     M             DSPLY
      * K322 %EDITC(P72:'Q') of 0.07 [      .07]
     C                   EVAL      V = %EDITC(P72:'Q')
     C                   EVAL      M = 'K322 [' + V + ']'
     C     M             DSPLY
      * K323 %EDITC(P72:'X') of 0.07 [0000007]
     C                   EVAL      V = %EDITC(P72:'X')
     C                   EVAL      M = 'K323 [' + V + ']'
     C     M             DSPLY
      * K324 %EDITC(P72:'Z') of 0.07 [      7]
     C                   EVAL      V = %EDITC(P72:'Z')
     C                   EVAL      M = 'K324 [' + V + ']'
     C     M             DSPLY
     C                   EVAL      P72 = -0.5
      * K325 %EDITC(P72:'1') of -0.5 [      .50]
     C                   EVAL      V = %EDITC(P72:'1')
     C                   EVAL      M = 'K325 [' + V + ']'
     C     M             DSPLY
      * K326 %EDITC(P72:'2') of -0.5 [      .50]
     C                   EVAL      V = %EDITC(P72:'2')
     C                   EVAL      M = 'K326 [' + V + ']'
     C     M             DSPLY
      * K327 %EDITC(P72:'3') of -0.5 [     .50]
     C                   EVAL      V = %EDITC(P72:'3')
     C                   EVAL      M = 'K327 [' + V + ']'
     C     M             DSPLY
      * K328 %EDITC(P72:'4') of -0.5 [     .50]
     C                   EVAL      V = %EDITC(P72:'4')
     C                   EVAL      M = 'K328 [' + V + ']'
     C     M             DSPLY
      * K329 %EDITC(P72:'A') of -0.5 [      .50CR]
     C                   EVAL      V = %EDITC(P72:'A')
     C                   EVAL      M = 'K329 [' + V + ']'
     C     M             DSPLY
      * K330 %EDITC(P72:'B') of -0.5 [      .50CR]
     C                   EVAL      V = %EDITC(P72:'B')
     C                   EVAL      M = 'K330 [' + V + ']'
     C     M             DSPLY
      * K331 %EDITC(P72:'C') of -0.5 [     .50CR]
     C                   EVAL      V = %EDITC(P72:'C')
     C                   EVAL      M = 'K331 [' + V + ']'
     C     M             DSPLY
      * K332 %EDITC(P72:'D') of -0.5 [     .50CR]
     C                   EVAL      V = %EDITC(P72:'D')
     C                   EVAL      M = 'K332 [' + V + ']'
     C     M             DSPLY
      * K333 %EDITC(P72:'J') of -0.5 [      .50-]
     C                   EVAL      V = %EDITC(P72:'J')
     C                   EVAL      M = 'K333 [' + V + ']'
     C     M             DSPLY
      * K334 %EDITC(P72:'K') of -0.5 [      .50-]
     C                   EVAL      V = %EDITC(P72:'K')
     C                   EVAL      M = 'K334 [' + V + ']'
     C     M             DSPLY
      * K335 %EDITC(P72:'L') of -0.5 [     .50-]
     C                   EVAL      V = %EDITC(P72:'L')
     C                   EVAL      M = 'K335 [' + V + ']'
     C     M             DSPLY
      * K336 %EDITC(P72:'M') of -0.5 [     .50-]
     C                   EVAL      V = %EDITC(P72:'M')
     C                   EVAL      M = 'K336 [' + V + ']'
     C     M             DSPLY
      * K337 %EDITC(P72:'N') of -0.5 [      -.50]
     C                   EVAL      V = %EDITC(P72:'N')
     C                   EVAL      M = 'K337 [' + V + ']'
     C     M             DSPLY
      * K338 %EDITC(P72:'O') of -0.5 [      -.50]
     C                   EVAL      V = %EDITC(P72:'O')
     C                   EVAL      M = 'K338 [' + V + ']'
     C     M             DSPLY
      * K339 %EDITC(P72:'P') of -0.5 [     -.50]
     C                   EVAL      V = %EDITC(P72:'P')
     C                   EVAL      M = 'K339 [' + V + ']'
     C     M             DSPLY
      * K340 %EDITC(P72:'Q') of -0.5 [     -.50]
     C                   EVAL      V = %EDITC(P72:'Q')
     C                   EVAL      M = 'K340 [' + V + ']'
     C     M             DSPLY
      * K342 %EDITC(P72:'Z') of -0.5 [     50]
     C                   EVAL      V = %EDITC(P72:'Z')
     C                   EVAL      M = 'K342 [' + V + ']'
     C     M             DSPLY
     C                   EVAL      P72 = -1234.5
      * K343 %EDITC(P72:'1') of -1234.5 [ 1,234.50]
     C                   EVAL      V = %EDITC(P72:'1')
     C                   EVAL      M = 'K343 [' + V + ']'
     C     M             DSPLY
      * K344 %EDITC(P72:'2') of -1234.5 [ 1,234.50]
     C                   EVAL      V = %EDITC(P72:'2')
     C                   EVAL      M = 'K344 [' + V + ']'
     C     M             DSPLY
      * K345 %EDITC(P72:'3') of -1234.5 [ 1234.50]
     C                   EVAL      V = %EDITC(P72:'3')
     C                   EVAL      M = 'K345 [' + V + ']'
     C     M             DSPLY
      * K346 %EDITC(P72:'4') of -1234.5 [ 1234.50]
     C                   EVAL      V = %EDITC(P72:'4')
     C                   EVAL      M = 'K346 [' + V + ']'
     C     M             DSPLY
      * K347 %EDITC(P72:'A') of -1234.5 [ 1,234.50CR]
     C                   EVAL      V = %EDITC(P72:'A')
     C                   EVAL      M = 'K347 [' + V + ']'
     C     M             DSPLY
      * K348 %EDITC(P72:'B') of -1234.5 [ 1,234.50CR]
     C                   EVAL      V = %EDITC(P72:'B')
     C                   EVAL      M = 'K348 [' + V + ']'
     C     M             DSPLY
      * K349 %EDITC(P72:'C') of -1234.5 [ 1234.50CR]
     C                   EVAL      V = %EDITC(P72:'C')
     C                   EVAL      M = 'K349 [' + V + ']'
     C     M             DSPLY
      * K350 %EDITC(P72:'D') of -1234.5 [ 1234.50CR]
     C                   EVAL      V = %EDITC(P72:'D')
     C                   EVAL      M = 'K350 [' + V + ']'
     C     M             DSPLY
      * K351 %EDITC(P72:'J') of -1234.5 [ 1,234.50-]
     C                   EVAL      V = %EDITC(P72:'J')
     C                   EVAL      M = 'K351 [' + V + ']'
     C     M             DSPLY
      * K352 %EDITC(P72:'K') of -1234.5 [ 1,234.50-]
     C                   EVAL      V = %EDITC(P72:'K')
     C                   EVAL      M = 'K352 [' + V + ']'
     C     M             DSPLY
      * K353 %EDITC(P72:'L') of -1234.5 [ 1234.50-]
     C                   EVAL      V = %EDITC(P72:'L')
     C                   EVAL      M = 'K353 [' + V + ']'
     C     M             DSPLY
      * K354 %EDITC(P72:'M') of -1234.5 [ 1234.50-]
     C                   EVAL      V = %EDITC(P72:'M')
     C                   EVAL      M = 'K354 [' + V + ']'
     C     M             DSPLY
      * K355 %EDITC(P72:'N') of -1234.5 [ -1,234.50]
     C                   EVAL      V = %EDITC(P72:'N')
     C                   EVAL      M = 'K355 [' + V + ']'
     C     M             DSPLY
      * K356 %EDITC(P72:'O') of -1234.5 [ -1,234.50]
     C                   EVAL      V = %EDITC(P72:'O')
     C                   EVAL      M = 'K356 [' + V + ']'
     C     M             DSPLY
      * K357 %EDITC(P72:'P') of -1234.5 [ -1234.50]
     C                   EVAL      V = %EDITC(P72:'P')
     C                   EVAL      M = 'K357 [' + V + ']'
     C     M             DSPLY
      * K358 %EDITC(P72:'Q') of -1234.5 [ -1234.50]
     C                   EVAL      V = %EDITC(P72:'Q')
     C                   EVAL      M = 'K358 [' + V + ']'
     C     M             DSPLY
      * K360 %EDITC(P72:'Z') of -1234.5 [ 123450]
     C                   EVAL      V = %EDITC(P72:'Z')
     C                   EVAL      M = 'K360 [' + V + ']'
     C     M             DSPLY
     C                   EVAL      P33 = 0
      * K361 %EDITC(P33:'1') of 0 [.000]
     C                   EVAL      V = %EDITC(P33:'1')
     C                   EVAL      M = 'K361 [' + V + ']'
     C     M             DSPLY
      * K362 %EDITC(P33:'2') of 0 [    ]
     C                   EVAL      V = %EDITC(P33:'2')
     C                   EVAL      M = 'K362 [' + V + ']'
     C     M             DSPLY
      * K363 %EDITC(P33:'3') of 0 [.000]
     C                   EVAL      V = %EDITC(P33:'3')
     C                   EVAL      M = 'K363 [' + V + ']'
     C     M             DSPLY
      * K364 %EDITC(P33:'4') of 0 [    ]
     C                   EVAL      V = %EDITC(P33:'4')
     C                   EVAL      M = 'K364 [' + V + ']'
     C     M             DSPLY
      * K365 %EDITC(P33:'A') of 0 [.000  ]
     C                   EVAL      V = %EDITC(P33:'A')
     C                   EVAL      M = 'K365 [' + V + ']'
     C     M             DSPLY
      * K366 %EDITC(P33:'B') of 0 [      ]
     C                   EVAL      V = %EDITC(P33:'B')
     C                   EVAL      M = 'K366 [' + V + ']'
     C     M             DSPLY
      * K367 %EDITC(P33:'C') of 0 [.000  ]
     C                   EVAL      V = %EDITC(P33:'C')
     C                   EVAL      M = 'K367 [' + V + ']'
     C     M             DSPLY
      * K368 %EDITC(P33:'D') of 0 [      ]
     C                   EVAL      V = %EDITC(P33:'D')
     C                   EVAL      M = 'K368 [' + V + ']'
     C     M             DSPLY
      * K369 %EDITC(P33:'J') of 0 [.000 ]
     C                   EVAL      V = %EDITC(P33:'J')
     C                   EVAL      M = 'K369 [' + V + ']'
     C     M             DSPLY
      * K370 %EDITC(P33:'K') of 0 [     ]
     C                   EVAL      V = %EDITC(P33:'K')
     C                   EVAL      M = 'K370 [' + V + ']'
     C     M             DSPLY
      * K371 %EDITC(P33:'L') of 0 [.000 ]
     C                   EVAL      V = %EDITC(P33:'L')
     C                   EVAL      M = 'K371 [' + V + ']'
     C     M             DSPLY
      * K372 %EDITC(P33:'M') of 0 [     ]
     C                   EVAL      V = %EDITC(P33:'M')
     C                   EVAL      M = 'K372 [' + V + ']'
     C     M             DSPLY
      * K373 %EDITC(P33:'N') of 0 [ .000]
     C                   EVAL      V = %EDITC(P33:'N')
     C                   EVAL      M = 'K373 [' + V + ']'
     C     M             DSPLY
      * K374 %EDITC(P33:'O') of 0 [     ]
     C                   EVAL      V = %EDITC(P33:'O')
     C                   EVAL      M = 'K374 [' + V + ']'
     C     M             DSPLY
      * K375 %EDITC(P33:'P') of 0 [ .000]
     C                   EVAL      V = %EDITC(P33:'P')
     C                   EVAL      M = 'K375 [' + V + ']'
     C     M             DSPLY
      * K376 %EDITC(P33:'Q') of 0 [     ]
     C                   EVAL      V = %EDITC(P33:'Q')
     C                   EVAL      M = 'K376 [' + V + ']'
     C     M             DSPLY
      * K377 %EDITC(P33:'X') of 0 [000]
     C                   EVAL      V = %EDITC(P33:'X')
     C                   EVAL      M = 'K377 [' + V + ']'
     C     M             DSPLY
      * K378 %EDITC(P33:'Z') of 0 [   ]
     C                   EVAL      V = %EDITC(P33:'Z')
     C                   EVAL      M = 'K378 [' + V + ']'
     C     M             DSPLY
     C                   EVAL      P33 = -0.007
      * K379 %EDITC(P33:'1') of -0.007 [.007]
     C                   EVAL      V = %EDITC(P33:'1')
     C                   EVAL      M = 'K379 [' + V + ']'
     C     M             DSPLY
      * K380 %EDITC(P33:'2') of -0.007 [.007]
     C                   EVAL      V = %EDITC(P33:'2')
     C                   EVAL      M = 'K380 [' + V + ']'
     C     M             DSPLY
      * K381 %EDITC(P33:'3') of -0.007 [.007]
     C                   EVAL      V = %EDITC(P33:'3')
     C                   EVAL      M = 'K381 [' + V + ']'
     C     M             DSPLY
      * K382 %EDITC(P33:'4') of -0.007 [.007]
     C                   EVAL      V = %EDITC(P33:'4')
     C                   EVAL      M = 'K382 [' + V + ']'
     C     M             DSPLY
      * K383 %EDITC(P33:'A') of -0.007 [.007CR]
     C                   EVAL      V = %EDITC(P33:'A')
     C                   EVAL      M = 'K383 [' + V + ']'
     C     M             DSPLY
      * K384 %EDITC(P33:'B') of -0.007 [.007CR]
     C                   EVAL      V = %EDITC(P33:'B')
     C                   EVAL      M = 'K384 [' + V + ']'
     C     M             DSPLY
      * K385 %EDITC(P33:'C') of -0.007 [.007CR]
     C                   EVAL      V = %EDITC(P33:'C')
     C                   EVAL      M = 'K385 [' + V + ']'
     C     M             DSPLY
      * K386 %EDITC(P33:'D') of -0.007 [.007CR]
     C                   EVAL      V = %EDITC(P33:'D')
     C                   EVAL      M = 'K386 [' + V + ']'
     C     M             DSPLY
      * K387 %EDITC(P33:'J') of -0.007 [.007-]
     C                   EVAL      V = %EDITC(P33:'J')
     C                   EVAL      M = 'K387 [' + V + ']'
     C     M             DSPLY
      * K388 %EDITC(P33:'K') of -0.007 [.007-]
     C                   EVAL      V = %EDITC(P33:'K')
     C                   EVAL      M = 'K388 [' + V + ']'
     C     M             DSPLY
      * K389 %EDITC(P33:'L') of -0.007 [.007-]
     C                   EVAL      V = %EDITC(P33:'L')
     C                   EVAL      M = 'K389 [' + V + ']'
     C     M             DSPLY
      * K390 %EDITC(P33:'M') of -0.007 [.007-]
     C                   EVAL      V = %EDITC(P33:'M')
     C                   EVAL      M = 'K390 [' + V + ']'
     C     M             DSPLY
      * K391 %EDITC(P33:'N') of -0.007 [-.007]
     C                   EVAL      V = %EDITC(P33:'N')
     C                   EVAL      M = 'K391 [' + V + ']'
     C     M             DSPLY
      * K392 %EDITC(P33:'O') of -0.007 [-.007]
     C                   EVAL      V = %EDITC(P33:'O')
     C                   EVAL      M = 'K392 [' + V + ']'
     C     M             DSPLY
      * K393 %EDITC(P33:'P') of -0.007 [-.007]
     C                   EVAL      V = %EDITC(P33:'P')
     C                   EVAL      M = 'K393 [' + V + ']'
     C     M             DSPLY
      * K394 %EDITC(P33:'Q') of -0.007 [-.007]
     C                   EVAL      V = %EDITC(P33:'Q')
     C                   EVAL      M = 'K394 [' + V + ']'
     C     M             DSPLY
      * K395 %EDITC(P33:'X') of -0.007 [00P]
     C                   EVAL      V = %EDITC(P33:'X')
     C                   EVAL      M = 'K395 [' + V + ']'
     C     M             DSPLY
      * K396 %EDITC(P33:'Z') of -0.007 [  7]
     C                   EVAL      V = %EDITC(P33:'Z')
     C                   EVAL      M = 'K396 [' + V + ']'
     C     M             DSPLY
     C                   SETON                                        LR
