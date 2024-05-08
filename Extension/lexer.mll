{
open Parser
}

let layout = [ ' ' '\t' '\b' '\n' '\r' ] | "\r\n"
let nombre = [ '0'-'9' ]+
let string = "\"" [ ',' ' ' '_' ';' ':' '(' ')' '.' 'a'-'z' 'A'-'Z' '\'' '0'-'9' '=']*"\""
let var = ['A'-'Z']
rule main = parse
| var as v  {VAR(v) } 
| ')'		    {RPAREN}
| '('	    	{LPAREN}
| "="           {EQUAL}
| '>'           {GT}
| '<'           {LT}
| ">="          {GTEQUAL}
| "<="          {LTEQUAL}
| "<>"          {NOT}
| "><"          {NOT}
| "*"           {TIME}
| "/"           {SLASH}
| ","           {COMMA}
| '+'           {PLUS}
| '-'           {MINUS}
| "IMPRIME"     {IMPRIME}
| "SI"          {SI}
| "ALORS"       {ALORS}
| "VAVERS"      {VAVERS}
| "ENTREE"      {ENTREE}
| "FIN"         {FIN}
| "REM"         {REM}
| "NL"          {NL}
| "SOUSROUTINE" {SOUSROUTINE}
| "RETOURNE"    {RETOURNE}
| eof           {EOF}
| "\n"          {CR}
| "\r"          {CR}
| nombre as n   {NOMBRE(int_of_string n)}
| string as s   {STRING (s)}
| layout+ {main lexbuf}
| _  { failwith "unexpected character" }
