     V* ==============================================================
     D* 25/11/24
     D* Purpose: Must fire the following errors during execution of (EVAL, not Z-ADD: on IBM i Z-ADD truncates)
     D* line 8 - 241122 cannot be assigned to RES of type NumberType(entireDigits=4, decimalDigits=0, rpgType=S)
     V* ==============================================================
     D SRC             S              6  0 INZ(241122)
     D RES             S              4  0
     C                   EVAL      RES = SRC