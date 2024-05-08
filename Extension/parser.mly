%{
    open Ast
%}

%token LT EQUAL GT LTEQUAL GTEQUAL NOT
%token IMPRIME SI ALORS VAVERS ENTREE FIN REM NL
%token PLUS MINUS TIME SLASH LPAREN RPAREN COMMA
%token EOF CR
%token SOUSROUTINE RETOURNE
%token <char> VAR
%token <string> STRING
%token <int> NOMBRE


%start<Ast.programme>input

%%

input : x=list(ligne) EOF {Programme(x)}

ligne : n=NOMBRE o=instr option(CR) {Ligne(n,o)}

instr : IMPRIME l=expr_list {Imprime(l)}
|SI e1=expression r=relop e2=expression ALORS i=instr {Si(e1,r,e2,i)}
|VAVERS e=expression {Vavers(e)}
|ENTREE l=separated_nonempty_list(COMMA,VAR) {Entree(l)}
|ass = assignment_list { Affectation(ass) }
|ass = multiple_assignment{ Affectation (ass) }
|FIN {Fin}
|REM s=STRING {Rem(s)}
|NL {Nl}
|SOUSROUTINE e=expression { Sousroutine(e) }
|RETOURNE { Retourne }

// Extension 1
// plusieurs assignation sur une même ligne
assignment : var=VAR EQUAL expr=expression { (var,expr) }
assignment_list : l=separated_nonempty_list(COMMA, assignment){ l }

// Extension 2
// VAR,VAR,...=EXPR,EXPR,...
multiple_assignment :v_separ=VAR COMMA vars=separated_nonempty_list(COMMA, VAR) EQUAL exprs=separated_nonempty_list(COMMA, expression) { List.combine (v_separ::vars) exprs }

expr_list : l=separated_nonempty_list(COMMA,expr_i) {l}

expr_i : 
x=STRING {St(String.sub x 1 ((String.length x)-2))} 
| x=expression {Exp(x)}

expression : 
| MINUS t=term l=list(term_i) {Expression((Moins,t)::l)}
| PLUS t=term l=list(term_i) {Expression((Plus,t)::l)}
| t=term l=list(term_i) {Expression((None,t)::l)}


term_i :
|PLUS t=term {(Plus,t)}
|MINUS t=term {(Moins,t)}

term : 
|f=facteur l=list(sep_term){Term((None,f)::l)}

sep_term:
| TIME x=facteur {(Time,x)}
| SLASH x=facteur{(Divide,x)}

facteur :
| x=VAR {Var(x) }
| n=NOMBRE {Nombre(n)}
| LPAREN e=expression RPAREN {Fexpression(e)}

relop : 
GT        {Gt}
| LT      {Lt}
| EQUAL   {Equal}
| GTEQUAL {Gtequal}
| LTEQUAL {Ltequal}
| NOT     {Not}


