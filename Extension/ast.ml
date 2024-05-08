exception NoAffectation of string
exception NotValidOperator
exception NotFound
exception EmptyAffectation 

(*tableau contenant les affectations des 26 variables (A-Z)*)
let varTab : int option array = Array.make 26 None 

(*renvoi l'index du caractere dans le tableau varTab *)  
let get_index_of_var v = (int_of_char v)-(int_of_char 'A')

(*renvoi la valeur du caractere dans le tableau varTab*) 
let get_value_of_var v =
  match (Array.get varTab (get_index_of_var v)) with 
  |Some(i) -> i 
  |None -> raise (NoAffectation ("No Affectation for "^(Char.escaped v)))

  (*modifie la valeur de la variable c avec la valeur v *)
let set_varTab c v = Array.set varTab (get_index_of_var c) (Some(v)) 

(*pile pour les sous-routines*)
let subroutine_stack = Stack.create ()

(*ast*)
type programme = Programme of (ligne)list 
and ligne = Ligne of int * instr 

and instr =
  | Imprime of (expr_i)list
  | Si of expression * relop * expression * instr
  | Vavers of expression
  | Entree of var_list
  | Affectation of (char * expression) list
  | Sousroutine of expression
  | Retourne
  | Fin
  | Rem of string 
  | Nl
  | Vide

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

(* renvoi le programme à partir d'un num de ligne (num compris)*)
let rec get_line_list_from_num lst num = 
  match lst with 
  |[] -> raise NotFound
  |Ligne(no,e)::r -> 
    if no = num then (Ligne(no,e)::r) 
    else get_line_list_from_num r num  
    
(*trie un programme par numéro de ligne en gardant pas les doublons *)
let rec order_programme_by_num_line prg = 
  match prg with 
  |Programme lst -> Programme(order_list_line_by_num lst)

and order_list_line_by_num lst = 
  List.sort_uniq order_line_by_num (List.rev lst) 

and order_line_by_num l1 l2 = 
  let Ligne(n1,_)=l1 in 
  let Ligne(n2,_)=l2 in 
  if n1 = n2 then 0 
  else if n1 < n2 then -1
  else 1

(*renvoi la valeur d'une expression*)
let rec eval_expression = function 
  |Expression l ->(
    let rec eval_list_expression lst init = 
      match lst with
      |[] -> init
      |(op,v)::b ->
         (match op with 
          |Plus -> eval_list_expression b (init + (eval_term v))
          |Moins -> eval_list_expression b (init - (eval_term v))
          |None -> eval_list_expression b (init + (eval_term v))
          |_-> raise NotValidOperator    
         )
      in 
      match l with
      |[] -> raise EmptyAffectation 
      |_ -> eval_list_expression l 0                                       
    )

and eval_term = function
  |Term l ->(
    let rec eval_list_term lst init = 
      match lst with
      |[] -> init
      |(op,v)::b ->
        (match op with 
          |Divide -> eval_list_term b (init / (eval_facteur v))
          |Time -> eval_list_term b (init * (eval_facteur v))
          |None -> eval_list_term b ((eval_facteur v))
          |_-> raise NotValidOperator      
        )
      in 
      match l with
      |[] -> raise EmptyAffectation 
      |_ -> eval_list_term l 0                                         
    )

and eval_facteur = function 
  |Var i -> get_value_of_var i 
  |Nombre i -> i
  |Fexpression e -> eval_expression e 


let get_current_line act_lst =
  match act_lst with
  | Ligne(num, _)::_ -> num
  | [] -> failwith "Erreur : Pas de ligne actuelle"

let set_current_line line tot_lst =
  get_line_list_from_num tot_lst line

let rec get_next_non_empty_line line tot_lst =
  match get_line_list_from_num tot_lst (line + 1) with
  | Ligne(_, Vide)::_ -> get_next_non_empty_line (line + 1) tot_lst
  | lst -> lst

let jump_to_line line =
  let current_line = get_current_line () in
  Stack.push current_line subroutine_stack;
  set_current_line line

let return_to_line_after_last_sousroutine () =
  if Stack.is_empty subroutine_stack then
    failwith "Erreur : RETOURNE sans SOUSROUTINE correspondante"
  else
    let last_subroutine_line = Stack.pop subroutine_stack in
    let next_line = get_next_non_empty_line last_subroutine_line in
    set_current_line next_line


(*execute le programme *)
let rec execute_programme prg=
  let Programme(lst) = order_programme_by_num_line prg in 
  execute_list_of_line lst lst 

and execute_list_of_line act_lst tot_lst = 
  match act_lst with 
  |[] -> ()
  |Ligne(_,inst)::r_lst ->
    let next_line = (execute_instr inst) in 
    if next_line = -1  then  execute_list_of_line r_lst tot_lst 
    else if next_line = -2 then ()
    else execute_list_of_line (get_line_list_from_num tot_lst next_line) tot_lst

and execute_instr inst  =
  match inst with 
  |Imprime lst -> Printf.printf "%s%!" (eval_expr_list_to_string lst);-1
  |Si (e1,r,e2,i) -> 
    if eval_expression_relop (eval_expression e1) r (eval_expression e2) then execute_instr i else -1  
  |Vavers e -> eval_expression e 
  |Entree vlist -> get_entree vlist
  |Affectation ass ->
    (match ass with
    | [] -> () 
    | [(v, e)] -> set_varTab v (eval_expression e) 
    | _ ->
        let evaluated_expressions = List.map (fun (_, e) -> eval_expression e) ass in
        let variables = List.map (fun (v, _) -> v) ass in
        if List.length variables <> List.length evaluated_expressions then
            failwith "Le nombre de variables n'est pas bon";
        List.iter2 set_varTab variables evaluated_expressions
    ); -1
  |Sousroutine e -> 
      let line = eval_expression e in
      jump_to_line line;  (* Vous devez implémenter cette fonction *)
      -1
  |Retourne -> 
      return_to_line_after_last_sousroutine ();  (* Vous devez implémenter cette fonction *)
      -1
  |Fin -> -2
  |Rem _ -> -1
  |Nl -> Format.print_newline () ;-1

and eval_expr_list_to_string lst = 
  match lst with 
  |[] -> ""
  |(St s)::r_lst -> s^(eval_expr_list_to_string r_lst)
  |(Exp  e)::r_lst -> (string_of_int(eval_expression e))^(eval_expr_list_to_string r_lst)

and eval_expression_relop exp1 rel exp2 =
  match rel with 
  |Lt -> exp1 < exp2
  |Equal -> exp1 = exp2
  |Gt ->  exp1 > exp2
  |Ltequal -> exp1 <= exp2
  |Gtequal -> exp1 >=  exp2
  |Not ->  exp1 <> exp2

  (*lis sur stdin pour l'instruction ENTREE*)
and get_entree vlist = match vlist with 
  |[] -> -1
  |v::rlist ->( 
    Printf.printf "%c = ?\n%!" v ; 
    try let value = (int_of_string (Stdlib.read_line())) in
      set_varTab v value;get_entree rlist
    with Failure _ -> Stdlib.print_endline "Entrez une valeur entiere" ;get_entree (v::rlist) )
