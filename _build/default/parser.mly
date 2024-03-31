%{
%}

%token LT EQUAL GT LTEQUAL GTEQUAL 
%token IMPRIME SI ALORS VAVERS ENTREE FIN REM 
%token PLUS MINUS TIME SLASH LPAREN RPAREN COMMA
%token EOF CR
%token <char> VAR
%token <string> STRING
%token <int> NOMBRE

%start<_>input

%%

input : ligne EOF {}

ligne : NOMBRE instr CR {}

instr : IMPRIME nonempty_list(expr_list) {}
|SI expression relop expression ALORS instr {}
|VAVERS expression {}
|ENTREE separated_nonempty_list(COMMA,VAR) {}
|VAR EQUAL expression {}
|FIN {}
|REM STRING {}


expr_list : 
STRING {} 
| expression {}

expr :
PLUS term {}
| MINUS term {}
| term {}

expression : separated_nonempty_list(COMMA,expr) {}

term : 
separated_nonempty_list(sep_term,facteur)  {}

sep_term:
TIME {}
| SLASH {}

facteur :
VAR {}
| NOMBRE {}
| LPAREN expression RPAREN {}

relop : 
GT        {}
| LT      {}
| EQUAL   {}
| GTEQUAL {}
| LTEQUAL {}


