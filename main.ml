open Parser
let lexbuf = Lexing.from_channel stdin 

(*let rec eval = function*)

let to_string t = match t with 
   VAVERS -> "VAVERS"
  | VAR i  -> "VAR:"^(Char.escaped i )
  | TIME -> "TIME"
  | STRING  i -> "STRING:"^i
  | SLASH -> "SLASH"
  | SI -> "SI"
  | RPAREN -> "RPAREN"
  | REM -> "REM"
  | PLUS -> "REM"
  | NOMBRE  i -> "NOMBRE:"^string_of_int(i)
  | MINUS -> "MINUS"
  | LTEQUAL -> "LTEQUAL"
  | LT -> "LT"
  | LPAREN -> "LPAREN"
  | IMPRIME -> "IMPRIME"
  | GTEQUAL -> "GTEQUAL"
  | GT -> "GT"
  | FIN -> "FIN"
  | EQUAL -> "EQUAL"
  | NOT -> "NOT"
  | EOF -> "EOF"
  | ENTREE -> "ENTREE"
  | CR -> "CR"
  | COMMA -> "COMMA"
  | ALORS -> "ALORS"

let rec f t =
print_string ((to_string t )^" ");
if t != EOF then
  f (Lexer.main lexbuf)
else
  print_newline()
let _ = f (Lexer.main lexbuf)


