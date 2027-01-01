      * jariko #1038: %TRIM, %TRIML and %TRIMR with and without the
      * characters to trim. Every line run on IBM i (V7R5, CCSID 280).
      * Each line shows the result and its length; the ids end in b
      * (%TRIM, both sides), l (%TRIML, left) or r (%TRIMR, right).
      * Run by: evaluation/Ibmi1038Test
      * RPG notes: fixed format; D lines declare, C lines are code. The
      * second parameter is a set of characters: each one is removed.
      * DSPLY is the output, SETON LR ends the program.
     D MSG             S             52    VARYING
     D R               S             30    VARYING
     D V               S             20    VARYING
     D VC              S              5    VARYING
     D F10             S             10
     D C3              S              3
     D ARR             S              6    DIM(2)
     D DS1             DS
     D  SUB                           8A
     D DS2             DS
     D  N2                            6
      * A: 'a!b!': '!'
      * b [a!b/3] l [a!b!/4] r [a!b/3]
     C                   EVAL      R = %TRIM('a!b!': '!')
     C                   EVAL      MSG = 'Ab [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      R = %TRIML('a!b!': '!')
     C                   EVAL      MSG = 'Al [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      R = %TRIMR('a!b!': '!')
     C                   EVAL      MSG = 'Ar [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
      * B: 'Hello world!': '!d'
      * b [Hello worl/10] l [Hello world!/12] r [Hello worl/10]
     C                   EVAL      R = %TRIM('Hello world!': '!d')
     C                   EVAL      MSG = 'Bb [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      R = %TRIML('Hello world!': '!d')
     C                   EVAL      MSG = 'Bl [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      R = %TRIMR('Hello world!': '!d')
     C                   EVAL      MSG = 'Br [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
      * C: 'xxaxx': 'x'
      * b [a/1] l [axx/3] r [xxa/3]
     C                   EVAL      R = %TRIM('xxaxx': 'x')
     C                   EVAL      MSG = 'Cb [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      R = %TRIML('xxaxx': 'x')
     C                   EVAL      MSG = 'Cl [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      R = %TRIMR('xxaxx': 'x')
     C                   EVAL      MSG = 'Cr [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
      * D: '**a*b**': '*'
      * b [a*b/3] l [a*b**/5] r [**a*b/5]
     C                   EVAL      R = %TRIM('**a*b**': '*')
     C                   EVAL      MSG = 'Db [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      R = %TRIML('**a*b**': '*')
     C                   EVAL      MSG = 'Dl [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      R = %TRIMR('**a*b**': '*')
     C                   EVAL      MSG = 'Dr [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
      * E: ' *-a-* ': '*- '
      * b [a/1] l [a-* /4] r [ *-a/4]
     C                   EVAL      R = %TRIM(' *-a-* ': '*- ')
     C                   EVAL      MSG = 'Eb [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      R = %TRIML(' *-a-* ': '*- ')
     C                   EVAL      MSG = 'El [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      R = %TRIMR(' *-a-* ': '*- ')
     C                   EVAL      MSG = 'Er [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
      * F: '000': '0'
      * b [/0] l [/0] r [/0]
     C                   EVAL      R = %TRIM('000': '0')
     C                   EVAL      MSG = 'Fb [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      R = %TRIML('000': '0')
     C                   EVAL      MSG = 'Fl [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      R = %TRIMR('000': '0')
     C                   EVAL      MSG = 'Fr [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
      * G: 'abcba': 'ab'
      * b [c/1] l [cba/3] r [abc/3]
     C                   EVAL      R = %TRIM('abcba': 'ab')
     C                   EVAL      MSG = 'Gb [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      R = %TRIML('abcba': 'ab')
     C                   EVAL      MSG = 'Gl [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      R = %TRIMR('abcba': 'ab')
     C                   EVAL      MSG = 'Gr [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
      * H: 'abcba': 'ba'
      * b [c/1] l [cba/3] r [abc/3]
     C                   EVAL      R = %TRIM('abcba': 'ba')
     C                   EVAL      MSG = 'Hb [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      R = %TRIML('abcba': 'ba')
     C                   EVAL      MSG = 'Hl [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      R = %TRIMR('abcba': 'ba')
     C                   EVAL      MSG = 'Hr [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
      * I: 'abc': 'xyz'
      * b [abc/3] l [abc/3] r [abc/3]
     C                   EVAL      R = %TRIM('abc': 'xyz')
     C                   EVAL      MSG = 'Ib [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      R = %TRIML('abc': 'xyz')
     C                   EVAL      MSG = 'Il [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      R = %TRIMR('abc': 'xyz')
     C                   EVAL      MSG = 'Ir [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
      * J: 'aAxaA': 'a'
      * b [AxaA/4] l [AxaA/4] r [aAxaA/5]
     C                   EVAL      R = %TRIM('aAxaA': 'a')
     C                   EVAL      MSG = 'Jb [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      R = %TRIML('aAxaA': 'a')
     C                   EVAL      MSG = 'Jl [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      R = %TRIMR('aAxaA': 'a')
     C                   EVAL      MSG = 'Jr [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
      * K: '  x  ': 'x'
      * b [  x  /5] l [  x  /5] r [  x  /5]
     C                   EVAL      R = %TRIM('  x  ': 'x')
     C                   EVAL      MSG = 'Kb [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      R = %TRIML('  x  ': 'x')
     C                   EVAL      MSG = 'Kl [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      R = %TRIMR('  x  ': 'x')
     C                   EVAL      MSG = 'Kr [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
      * L: 'xx  x': 'x'
      * b [  /2] l [  x/3] r [xx  /4]
     C                   EVAL      R = %TRIM('xx  x': 'x')
     C                   EVAL      MSG = 'Lb [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      R = %TRIML('xx  x': 'x')
     C                   EVAL      MSG = 'Ll [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      R = %TRIMR('xx  x': 'x')
     C                   EVAL      MSG = 'Lr [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
      * M: 'ab': 'abcdef'
      * b [/0] l [/0] r [/0]
     C                   EVAL      R = %TRIM('ab': 'abcdef')
     C                   EVAL      MSG = 'Mb [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      R = %TRIML('ab': 'abcdef')
     C                   EVAL      MSG = 'Ml [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      R = %TRIMR('ab': 'abcdef')
     C                   EVAL      MSG = 'Mr [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
      * N: 'aaXaa': 'aaaa'
      * b [X/1] l [Xaa/3] r [aaX/3]
     C                   EVAL      R = %TRIM('aaXaa': 'aaaa')
     C                   EVAL      MSG = 'Nb [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      R = %TRIML('aaXaa': 'aaaa')
     C                   EVAL      MSG = 'Nl [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      R = %TRIMR('aaXaa': 'aaaa')
     C                   EVAL      MSG = 'Nr [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
      * O: '$$1.50$': '$'
      * b [1.50/4] l [1.50$/5] r [$$1.50/6]
     C                   EVAL      R = %TRIM('$$1.50$': '$')
     C                   EVAL      MSG = 'Ob [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      R = %TRIML('$$1.50$': '$')
     C                   EVAL      MSG = 'Ol [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      R = %TRIMR('$$1.50$': '$')
     C                   EVAL      MSG = 'Or [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
      * P: ' a ': VC
      * b [ a /3] l [ a /3] r [ a /3]
     C                   EVAL      VC = ''
     C                   EVAL      R = %TRIM(' a ': VC)
     C                   EVAL      MSG = 'Pb [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      VC = ''
     C                   EVAL      R = %TRIML(' a ': VC)
     C                   EVAL      MSG = 'Pl [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      VC = ''
     C                   EVAL      R = %TRIMR(' a ': VC)
     C                   EVAL      MSG = 'Pr [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
      * Q: V: 'x'
      * b [/0] l [/0] r [/0]
     C                   EVAL      V = ''
     C                   EVAL      R = %TRIM(V: 'x')
     C                   EVAL      MSG = 'Qb [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      V = ''
     C                   EVAL      R = %TRIML(V: 'x')
     C                   EVAL      MSG = 'Ql [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      V = ''
     C                   EVAL      R = %TRIMR(V: 'x')
     C                   EVAL      MSG = 'Qr [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
      * S: V
      * b [/0] l [/0] r [/0]
     C                   EVAL      V = ''
     C                   EVAL      R = %TRIM(V)
     C                   EVAL      MSG = 'Sb [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      V = ''
     C                   EVAL      R = %TRIML(V)
     C                   EVAL      MSG = 'Sl [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      V = ''
     C                   EVAL      R = %TRIMR(V)
     C                   EVAL      MSG = 'Sr [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
      * T: F10: '-'
      * b [a-b---    /10] l [a-b---    /10] r [a-b---    /10]
     C                   EVAL      F10 = 'a-b---'
     C                   EVAL      R = %TRIM(F10: '-')
     C                   EVAL      MSG = 'Tb [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      F10 = 'a-b---'
     C                   EVAL      R = %TRIML(F10: '-')
     C                   EVAL      MSG = 'Tl [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      F10 = 'a-b---'
     C                   EVAL      R = %TRIMR(F10: '-')
     C                   EVAL      MSG = 'Tr [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
      * U: F10: '- '
      * b [a-b/3] l [a-b---    /10] r [a-b/3]
     C                   EVAL      F10 = 'a-b---'
     C                   EVAL      R = %TRIM(F10: '- ')
     C                   EVAL      MSG = 'Ub [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      F10 = 'a-b---'
     C                   EVAL      R = %TRIML(F10: '- ')
     C                   EVAL      MSG = 'Ul [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      F10 = 'a-b---'
     C                   EVAL      R = %TRIMR(F10: '- ')
     C                   EVAL      MSG = 'Ur [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
      * W: F10: '0 '
      * b [123/3] l [12300  /7] r [000123/6]
     C                   EVAL      F10 = '00012300'
     C                   EVAL      R = %TRIM(F10: '0 ')
     C                   EVAL      MSG = 'Wb [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      F10 = '00012300'
     C                   EVAL      R = %TRIML(F10: '0 ')
     C                   EVAL      MSG = 'Wl [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      F10 = '00012300'
     C                   EVAL      R = %TRIMR(F10: '0 ')
     C                   EVAL      MSG = 'Wr [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
      * X: '  **a**  ': C3
      * b [a/1] l [a**  /5] r [  **a/5]
     C                   EVAL      C3 = '*'
     C                   EVAL      R = %TRIM('  **a**  ': C3)
     C                   EVAL      MSG = 'Xb [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = '*'
     C                   EVAL      R = %TRIML('  **a**  ': C3)
     C                   EVAL      MSG = 'Xl [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      C3 = '*'
     C                   EVAL      R = %TRIMR('  **a**  ': C3)
     C                   EVAL      MSG = 'Xr [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
      * Y: '  **a**  ': VC
      * b [a/1] l [a**  /5] r [  **a/5]
     C                   EVAL      VC = '* '
     C                   EVAL      R = %TRIM('  **a**  ': VC)
     C                   EVAL      MSG = 'Yb [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      VC = '* '
     C                   EVAL      R = %TRIML('  **a**  ': VC)
     C                   EVAL      MSG = 'Yl [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      VC = '* '
     C                   EVAL      R = %TRIMR('  **a**  ': VC)
     C                   EVAL      MSG = 'Yr [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
      * Z: '  x  '
      * b [x/1] l [x  /3] r [  x/3]
     C                   EVAL      R = %TRIM('  x  ')
     C                   EVAL      MSG = 'Zb [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      R = %TRIML('  x  ')
     C                   EVAL      MSG = 'Zl [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      R = %TRIMR('  x  ')
     C                   EVAL      MSG = 'Zr [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
      * AA: '     '
      * b [/0] l [/0] r [/0]
     C                   EVAL      R = %TRIM('     ')
     C                   EVAL      MSG = 'AAb [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      R = %TRIML('     ')
     C                   EVAL      MSG = 'AAl [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      R = %TRIMR('     ')
     C                   EVAL      MSG = 'AAr [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
      * AB: '     ': ' '
      * b [/0] l [/0] r [/0]
     C                   EVAL      R = %TRIM('     ': ' ')
     C                   EVAL      MSG = 'ABb [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      R = %TRIML('     ': ' ')
     C                   EVAL      MSG = 'ABl [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      R = %TRIMR('     ': ' ')
     C                   EVAL      MSG = 'ABr [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
      * AC: F10
      * b [x  y/4] l [x  y    /8] r [  x  y/6]
     C                   EVAL      F10 = '  x  y'
     C                   EVAL      R = %TRIM(F10)
     C                   EVAL      MSG = 'ACb [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      F10 = '  x  y'
     C                   EVAL      R = %TRIML(F10)
     C                   EVAL      MSG = 'ACl [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      F10 = '  x  y'
     C                   EVAL      R = %TRIMR(F10)
     C                   EVAL      MSG = 'ACr [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
      * AD: V: '.'
      * b [a/1] l [a../3] r [..a/3]
     C                   EVAL      V = '..a..'
     C                   EVAL      R = %TRIM(V: '.')
     C                   EVAL      MSG = 'ADb [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      V = '..a..'
     C                   EVAL      R = %TRIML(V: '.')
     C                   EVAL      MSG = 'ADl [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      V = '..a..'
     C                   EVAL      R = %TRIMR(V: '.')
     C                   EVAL      MSG = 'ADr [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
      * AE: ARR(2): '- '
      * b [z/1] l [z   /4] r [--z/3]
     C                   EVAL      ARR(2) = '--z'
     C                   EVAL      R = %TRIM(ARR(2): '- ')
     C                   EVAL      MSG = 'AEb [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      ARR(2) = '--z'
     C                   EVAL      R = %TRIML(ARR(2): '- ')
     C                   EVAL      MSG = 'AEl [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      ARR(2) = '--z'
     C                   EVAL      R = %TRIMR(ARR(2): '- ')
     C                   EVAL      MSG = 'AEr [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
      * AF: SUB: '0 '
      * b [a/1] l [a00   /6] r [00a/3]
     C                   EVAL      SUB = '00a00'
     C                   EVAL      R = %TRIM(SUB: '0 ')
     C                   EVAL      MSG = 'AFb [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      SUB = '00a00'
     C                   EVAL      R = %TRIML(SUB: '0 ')
     C                   EVAL      MSG = 'AFl [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      SUB = '00a00'
     C                   EVAL      R = %TRIMR(SUB: '0 ')
     C                   EVAL      MSG = 'AFr [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
      * AG: DS2: '0 '
      * b [b/1] l [b0  /4] r [00b/3]
     C                   EVAL      N2 = '00b0'
     C                   EVAL      R = %TRIM(DS2: '0 ')
     C                   EVAL      MSG = 'AGb [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      N2 = '00b0'
     C                   EVAL      R = %TRIML(DS2: '0 ')
     C                   EVAL      MSG = 'AGl [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      N2 = '00b0'
     C                   EVAL      R = %TRIMR(DS2: '0 ')
     C                   EVAL      MSG = 'AGr [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
      * AH: 'yxayx': %SUBST(V:1:1) + 'y'
      * b [a/1] l [ayx/3] r [yxa/3]
     C                   EVAL      V = 'xy'
     C                   EVAL      R = %TRIM('yxayx': %SUBST(V:1:1) + 'y')
     C                   EVAL      MSG = 'AHb [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      V = 'xy'
     C                   EVAL      R = %TRIML('yxayx': %SUBST(V:1:1) + 'y')
     C                   EVAL      MSG = 'AHl [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      V = 'xy'
     C                   EVAL      R = %TRIMR('yxayx': %SUBST(V:1:1) + 'y')
     C                   EVAL      MSG = 'AHr [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
      * CT2: V
      * b [<tab>a<tab>/3] l [<tab>a<tab>/3] r [<tab>a<tab>/3]
     C                   EVAL      V = '	a	'
     C                   EVAL      R = %TRIM(V)
     C                   EVAL      MSG = 'CT2b [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      V = '	a	'
     C                   EVAL      R = %TRIML(V)
     C                   EVAL      MSG = 'CT2l [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   EVAL      V = '	a	'
     C                   EVAL      R = %TRIMR(V)
     C                   EVAL      MSG = 'CT2r [' + R + '/'
     C                   EVAL      MSG = MSG + %CHAR(%LEN(R)) + ']'
     C     MSG           DSPLY
     C                   SETON                                        LR
