type programme = Programme of (ligne)list 

and ligne = Ligne of int * instr 

and instr =
  | Imprime of (expr_i)list
  | Si of expression * relop * expression * instr
  | Vavers of expression
  | Entree of var_list
  | Affectation of char * expression
  | Fin
  | Rem of string 


and expr_i = 
  |St of string
  |Exp of expression

and var_list = char list

and expression =
  |Expression of (operateur*term)list

and term = 
  |Term of (operateur*facteur)list 

and facteur = 
  |Var of char
  |Nombre of int
  |Fexpression of expression

and relop =
  | Lt
  | Equal
  | Gt
  | Ltequal 
  | Gtequal
  | Not

and operateur = 
  |Plus
  |Moins
  |Time
  |Divide
  |None

let rec programme_to_string = function 
  |Programme lst ->(
    let rec ligne_list_to_string = function 
    | [] -> ""
    | a::b -> (ligne_to_string a )^(ligne_list_to_string b)
    in ligne_list_to_string lst 
  )

and ligne_to_string = function 
  |Ligne (n,instruction) -> string_of_int(n)^" "^(instr_to_string instruction)

and instr_to_string = function 
  |Imprime lst -> "Imprime "^(expr_list_to_string lst)^"\n"
  |Si (e1,r,e2,i)  -> "Si "^(expression_to_string e1)^" "^(relop_to_string r)^" "^(expression_to_string e2)^" ALORS "^(instr_to_string i)^"\n"
  |Vavers e -> "Vavers "^(expression_to_string e)^"\n"
  |Entree lst -> "Entree "^(var_list_to_string "" lst)^"\n"
  |Affectation (x,e) -> "Affectation "^(affectation_to_string x e)^"\n" 
  |Fin -> "Fin "^"\n"
  |Rem r-> "Rem "^r^"\n"

and expr_list_to_string = function 
  |[] ->""
  |a::b -> (expr_i_to_string a)^(expr_list_to_string b)

and expr_i_to_string =function 
  |St s -> s
  |Exp e -> expression_to_string e 

and expression_to_string = function 
  | Expression lst ->(
    let rec expression_list_to_string = function 
      |[] -> ""
      |(op,t)::b ->(operateur_to_string op)^(term_to_string t)^(expression_list_to_string b)
  in expression_list_to_string lst
  )

and term_to_string = function 
  |Term lst ->(
    let rec term_list_to_string init = function 
      |[] ->  init
      |(op,f)::b ->term_list_to_string (init^(operateur_to_string op)^(facteur_to_string f)) b 
    
    in term_list_to_string "" lst 
  )

and facteur_to_string = function 
  |Var c  -> (Char.escaped c) 
  |Nombre i -> (string_of_int i) 
  |Fexpression e -> "("^(expression_to_string e)^")"


and relop_to_string = function 
  |Lt -> "<"
  |Equal -> "="
  |Gt -> ">"
  |Ltequal -> "<="
  |Gtequal -> ">="
  |Not -> "<>"

and var_list_to_string init = function 
  |[] -> ""
  |a::b ->( 
    match init with
      | "" -> var_list_to_string (init^(Char.escaped a)) b 
      | _  -> var_list_to_string (init^","^(Char.escaped a)) b 
    )

and affectation_to_string x e =
   (Char.escaped x)^"="^(expression_to_string e)

and operateur_to_string =function 
  |Plus -> "+"
  |Moins -> "-"
  |Time -> "*"
  |Divide -> "/"
  |None -> ""
    





  




