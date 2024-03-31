type instr =
  | IMPRIME of string list
  | SI of expression * relop * expression * instr
  | VAVERS of expression
  | ENTREE of char list
  | AFFECTATION of char * expression
  | FIN
  | REM of string list

and ligne = LIGNE of int * instr 

and relop =
  | LT
  | EQUAL
  | GT
  | LTEQUAL
  | GTEQUAL

and expression =
  | PLUS of expression * expression
  | MINUS of expression * expression
  | VAR of char
  | NOMBRE of int



  




