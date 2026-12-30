      * IBMI1044: *ZEROS moved or assigned to an indicator sets it off,
      * in a variable, *INxx, an array or a data structure subfield
      * (jariko issue 1044).
      * Run by Ibmi1044Test.zerosIntoIndicators.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * field, N = indicator, DIM = array, DS = data structure with its
      * subfields below it); C = code. *IN is the array of the 99
      * numbered indicators. Each case turns the indicator on, moves or
      * assigns the value and shows the indicator between < > with
      * DSPLY; its comment has the expected result.
     D M               S             52
     D IND             S              1N
     D AI              S              1N   DIM(3)
     D DS1             DS
     D  A                             1
     D  SI                             N
     D  B                             1
     D  SA                             N   DIM(2)
     D C3              S              3
      * K001 MOVE *ZEROS IND <0>
     C                   MONITOR
     C                   EVAL      IND = *ON
     C                   MOVE      *ZEROS        IND
     C                   EVAL      M = 'K001 <' + IND + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K001 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K002 MOVE *ZEROS *IN50 <0>
     C                   MONITOR
     C                   EVAL      *IN50 = *ON
     C                   MOVE      *ZEROS        *IN50
     C                   EVAL      M = 'K002 <' + *IN50 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K002 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K003 MOVE *ZEROS AI <000>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   MOVE      *ZEROS        AI
     C                   EVAL      M = 'K003 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K003 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K004 MOVE *ZEROS AI(2) <101>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   MOVE      *ZEROS        AI(2)
     C                   EVAL      M = 'K004 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K004 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K005 MOVE *ZEROS SI <0>
     C                   MONITOR
     C                   EVAL      SI = *ON
     C                   MOVE      *ZEROS        SI
     C                   EVAL      M = 'K005 <' + SI + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K005 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K006 MOVE *ZEROS SA <00>
     C                   MONITOR
     C                   EVAL      SA = *ON
     C                   MOVE      *ZEROS        SA
     C                   EVAL      M = 'K006 <' + SA(1) + SA(2) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K006 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K007 MOVE *ZEROS *IN <000>
     C                   MONITOR
     C                   EVAL      *IN = *ON
     C                   MOVE      *ZEROS        *IN
     C                   EVAL      M = 'K007 <' + *IN01 + *IN50 + *IN99 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K007 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K008 MOVEL *ZEROS IND <0>
     C                   MONITOR
     C                   EVAL      IND = *ON
     C                   MOVEL     *ZEROS        IND
     C                   EVAL      M = 'K008 <' + IND + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K008 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K009 MOVEL *ZEROS *IN50 <0>
     C                   MONITOR
     C                   EVAL      *IN50 = *ON
     C                   MOVEL     *ZEROS        *IN50
     C                   EVAL      M = 'K009 <' + *IN50 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K009 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K010 MOVEL *ZEROS AI <000>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   MOVEL     *ZEROS        AI
     C                   EVAL      M = 'K010 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K010 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K011 MOVEL *ZEROS AI(2) <101>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   MOVEL     *ZEROS        AI(2)
     C                   EVAL      M = 'K011 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K011 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K012 MOVEL *ZEROS SI <0>
     C                   MONITOR
     C                   EVAL      SI = *ON
     C                   MOVEL     *ZEROS        SI
     C                   EVAL      M = 'K012 <' + SI + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K012 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K013 MOVEL *ZEROS SA <00>
     C                   MONITOR
     C                   EVAL      SA = *ON
     C                   MOVEL     *ZEROS        SA
     C                   EVAL      M = 'K013 <' + SA(1) + SA(2) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K013 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K014 MOVEL *ZEROS *IN <000>
     C                   MONITOR
     C                   EVAL      *IN = *ON
     C                   MOVEL     *ZEROS        *IN
     C                   EVAL      M = 'K014 <' + *IN01 + *IN50 + *IN99 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K014 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K015 MOVEL(P) *ZEROS IND <0>
     C                   MONITOR
     C                   EVAL      IND = *ON
     C                   MOVEL(P)  *ZEROS        IND
     C                   EVAL      M = 'K015 <' + IND + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K015 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K016 MOVEL(P) *ZEROS *IN50 <0>
     C                   MONITOR
     C                   EVAL      *IN50 = *ON
     C                   MOVEL(P)  *ZEROS        *IN50
     C                   EVAL      M = 'K016 <' + *IN50 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K016 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K017 MOVEL(P) *ZEROS AI <000>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   MOVEL(P)  *ZEROS        AI
     C                   EVAL      M = 'K017 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K017 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K018 MOVEL(P) *ZEROS AI(2) <101>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   MOVEL(P)  *ZEROS        AI(2)
     C                   EVAL      M = 'K018 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K018 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K019 MOVEL(P) *ZEROS SI <0>
     C                   MONITOR
     C                   EVAL      SI = *ON
     C                   MOVEL(P)  *ZEROS        SI
     C                   EVAL      M = 'K019 <' + SI + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K019 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K020 MOVEL(P) *ZEROS SA <00>
     C                   MONITOR
     C                   EVAL      SA = *ON
     C                   MOVEL(P)  *ZEROS        SA
     C                   EVAL      M = 'K020 <' + SA(1) + SA(2) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K020 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K021 MOVEL(P) *ZEROS *IN <000>
     C                   MONITOR
     C                   EVAL      *IN = *ON
     C                   MOVEL(P)  *ZEROS        *IN
     C                   EVAL      M = 'K021 <' + *IN01 + *IN50 + *IN99 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K021 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K022 EVAL *ZEROS IND <0>
     C                   MONITOR
     C                   EVAL      IND = *ON
     C                   EVAL      IND = *ZEROS
     C                   EVAL      M = 'K022 <' + IND + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K022 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K023 EVAL *ZEROS *IN50 <0>
     C                   MONITOR
     C                   EVAL      *IN50 = *ON
     C                   EVAL      *IN50 = *ZEROS
     C                   EVAL      M = 'K023 <' + *IN50 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K023 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K024 EVAL *ZEROS AI <000>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   EVAL      AI = *ZEROS
     C                   EVAL      M = 'K024 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K024 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K025 EVAL *ZEROS AI(2) <101>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   EVAL      AI(2) = *ZEROS
     C                   EVAL      M = 'K025 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K025 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K026 EVAL *ZEROS SI <0>
     C                   MONITOR
     C                   EVAL      SI = *ON
     C                   EVAL      SI = *ZEROS
     C                   EVAL      M = 'K026 <' + SI + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K026 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K027 EVAL *ZEROS SA <00>
     C                   MONITOR
     C                   EVAL      SA = *ON
     C                   EVAL      SA = *ZEROS
     C                   EVAL      M = 'K027 <' + SA(1) + SA(2) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K027 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K028 EVAL *ZEROS *IN <000>
     C                   MONITOR
     C                   EVAL      *IN = *ON
     C                   EVAL      *IN = *ZEROS
     C                   EVAL      M = 'K028 <' + *IN01 + *IN50 + *IN99 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K028 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K029 MOVE *ZERO IND <0>
     C                   MONITOR
     C                   EVAL      IND = *ON
     C                   MOVE      *ZERO         IND
     C                   EVAL      M = 'K029 <' + IND + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K029 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K030 MOVE *ZERO *IN50 <0>
     C                   MONITOR
     C                   EVAL      *IN50 = *ON
     C                   MOVE      *ZERO         *IN50
     C                   EVAL      M = 'K030 <' + *IN50 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K030 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K031 MOVE *ZERO AI <000>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   MOVE      *ZERO         AI
     C                   EVAL      M = 'K031 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K031 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K032 MOVE *ZERO AI(2) <101>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   MOVE      *ZERO         AI(2)
     C                   EVAL      M = 'K032 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K032 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K033 MOVE *ZERO SI <0>
     C                   MONITOR
     C                   EVAL      SI = *ON
     C                   MOVE      *ZERO         SI
     C                   EVAL      M = 'K033 <' + SI + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K033 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K034 MOVE *ZERO SA <00>
     C                   MONITOR
     C                   EVAL      SA = *ON
     C                   MOVE      *ZERO         SA
     C                   EVAL      M = 'K034 <' + SA(1) + SA(2) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K034 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K035 MOVE *ZERO *IN <000>
     C                   MONITOR
     C                   EVAL      *IN = *ON
     C                   MOVE      *ZERO         *IN
     C                   EVAL      M = 'K035 <' + *IN01 + *IN50 + *IN99 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K035 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K036 MOVEL *ZERO IND <0>
     C                   MONITOR
     C                   EVAL      IND = *ON
     C                   MOVEL     *ZERO         IND
     C                   EVAL      M = 'K036 <' + IND + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K036 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K037 MOVEL *ZERO *IN50 <0>
     C                   MONITOR
     C                   EVAL      *IN50 = *ON
     C                   MOVEL     *ZERO         *IN50
     C                   EVAL      M = 'K037 <' + *IN50 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K037 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K038 MOVEL *ZERO AI <000>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   MOVEL     *ZERO         AI
     C                   EVAL      M = 'K038 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K038 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K039 MOVEL *ZERO AI(2) <101>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   MOVEL     *ZERO         AI(2)
     C                   EVAL      M = 'K039 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K039 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K040 MOVEL *ZERO SI <0>
     C                   MONITOR
     C                   EVAL      SI = *ON
     C                   MOVEL     *ZERO         SI
     C                   EVAL      M = 'K040 <' + SI + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K040 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K041 MOVEL *ZERO SA <00>
     C                   MONITOR
     C                   EVAL      SA = *ON
     C                   MOVEL     *ZERO         SA
     C                   EVAL      M = 'K041 <' + SA(1) + SA(2) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K041 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K042 MOVEL *ZERO *IN <000>
     C                   MONITOR
     C                   EVAL      *IN = *ON
     C                   MOVEL     *ZERO         *IN
     C                   EVAL      M = 'K042 <' + *IN01 + *IN50 + *IN99 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K042 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K043 MOVEL(P) *ZERO IND <0>
     C                   MONITOR
     C                   EVAL      IND = *ON
     C                   MOVEL(P)  *ZERO         IND
     C                   EVAL      M = 'K043 <' + IND + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K043 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K044 MOVEL(P) *ZERO *IN50 <0>
     C                   MONITOR
     C                   EVAL      *IN50 = *ON
     C                   MOVEL(P)  *ZERO         *IN50
     C                   EVAL      M = 'K044 <' + *IN50 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K044 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K045 MOVEL(P) *ZERO AI <000>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   MOVEL(P)  *ZERO         AI
     C                   EVAL      M = 'K045 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K045 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K046 MOVEL(P) *ZERO AI(2) <101>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   MOVEL(P)  *ZERO         AI(2)
     C                   EVAL      M = 'K046 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K046 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K047 MOVEL(P) *ZERO SI <0>
     C                   MONITOR
     C                   EVAL      SI = *ON
     C                   MOVEL(P)  *ZERO         SI
     C                   EVAL      M = 'K047 <' + SI + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K047 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K048 MOVEL(P) *ZERO SA <00>
     C                   MONITOR
     C                   EVAL      SA = *ON
     C                   MOVEL(P)  *ZERO         SA
     C                   EVAL      M = 'K048 <' + SA(1) + SA(2) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K048 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K049 MOVEL(P) *ZERO *IN <000>
     C                   MONITOR
     C                   EVAL      *IN = *ON
     C                   MOVEL(P)  *ZERO         *IN
     C                   EVAL      M = 'K049 <' + *IN01 + *IN50 + *IN99 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K049 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K050 EVAL *ZERO IND <0>
     C                   MONITOR
     C                   EVAL      IND = *ON
     C                   EVAL      IND = *ZERO
     C                   EVAL      M = 'K050 <' + IND + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K050 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K051 EVAL *ZERO *IN50 <0>
     C                   MONITOR
     C                   EVAL      *IN50 = *ON
     C                   EVAL      *IN50 = *ZERO
     C                   EVAL      M = 'K051 <' + *IN50 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K051 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K052 EVAL *ZERO AI <000>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   EVAL      AI = *ZERO
     C                   EVAL      M = 'K052 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K052 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K053 EVAL *ZERO AI(2) <101>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   EVAL      AI(2) = *ZERO
     C                   EVAL      M = 'K053 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K053 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K054 EVAL *ZERO SI <0>
     C                   MONITOR
     C                   EVAL      SI = *ON
     C                   EVAL      SI = *ZERO
     C                   EVAL      M = 'K054 <' + SI + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K054 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K055 EVAL *ZERO SA <00>
     C                   MONITOR
     C                   EVAL      SA = *ON
     C                   EVAL      SA = *ZERO
     C                   EVAL      M = 'K055 <' + SA(1) + SA(2) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K055 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K056 EVAL *ZERO *IN <000>
     C                   MONITOR
     C                   EVAL      *IN = *ON
     C                   EVAL      *IN = *ZERO
     C                   EVAL      M = 'K056 <' + *IN01 + *IN50 + *IN99 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K056 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K057 MOVE *ALL'0' IND <0>
     C                   MONITOR
     C                   EVAL      IND = *ON
     C                   MOVE      *ALL'0'       IND
     C                   EVAL      M = 'K057 <' + IND + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K057 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K058 MOVE *ALL'0' *IN50 <0>
     C                   MONITOR
     C                   EVAL      *IN50 = *ON
     C                   MOVE      *ALL'0'       *IN50
     C                   EVAL      M = 'K058 <' + *IN50 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K058 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K059 MOVE *ALL'0' AI <000>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   MOVE      *ALL'0'       AI
     C                   EVAL      M = 'K059 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K059 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K060 MOVE *ALL'0' AI(2) <101>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   MOVE      *ALL'0'       AI(2)
     C                   EVAL      M = 'K060 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K060 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K061 MOVE *ALL'0' SI <0>
     C                   MONITOR
     C                   EVAL      SI = *ON
     C                   MOVE      *ALL'0'       SI
     C                   EVAL      M = 'K061 <' + SI + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K061 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K062 MOVE *ALL'0' SA <00>
     C                   MONITOR
     C                   EVAL      SA = *ON
     C                   MOVE      *ALL'0'       SA
     C                   EVAL      M = 'K062 <' + SA(1) + SA(2) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K062 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K063 MOVE *ALL'0' *IN <000>
     C                   MONITOR
     C                   EVAL      *IN = *ON
     C                   MOVE      *ALL'0'       *IN
     C                   EVAL      M = 'K063 <' + *IN01 + *IN50 + *IN99 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K063 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K064 MOVEL *ALL'0' IND <0>
     C                   MONITOR
     C                   EVAL      IND = *ON
     C                   MOVEL     *ALL'0'       IND
     C                   EVAL      M = 'K064 <' + IND + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K064 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K065 MOVEL *ALL'0' *IN50 <0>
     C                   MONITOR
     C                   EVAL      *IN50 = *ON
     C                   MOVEL     *ALL'0'       *IN50
     C                   EVAL      M = 'K065 <' + *IN50 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K065 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K066 MOVEL *ALL'0' AI <000>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   MOVEL     *ALL'0'       AI
     C                   EVAL      M = 'K066 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K066 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K067 MOVEL *ALL'0' AI(2) <101>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   MOVEL     *ALL'0'       AI(2)
     C                   EVAL      M = 'K067 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K067 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K068 MOVEL *ALL'0' SI <0>
     C                   MONITOR
     C                   EVAL      SI = *ON
     C                   MOVEL     *ALL'0'       SI
     C                   EVAL      M = 'K068 <' + SI + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K068 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K069 MOVEL *ALL'0' SA <00>
     C                   MONITOR
     C                   EVAL      SA = *ON
     C                   MOVEL     *ALL'0'       SA
     C                   EVAL      M = 'K069 <' + SA(1) + SA(2) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K069 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K070 MOVEL *ALL'0' *IN <000>
     C                   MONITOR
     C                   EVAL      *IN = *ON
     C                   MOVEL     *ALL'0'       *IN
     C                   EVAL      M = 'K070 <' + *IN01 + *IN50 + *IN99 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K070 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K071 MOVEL(P) *ALL'0' IND <0>
     C                   MONITOR
     C                   EVAL      IND = *ON
     C                   MOVEL(P)  *ALL'0'       IND
     C                   EVAL      M = 'K071 <' + IND + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K071 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K072 MOVEL(P) *ALL'0' *IN50 <0>
     C                   MONITOR
     C                   EVAL      *IN50 = *ON
     C                   MOVEL(P)  *ALL'0'       *IN50
     C                   EVAL      M = 'K072 <' + *IN50 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K072 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K073 MOVEL(P) *ALL'0' AI <000>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   MOVEL(P)  *ALL'0'       AI
     C                   EVAL      M = 'K073 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K073 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K074 MOVEL(P) *ALL'0' AI(2) <101>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   MOVEL(P)  *ALL'0'       AI(2)
     C                   EVAL      M = 'K074 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K074 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K075 MOVEL(P) *ALL'0' SI <0>
     C                   MONITOR
     C                   EVAL      SI = *ON
     C                   MOVEL(P)  *ALL'0'       SI
     C                   EVAL      M = 'K075 <' + SI + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K075 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K076 MOVEL(P) *ALL'0' SA <00>
     C                   MONITOR
     C                   EVAL      SA = *ON
     C                   MOVEL(P)  *ALL'0'       SA
     C                   EVAL      M = 'K076 <' + SA(1) + SA(2) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K076 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K077 MOVEL(P) *ALL'0' *IN <000>
     C                   MONITOR
     C                   EVAL      *IN = *ON
     C                   MOVEL(P)  *ALL'0'       *IN
     C                   EVAL      M = 'K077 <' + *IN01 + *IN50 + *IN99 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K077 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K078 EVAL *ALL'0' IND <0>
     C                   MONITOR
     C                   EVAL      IND = *ON
     C                   EVAL      IND = *ALL'0'
     C                   EVAL      M = 'K078 <' + IND + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K078 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K079 EVAL *ALL'0' *IN50 <0>
     C                   MONITOR
     C                   EVAL      *IN50 = *ON
     C                   EVAL      *IN50 = *ALL'0'
     C                   EVAL      M = 'K079 <' + *IN50 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K079 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K080 EVAL *ALL'0' AI <000>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   EVAL      AI = *ALL'0'
     C                   EVAL      M = 'K080 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K080 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K081 EVAL *ALL'0' AI(2) <101>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   EVAL      AI(2) = *ALL'0'
     C                   EVAL      M = 'K081 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K081 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K082 EVAL *ALL'0' SI <0>
     C                   MONITOR
     C                   EVAL      SI = *ON
     C                   EVAL      SI = *ALL'0'
     C                   EVAL      M = 'K082 <' + SI + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K082 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K083 EVAL *ALL'0' SA <00>
     C                   MONITOR
     C                   EVAL      SA = *ON
     C                   EVAL      SA = *ALL'0'
     C                   EVAL      M = 'K083 <' + SA(1) + SA(2) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K083 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K084 EVAL *ALL'0' *IN <000>
     C                   MONITOR
     C                   EVAL      *IN = *ON
     C                   EVAL      *IN = *ALL'0'
     C                   EVAL      M = 'K084 <' + *IN01 + *IN50 + *IN99 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K084 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K085 MOVE *ALL'1' IND <1>
     C                   MONITOR
     C                   EVAL      IND = *ON
     C                   MOVE      *ALL'1'       IND
     C                   EVAL      M = 'K085 <' + IND + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K085 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K086 MOVE *ALL'1' *IN50 <1>
     C                   MONITOR
     C                   EVAL      *IN50 = *ON
     C                   MOVE      *ALL'1'       *IN50
     C                   EVAL      M = 'K086 <' + *IN50 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K086 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K088 MOVE *ALL'1' AI(2) <111>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   MOVE      *ALL'1'       AI(2)
     C                   EVAL      M = 'K088 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K088 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K089 MOVE *ALL'1' SI <1>
     C                   MONITOR
     C                   EVAL      SI = *ON
     C                   MOVE      *ALL'1'       SI
     C                   EVAL      M = 'K089 <' + SI + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K089 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K091 MOVE *ALL'1' *IN <111>
     C                   MONITOR
     C                   EVAL      *IN = *ON
     C                   MOVE      *ALL'1'       *IN
     C                   EVAL      M = 'K091 <' + *IN01 + *IN50 + *IN99 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K091 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K092 MOVEL *ALL'1' IND <1>
     C                   MONITOR
     C                   EVAL      IND = *ON
     C                   MOVEL     *ALL'1'       IND
     C                   EVAL      M = 'K092 <' + IND + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K092 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K093 MOVEL *ALL'1' *IN50 <1>
     C                   MONITOR
     C                   EVAL      *IN50 = *ON
     C                   MOVEL     *ALL'1'       *IN50
     C                   EVAL      M = 'K093 <' + *IN50 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K093 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K095 MOVEL *ALL'1' AI(2) <111>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   MOVEL     *ALL'1'       AI(2)
     C                   EVAL      M = 'K095 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K095 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K096 MOVEL *ALL'1' SI <1>
     C                   MONITOR
     C                   EVAL      SI = *ON
     C                   MOVEL     *ALL'1'       SI
     C                   EVAL      M = 'K096 <' + SI + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K096 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K098 MOVEL *ALL'1' *IN <111>
     C                   MONITOR
     C                   EVAL      *IN = *ON
     C                   MOVEL     *ALL'1'       *IN
     C                   EVAL      M = 'K098 <' + *IN01 + *IN50 + *IN99 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K098 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K099 MOVEL(P) *ALL'1' IND <1>
     C                   MONITOR
     C                   EVAL      IND = *ON
     C                   MOVEL(P)  *ALL'1'       IND
     C                   EVAL      M = 'K099 <' + IND + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K099 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K100 MOVEL(P) *ALL'1' *IN50 <1>
     C                   MONITOR
     C                   EVAL      *IN50 = *ON
     C                   MOVEL(P)  *ALL'1'       *IN50
     C                   EVAL      M = 'K100 <' + *IN50 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K100 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K102 MOVEL(P) *ALL'1' AI(2) <111>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   MOVEL(P)  *ALL'1'       AI(2)
     C                   EVAL      M = 'K102 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K102 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K103 MOVEL(P) *ALL'1' SI <1>
     C                   MONITOR
     C                   EVAL      SI = *ON
     C                   MOVEL(P)  *ALL'1'       SI
     C                   EVAL      M = 'K103 <' + SI + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K103 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K105 MOVEL(P) *ALL'1' *IN <111>
     C                   MONITOR
     C                   EVAL      *IN = *ON
     C                   MOVEL(P)  *ALL'1'       *IN
     C                   EVAL      M = 'K105 <' + *IN01 + *IN50 + *IN99 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K105 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K106 EVAL *ALL'1' IND <1>
     C                   MONITOR
     C                   EVAL      IND = *ON
     C                   EVAL      IND = *ALL'1'
     C                   EVAL      M = 'K106 <' + IND + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K106 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K107 EVAL *ALL'1' *IN50 <1>
     C                   MONITOR
     C                   EVAL      *IN50 = *ON
     C                   EVAL      *IN50 = *ALL'1'
     C                   EVAL      M = 'K107 <' + *IN50 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K107 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K109 EVAL *ALL'1' AI(2) <111>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   EVAL      AI(2) = *ALL'1'
     C                   EVAL      M = 'K109 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K109 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K110 EVAL *ALL'1' SI <1>
     C                   MONITOR
     C                   EVAL      SI = *ON
     C                   EVAL      SI = *ALL'1'
     C                   EVAL      M = 'K110 <' + SI + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K110 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K112 EVAL *ALL'1' *IN <111>
     C                   MONITOR
     C                   EVAL      *IN = *ON
     C                   EVAL      *IN = *ALL'1'
     C                   EVAL      M = 'K112 <' + *IN01 + *IN50 + *IN99 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K112 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K197 MOVE '0' IND <0>
     C                   MONITOR
     C                   EVAL      IND = *ON
     C                   MOVE      '0'           IND
     C                   EVAL      M = 'K197 <' + IND + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K197 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K198 MOVE '0' *IN50 <0>
     C                   MONITOR
     C                   EVAL      *IN50 = *ON
     C                   MOVE      '0'           *IN50
     C                   EVAL      M = 'K198 <' + *IN50 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K198 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K200 MOVE '0' AI(2) <101>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   MOVE      '0'           AI(2)
     C                   EVAL      M = 'K200 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K200 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K201 MOVE '0' SI <0>
     C                   MONITOR
     C                   EVAL      SI = *ON
     C                   MOVE      '0'           SI
     C                   EVAL      M = 'K201 <' + SI + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K201 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K204 MOVEL '0' IND <0>
     C                   MONITOR
     C                   EVAL      IND = *ON
     C                   MOVEL     '0'           IND
     C                   EVAL      M = 'K204 <' + IND + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K204 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K205 MOVEL '0' *IN50 <0>
     C                   MONITOR
     C                   EVAL      *IN50 = *ON
     C                   MOVEL     '0'           *IN50
     C                   EVAL      M = 'K205 <' + *IN50 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K205 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K207 MOVEL '0' AI(2) <101>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   MOVEL     '0'           AI(2)
     C                   EVAL      M = 'K207 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K207 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K208 MOVEL '0' SI <0>
     C                   MONITOR
     C                   EVAL      SI = *ON
     C                   MOVEL     '0'           SI
     C                   EVAL      M = 'K208 <' + SI + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K208 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K211 MOVEL(P) '0' IND <0>
     C                   MONITOR
     C                   EVAL      IND = *ON
     C                   MOVEL(P)  '0'           IND
     C                   EVAL      M = 'K211 <' + IND + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K211 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K212 MOVEL(P) '0' *IN50 <0>
     C                   MONITOR
     C                   EVAL      *IN50 = *ON
     C                   MOVEL(P)  '0'           *IN50
     C                   EVAL      M = 'K212 <' + *IN50 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K212 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K214 MOVEL(P) '0' AI(2) <101>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   MOVEL(P)  '0'           AI(2)
     C                   EVAL      M = 'K214 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K214 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K215 MOVEL(P) '0' SI <0>
     C                   MONITOR
     C                   EVAL      SI = *ON
     C                   MOVEL(P)  '0'           SI
     C                   EVAL      M = 'K215 <' + SI + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K215 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K218 EVAL '0' IND <0>
     C                   MONITOR
     C                   EVAL      IND = *ON
     C                   EVAL      IND = '0'
     C                   EVAL      M = 'K218 <' + IND + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K218 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K219 EVAL '0' *IN50 <0>
     C                   MONITOR
     C                   EVAL      *IN50 = *ON
     C                   EVAL      *IN50 = '0'
     C                   EVAL      M = 'K219 <' + *IN50 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K219 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K220 EVAL '0' AI <000>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   EVAL      AI = '0'
     C                   EVAL      M = 'K220 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K220 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K221 EVAL '0' AI(2) <101>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   EVAL      AI(2) = '0'
     C                   EVAL      M = 'K221 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K221 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K222 EVAL '0' SI <0>
     C                   MONITOR
     C                   EVAL      SI = *ON
     C                   EVAL      SI = '0'
     C                   EVAL      M = 'K222 <' + SI + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K222 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K223 EVAL '0' SA <00>
     C                   MONITOR
     C                   EVAL      SA = *ON
     C                   EVAL      SA = '0'
     C                   EVAL      M = 'K223 <' + SA(1) + SA(2) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K223 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K224 EVAL '0' *IN <000>
     C                   MONITOR
     C                   EVAL      *IN = *ON
     C                   EVAL      *IN = '0'
     C                   EVAL      M = 'K224 <' + *IN01 + *IN50 + *IN99 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K224 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K225 MOVE '1' IND <1>
     C                   MONITOR
     C                   EVAL      IND = *ON
     C                   MOVE      '1'           IND
     C                   EVAL      M = 'K225 <' + IND + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K225 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K226 MOVE '1' *IN50 <1>
     C                   MONITOR
     C                   EVAL      *IN50 = *ON
     C                   MOVE      '1'           *IN50
     C                   EVAL      M = 'K226 <' + *IN50 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K226 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K228 MOVE '1' AI(2) <111>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   MOVE      '1'           AI(2)
     C                   EVAL      M = 'K228 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K228 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K229 MOVE '1' SI <1>
     C                   MONITOR
     C                   EVAL      SI = *ON
     C                   MOVE      '1'           SI
     C                   EVAL      M = 'K229 <' + SI + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K229 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K232 MOVEL '1' IND <1>
     C                   MONITOR
     C                   EVAL      IND = *ON
     C                   MOVEL     '1'           IND
     C                   EVAL      M = 'K232 <' + IND + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K232 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K233 MOVEL '1' *IN50 <1>
     C                   MONITOR
     C                   EVAL      *IN50 = *ON
     C                   MOVEL     '1'           *IN50
     C                   EVAL      M = 'K233 <' + *IN50 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K233 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K235 MOVEL '1' AI(2) <111>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   MOVEL     '1'           AI(2)
     C                   EVAL      M = 'K235 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K235 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K236 MOVEL '1' SI <1>
     C                   MONITOR
     C                   EVAL      SI = *ON
     C                   MOVEL     '1'           SI
     C                   EVAL      M = 'K236 <' + SI + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K236 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K239 MOVEL(P) '1' IND <1>
     C                   MONITOR
     C                   EVAL      IND = *ON
     C                   MOVEL(P)  '1'           IND
     C                   EVAL      M = 'K239 <' + IND + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K239 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K240 MOVEL(P) '1' *IN50 <1>
     C                   MONITOR
     C                   EVAL      *IN50 = *ON
     C                   MOVEL(P)  '1'           *IN50
     C                   EVAL      M = 'K240 <' + *IN50 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K240 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K242 MOVEL(P) '1' AI(2) <111>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   MOVEL(P)  '1'           AI(2)
     C                   EVAL      M = 'K242 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K242 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K243 MOVEL(P) '1' SI <1>
     C                   MONITOR
     C                   EVAL      SI = *ON
     C                   MOVEL(P)  '1'           SI
     C                   EVAL      M = 'K243 <' + SI + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K243 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K246 EVAL '1' IND <1>
     C                   MONITOR
     C                   EVAL      IND = *ON
     C                   EVAL      IND = '1'
     C                   EVAL      M = 'K246 <' + IND + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K246 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K247 EVAL '1' *IN50 <1>
     C                   MONITOR
     C                   EVAL      *IN50 = *ON
     C                   EVAL      *IN50 = '1'
     C                   EVAL      M = 'K247 <' + *IN50 + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K247 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K249 EVAL '1' AI(2) <111>
     C                   MONITOR
     C                   EVAL      AI = *ON
     C                   EVAL      AI(2) = '1'
     C                   EVAL      M = 'K249 <' + AI(1) + AI(2) + AI(3) + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K249 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K250 EVAL '1' SI <1>
     C                   MONITOR
     C                   EVAL      SI = *ON
     C                   EVAL      SI = '1'
     C                   EVAL      M = 'K250 <' + SI + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K250 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K255 CLEAR IND <0>
     C                   MONITOR
     C                   EVAL      IND = *ON
     C                   CLEAR                   IND
     C                   EVAL      M = 'K255 <' + IND + '>'
     C                   ON-ERROR
     C                   EVAL      M = 'K255 <*ERROR>'
     C                   ENDMON
     C     M             DSPLY
      * K900 MOVE *ZEROS, then IF and a move to characters [Y  ]
     C                   EVAL      IND = *ON
     C                   MOVE      *ZEROS        IND
     C                   EVAL      C3 = 'n'
     C                   IF        IND = *OFF
     C                   EVAL      C3 = 'Y'
     C                   ENDIF
     C                   EVAL      M = 'K900 <' + C3 + '>'
     C     M             DSPLY
      * K901 C3 = IND [0  ]
     C                   EVAL      C3 = IND
     C                   EVAL      M = 'K901 <' + C3 + '>'
     C     M             DSPLY
     C                   SETON                                        LR
