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
  (*|None*)
    





  




