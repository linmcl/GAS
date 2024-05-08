
(* The type of tokens. *)

type token = 
  | VAVERS
  | VAR of (char)
  | TIME
  | STRING of (string)
  | SOUSROUTINE
  | SLASH
  | SI
  | RPAREN
  | RETOURNE
  | REM
  | PLUS
  | NOT
  | NOMBRE of (int)
  | NL
  | MINUS
  | LTEQUAL
  | LT
  | LPAREN
  | IMPRIME
  | GTEQUAL
  | GT
  | FIN
  | EQUAL
  | EOF
  | ENTREE
  | CR
  | COMMA
  | ALORS

(* This exception is raised by the monolithic API functions. *)

exception Error

(* The monolithic API. *)

val input: (Lexing.lexbuf -> token) -> Lexing.lexbuf -> (Ast.programme)
