
module MenhirBasics = struct
  
  exception Error
  
  let _eRR =
    fun _s ->
      raise Error
  
  type token = 
    | VAVERS
    | VAR of (
# 9 "parser.mly"
       (char)
# 16 "parser.ml"
  )
    | TIME
    | STRING of (
# 10 "parser.mly"
       (string)
# 22 "parser.ml"
  )
    | SLASH
    | SI
    | RPAREN
    | REM
    | PLUS
    | NOT
    | NOMBRE of (
# 11 "parser.mly"
       (int)
# 33 "parser.ml"
  )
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
  
end

include MenhirBasics

# 1 "parser.mly"
  
    open Ast

# 59 "parser.ml"

type ('s, 'r) _menhir_state = 
  | MenhirState00 : ('s, _menhir_box_input) _menhir_state
    (** State 00.
        Stack shape : .
        Start symbol: input. *)

  | MenhirState01 : (('s, _menhir_box_input) _menhir_cell1_NOMBRE, _menhir_box_input) _menhir_state
    (** State 01.
        Stack shape : NOMBRE.
        Start symbol: input. *)

  | MenhirState02 : (('s, _menhir_box_input) _menhir_cell1_VAVERS, _menhir_box_input) _menhir_state
    (** State 02.
        Stack shape : VAVERS.
        Start symbol: input. *)

  | MenhirState04 : (('s, _menhir_box_input) _menhir_cell1_PLUS, _menhir_box_input) _menhir_state
    (** State 04.
        Stack shape : PLUS.
        Start symbol: input. *)

  | MenhirState06 : (('s, _menhir_box_input) _menhir_cell1_LPAREN, _menhir_box_input) _menhir_state
    (** State 06.
        Stack shape : LPAREN.
        Start symbol: input. *)

  | MenhirState07 : (('s, _menhir_box_input) _menhir_cell1_MINUS, _menhir_box_input) _menhir_state
    (** State 07.
        Stack shape : MINUS.
        Start symbol: input. *)

  | MenhirState08 : ((('s, _menhir_box_input) _menhir_cell1_MINUS, _menhir_box_input) _menhir_cell1_term, _menhir_box_input) _menhir_state
    (** State 08.
        Stack shape : MINUS term.
        Start symbol: input. *)

  | MenhirState09 : (('s, _menhir_box_input) _menhir_cell1_PLUS, _menhir_box_input) _menhir_state
    (** State 09.
        Stack shape : PLUS.
        Start symbol: input. *)

  | MenhirState11 : (('s, _menhir_box_input) _menhir_cell1_facteur, _menhir_box_input) _menhir_state
    (** State 11.
        Stack shape : facteur.
        Start symbol: input. *)

  | MenhirState12 : (('s, _menhir_box_input) _menhir_cell1_TIME, _menhir_box_input) _menhir_state
    (** State 12.
        Stack shape : TIME.
        Start symbol: input. *)

  | MenhirState14 : (('s, _menhir_box_input) _menhir_cell1_SLASH, _menhir_box_input) _menhir_state
    (** State 14.
        Stack shape : SLASH.
        Start symbol: input. *)

  | MenhirState16 : (('s, _menhir_box_input) _menhir_cell1_sep_term, _menhir_box_input) _menhir_state
    (** State 16.
        Stack shape : sep_term.
        Start symbol: input. *)

  | MenhirState19 : (('s, _menhir_box_input) _menhir_cell1_MINUS, _menhir_box_input) _menhir_state
    (** State 19.
        Stack shape : MINUS.
        Start symbol: input. *)

  | MenhirState21 : (('s, _menhir_box_input) _menhir_cell1_term_i, _menhir_box_input) _menhir_state
    (** State 21.
        Stack shape : term_i.
        Start symbol: input. *)

  | MenhirState24 : (('s, _menhir_box_input) _menhir_cell1_term, _menhir_box_input) _menhir_state
    (** State 24.
        Stack shape : term.
        Start symbol: input. *)

  | MenhirState28 : ((('s, _menhir_box_input) _menhir_cell1_PLUS, _menhir_box_input) _menhir_cell1_term, _menhir_box_input) _menhir_state
    (** State 28.
        Stack shape : PLUS term.
        Start symbol: input. *)

  | MenhirState32 : (('s, _menhir_box_input) _menhir_cell1_VAR, _menhir_box_input) _menhir_state
    (** State 32.
        Stack shape : VAR.
        Start symbol: input. *)

  | MenhirState34 : (('s, _menhir_box_input) _menhir_cell1_VAR, _menhir_box_input) _menhir_state
    (** State 34.
        Stack shape : VAR.
        Start symbol: input. *)

  | MenhirState36 : (('s, _menhir_box_input) _menhir_cell1_VAR, _menhir_box_input) _menhir_state
    (** State 36.
        Stack shape : VAR.
        Start symbol: input. *)

  | MenhirState39 : ((('s, _menhir_box_input) _menhir_cell1_VAR, _menhir_box_input) _menhir_cell1_separated_nonempty_list_COMMA_VAR_, _menhir_box_input) _menhir_state
    (** State 39.
        Stack shape : VAR separated_nonempty_list(COMMA,VAR).
        Start symbol: input. *)

  | MenhirState42 : (('s, _menhir_box_input) _menhir_cell1_expression, _menhir_box_input) _menhir_state
    (** State 42.
        Stack shape : expression.
        Start symbol: input. *)

  | MenhirState44 : (('s, _menhir_box_input) _menhir_cell1_SI, _menhir_box_input) _menhir_state
    (** State 44.
        Stack shape : SI.
        Start symbol: input. *)

  | MenhirState52 : ((('s, _menhir_box_input) _menhir_cell1_SI, _menhir_box_input) _menhir_cell1_expression _menhir_cell0_relop, _menhir_box_input) _menhir_state
    (** State 52.
        Stack shape : SI expression relop.
        Start symbol: input. *)

  | MenhirState54 : (((('s, _menhir_box_input) _menhir_cell1_SI, _menhir_box_input) _menhir_cell1_expression _menhir_cell0_relop, _menhir_box_input) _menhir_cell1_expression, _menhir_box_input) _menhir_state
    (** State 54.
        Stack shape : SI expression relop expression.
        Start symbol: input. *)

  | MenhirState58 : (('s, _menhir_box_input) _menhir_cell1_IMPRIME, _menhir_box_input) _menhir_state
    (** State 58.
        Stack shape : IMPRIME.
        Start symbol: input. *)

  | MenhirState64 : (('s, _menhir_box_input) _menhir_cell1_expr_i, _menhir_box_input) _menhir_state
    (** State 64.
        Stack shape : expr_i.
        Start symbol: input. *)

  | MenhirState67 : (('s, _menhir_box_input) _menhir_cell1_ENTREE, _menhir_box_input) _menhir_state
    (** State 67.
        Stack shape : ENTREE.
        Start symbol: input. *)

  | MenhirState74 : (('s, _menhir_box_input) _menhir_cell1_assignment, _menhir_box_input) _menhir_state
    (** State 74.
        Stack shape : assignment.
        Start symbol: input. *)

  | MenhirState82 : (('s, _menhir_box_input) _menhir_cell1_ligne, _menhir_box_input) _menhir_state
    (** State 82.
        Stack shape : ligne.
        Start symbol: input. *)


and ('s, 'r) _menhir_cell1_assignment = 
  | MenhirCell1_assignment of 's * ('s, 'r) _menhir_state * (char * Ast.expression)

and ('s, 'r) _menhir_cell1_expr_i = 
  | MenhirCell1_expr_i of 's * ('s, 'r) _menhir_state * (Ast.expr_i)

and ('s, 'r) _menhir_cell1_expression = 
  | MenhirCell1_expression of 's * ('s, 'r) _menhir_state * (Ast.expression)

and ('s, 'r) _menhir_cell1_facteur = 
  | MenhirCell1_facteur of 's * ('s, 'r) _menhir_state * (Ast.facteur)

and ('s, 'r) _menhir_cell1_instr = 
  | MenhirCell1_instr of 's * ('s, 'r) _menhir_state * (Ast.instr)

and ('s, 'r) _menhir_cell1_ligne = 
  | MenhirCell1_ligne of 's * ('s, 'r) _menhir_state * (Ast.ligne)

and 's _menhir_cell0_relop = 
  | MenhirCell0_relop of 's * (Ast.relop)

and ('s, 'r) _menhir_cell1_sep_term = 
  | MenhirCell1_sep_term of 's * ('s, 'r) _menhir_state * (Ast.operateur * Ast.facteur)

and ('s, 'r) _menhir_cell1_separated_nonempty_list_COMMA_VAR_ = 
  | MenhirCell1_separated_nonempty_list_COMMA_VAR_ of 's * ('s, 'r) _menhir_state * (Ast.var_list)

and ('s, 'r) _menhir_cell1_term = 
  | MenhirCell1_term of 's * ('s, 'r) _menhir_state * (Ast.term)

and ('s, 'r) _menhir_cell1_term_i = 
  | MenhirCell1_term_i of 's * ('s, 'r) _menhir_state * (Ast.operateur * Ast.term)

and ('s, 'r) _menhir_cell1_ENTREE = 
  | MenhirCell1_ENTREE of 's * ('s, 'r) _menhir_state

and ('s, 'r) _menhir_cell1_IMPRIME = 
  | MenhirCell1_IMPRIME of 's * ('s, 'r) _menhir_state

and ('s, 'r) _menhir_cell1_LPAREN = 
  | MenhirCell1_LPAREN of 's * ('s, 'r) _menhir_state

and ('s, 'r) _menhir_cell1_MINUS = 
  | MenhirCell1_MINUS of 's * ('s, 'r) _menhir_state

and ('s, 'r) _menhir_cell1_NOMBRE = 
  | MenhirCell1_NOMBRE of 's * ('s, 'r) _menhir_state * (
# 11 "parser.mly"
       (int)
# 257 "parser.ml"
)

and ('s, 'r) _menhir_cell1_PLUS = 
  | MenhirCell1_PLUS of 's * ('s, 'r) _menhir_state

and ('s, 'r) _menhir_cell1_SI = 
  | MenhirCell1_SI of 's * ('s, 'r) _menhir_state

and ('s, 'r) _menhir_cell1_SLASH = 
  | MenhirCell1_SLASH of 's * ('s, 'r) _menhir_state

and ('s, 'r) _menhir_cell1_TIME = 
  | MenhirCell1_TIME of 's * ('s, 'r) _menhir_state

and ('s, 'r) _menhir_cell1_VAR = 
  | MenhirCell1_VAR of 's * ('s, 'r) _menhir_state * (
# 9 "parser.mly"
       (char)
# 276 "parser.ml"
)

and ('s, 'r) _menhir_cell1_VAVERS = 
  | MenhirCell1_VAVERS of 's * ('s, 'r) _menhir_state

and _menhir_box_input = 
  | MenhirBox_input of (Ast.programme) [@@unboxed]

let _menhir_action_01 =
  fun e v ->
    (
# 32 "parser.mly"
                                      ( (v, e) )
# 290 "parser.ml"
     : (char * Ast.expression))

let _menhir_action_02 =
  fun l ->
    (
# 36 "parser.mly"
                                                             ( l )
# 298 "parser.ml"
     : ((char * Ast.expression) list))

let _menhir_action_03 =
  fun x ->
    (
# 43 "parser.mly"
         (St(String.sub x 1 ((String.length x)-2)))
# 306 "parser.ml"
     : (Ast.expr_i))

let _menhir_action_04 =
  fun x ->
    (
# 44 "parser.mly"
               (Exp(x))
# 314 "parser.ml"
     : (Ast.expr_i))

let _menhir_action_05 =
  fun l ->
    (
# 40 "parser.mly"
                                                    (l)
# 322 "parser.ml"
     : (Ast.expr_i list))

let _menhir_action_06 =
  fun l t ->
    (
# 47 "parser.mly"
                              (Expression((Moins,t)::l))
# 330 "parser.ml"
     : (Ast.expression))

let _menhir_action_07 =
  fun l t ->
    (
# 48 "parser.mly"
                             (Expression((Plus,t)::l))
# 338 "parser.ml"
     : (Ast.expression))

let _menhir_action_08 =
  fun l t ->
    (
# 49 "parser.mly"
                        (Expression((None,t)::l))
# 346 "parser.ml"
     : (Ast.expression))

let _menhir_action_09 =
  fun x ->
    (
# 64 "parser.mly"
        (Var(x) )
# 354 "parser.ml"
     : (Ast.facteur))

let _menhir_action_10 =
  fun n ->
    (
# 65 "parser.mly"
           (Nombre(n))
# 362 "parser.ml"
     : (Ast.facteur))

let _menhir_action_11 =
  fun e ->
    (
# 66 "parser.mly"
                             (Fexpression(e))
# 370 "parser.ml"
     : (Ast.facteur))

let _menhir_action_12 =
  fun x ->
    (
# 18 "parser.mly"
                          (Programme(x))
# 378 "parser.ml"
     : (Ast.programme))

let _menhir_action_13 =
  fun l ->
    (
# 22 "parser.mly"
                            (Imprime(l))
# 386 "parser.ml"
     : (Ast.instr))

let _menhir_action_14 =
  fun e1 e2 i r ->
    (
# 23 "parser.mly"
                                                      (Si(e1,r,e2,i))
# 394 "parser.ml"
     : (Ast.instr))

let _menhir_action_15 =
  fun e ->
    (
# 24 "parser.mly"
                     (Vavers(e))
# 402 "parser.ml"
     : (Ast.instr))

let _menhir_action_16 =
  fun l ->
    (
# 25 "parser.mly"
                                             (Entree(l))
# 410 "parser.ml"
     : (Ast.instr))

let _menhir_action_17 =
  fun ass ->
    (
# 26 "parser.mly"
                          ( Affectation(ass) )
# 418 "parser.ml"
     : (Ast.instr))

let _menhir_action_18 =
  fun ass ->
    (
# 27 "parser.mly"
                      ( Affectation(ass) )
# 426 "parser.ml"
     : (Ast.instr))

let _menhir_action_19 =
  fun () ->
    (
# 28 "parser.mly"
     (Fin)
# 434 "parser.ml"
     : (Ast.instr))

let _menhir_action_20 =
  fun s ->
    (
# 29 "parser.mly"
              (Rem(s))
# 442 "parser.ml"
     : (Ast.instr))

let _menhir_action_21 =
  fun () ->
    (
# 30 "parser.mly"
    (Nl)
# 450 "parser.ml"
     : (Ast.instr))

let _menhir_action_22 =
  fun n o ->
    (
# 20 "parser.mly"
                                    (Ligne(n,o))
# 458 "parser.ml"
     : (Ast.ligne))

let _menhir_action_23 =
  fun () ->
    (
# 216 "<standard.mly>"
    ( [] )
# 466 "parser.ml"
     : (Ast.ligne list))

let _menhir_action_24 =
  fun x xs ->
    (
# 219 "<standard.mly>"
    ( x :: xs )
# 474 "parser.ml"
     : (Ast.ligne list))

let _menhir_action_25 =
  fun () ->
    (
# 216 "<standard.mly>"
    ( [] )
# 482 "parser.ml"
     : ((Ast.operateur * Ast.facteur) list))

let _menhir_action_26 =
  fun x xs ->
    (
# 219 "<standard.mly>"
    ( x :: xs )
# 490 "parser.ml"
     : ((Ast.operateur * Ast.facteur) list))

let _menhir_action_27 =
  fun () ->
    (
# 216 "<standard.mly>"
    ( [] )
# 498 "parser.ml"
     : ((Ast.operateur * Ast.term) list))

let _menhir_action_28 =
  fun x xs ->
    (
# 219 "<standard.mly>"
    ( x :: xs )
# 506 "parser.ml"
     : ((Ast.operateur * Ast.term) list))

let _menhir_action_29 =
  fun c exprs vars ->
    (
# 34 "parser.mly"
                                                                                                                                  ( List.combine (c::vars) exprs )
# 514 "parser.ml"
     : ((char * Ast.expression) list))

let _menhir_action_30 =
  fun () ->
    (
# 111 "<standard.mly>"
    ( None )
# 522 "parser.ml"
     : (unit option))

let _menhir_action_31 =
  fun x ->
    (
# 114 "<standard.mly>"
    ( Some x )
# 530 "parser.ml"
     : (unit option))

let _menhir_action_32 =
  fun () ->
    (
# 69 "parser.mly"
          (Gt)
# 538 "parser.ml"
     : (Ast.relop))

let _menhir_action_33 =
  fun () ->
    (
# 70 "parser.mly"
          (Lt)
# 546 "parser.ml"
     : (Ast.relop))

let _menhir_action_34 =
  fun () ->
    (
# 71 "parser.mly"
          (Equal)
# 554 "parser.ml"
     : (Ast.relop))

let _menhir_action_35 =
  fun () ->
    (
# 72 "parser.mly"
          (Gtequal)
# 562 "parser.ml"
     : (Ast.relop))

let _menhir_action_36 =
  fun () ->
    (
# 73 "parser.mly"
          (Ltequal)
# 570 "parser.ml"
     : (Ast.relop))

let _menhir_action_37 =
  fun () ->
    (
# 74 "parser.mly"
          (Not)
# 578 "parser.ml"
     : (Ast.relop))

let _menhir_action_38 =
  fun x ->
    (
# 60 "parser.mly"
                 ((Time,x))
# 586 "parser.ml"
     : (Ast.operateur * Ast.facteur))

let _menhir_action_39 =
  fun x ->
    (
# 61 "parser.mly"
                 ((Divide,x))
# 594 "parser.ml"
     : (Ast.operateur * Ast.facteur))

let _menhir_action_40 =
  fun x ->
    (
# 250 "<standard.mly>"
    ( [ x ] )
# 602 "parser.ml"
     : (Ast.var_list))

let _menhir_action_41 =
  fun x xs ->
    (
# 253 "<standard.mly>"
    ( x :: xs )
# 610 "parser.ml"
     : (Ast.var_list))

let _menhir_action_42 =
  fun x ->
    (
# 250 "<standard.mly>"
    ( [ x ] )
# 618 "parser.ml"
     : ((char * Ast.expression) list))

let _menhir_action_43 =
  fun x xs ->
    (
# 253 "<standard.mly>"
    ( x :: xs )
# 626 "parser.ml"
     : ((char * Ast.expression) list))

let _menhir_action_44 =
  fun x ->
    (
# 250 "<standard.mly>"
    ( [ x ] )
# 634 "parser.ml"
     : (Ast.expr_i list))

let _menhir_action_45 =
  fun x xs ->
    (
# 253 "<standard.mly>"
    ( x :: xs )
# 642 "parser.ml"
     : (Ast.expr_i list))

let _menhir_action_46 =
  fun x ->
    (
# 250 "<standard.mly>"
    ( [ x ] )
# 650 "parser.ml"
     : (Ast.expression list))

let _menhir_action_47 =
  fun x xs ->
    (
# 253 "<standard.mly>"
    ( x :: xs )
# 658 "parser.ml"
     : (Ast.expression list))

let _menhir_action_48 =
  fun f l ->
    (
# 57 "parser.mly"
                           (Term((None,f)::l))
# 666 "parser.ml"
     : (Ast.term))

let _menhir_action_49 =
  fun t ->
    (
# 53 "parser.mly"
             ((Plus,t))
# 674 "parser.ml"
     : (Ast.operateur * Ast.term))

let _menhir_action_50 =
  fun t ->
    (
# 54 "parser.mly"
              ((Moins,t))
# 682 "parser.ml"
     : (Ast.operateur * Ast.term))

let _menhir_print_token : token -> string =
  fun _tok ->
    match _tok with
    | ALORS ->
        "ALORS"
    | COMMA ->
        "COMMA"
    | CR ->
        "CR"
    | ENTREE ->
        "ENTREE"
    | EOF ->
        "EOF"
    | EQUAL ->
        "EQUAL"
    | FIN ->
        "FIN"
    | GT ->
        "GT"
    | GTEQUAL ->
        "GTEQUAL"
    | IMPRIME ->
        "IMPRIME"
    | LPAREN ->
        "LPAREN"
    | LT ->
        "LT"
    | LTEQUAL ->
        "LTEQUAL"
    | MINUS ->
        "MINUS"
    | NL ->
        "NL"
    | NOMBRE _ ->
        "NOMBRE"
    | NOT ->
        "NOT"
    | PLUS ->
        "PLUS"
    | REM ->
        "REM"
    | RPAREN ->
        "RPAREN"
    | SI ->
        "SI"
    | SLASH ->
        "SLASH"
    | STRING _ ->
        "STRING"
    | TIME ->
        "TIME"
    | VAR _ ->
        "VAR"
    | VAVERS ->
        "VAVERS"

let _menhir_fail : unit -> 'a =
  fun () ->
    Printf.eprintf "Internal failure -- please contact the parser generator's developers.\n%!";
    assert false

include struct
  
  [@@@ocaml.warning "-4-37"]
  
  let _menhir_run_80 : type  ttv_stack. ttv_stack -> _ -> _menhir_box_input =
    fun _menhir_stack _v ->
      let x = _v in
      let _v = _menhir_action_12 x in
      MenhirBox_input _v
  
  let rec _menhir_run_83 : type  ttv_stack. (ttv_stack, _menhir_box_input) _menhir_cell1_ligne -> _ -> _menhir_box_input =
    fun _menhir_stack _v ->
      let MenhirCell1_ligne (_menhir_stack, _menhir_s, x) = _menhir_stack in
      let xs = _v in
      let _v = _menhir_action_24 x xs in
      _menhir_goto_list_ligne_ _menhir_stack _v _menhir_s
  
  and _menhir_goto_list_ligne_ : type  ttv_stack. ttv_stack -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _menhir_box_input =
    fun _menhir_stack _v _menhir_s ->
      match _menhir_s with
      | MenhirState82 ->
          _menhir_run_83 _menhir_stack _v
      | MenhirState00 ->
          _menhir_run_80 _menhir_stack _v
      | _ ->
          _menhir_fail ()
  
  let rec _menhir_run_01 : type  ttv_stack. ttv_stack -> _ -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s ->
      let _menhir_stack = MenhirCell1_NOMBRE (_menhir_stack, _menhir_s, _v) in
      let _menhir_s = MenhirState01 in
      let _tok = _menhir_lexer _menhir_lexbuf in
      match (_tok : MenhirBasics.token) with
      | VAVERS ->
          _menhir_run_02 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | VAR _v ->
          _menhir_run_31 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
      | SI ->
          _menhir_run_44 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | REM ->
          _menhir_run_55 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | NL ->
          _menhir_run_57 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | IMPRIME ->
          _menhir_run_58 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | FIN ->
          _menhir_run_66 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | ENTREE ->
          _menhir_run_67 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | _ ->
          _eRR ()
  
  and _menhir_run_02 : type  ttv_stack. ttv_stack -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s ->
      let _menhir_stack = MenhirCell1_VAVERS (_menhir_stack, _menhir_s) in
      let _menhir_s = MenhirState02 in
      let _tok = _menhir_lexer _menhir_lexbuf in
      match (_tok : MenhirBasics.token) with
      | VAR _v ->
          _menhir_run_03 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
      | PLUS ->
          _menhir_run_04 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | NOMBRE _v ->
          _menhir_run_05 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
      | MINUS ->
          _menhir_run_07 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | LPAREN ->
          _menhir_run_06 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | _ ->
          _eRR ()
  
  and _menhir_run_03 : type  ttv_stack. ttv_stack -> _ -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s ->
      let _tok = _menhir_lexer _menhir_lexbuf in
      let x = _v in
      let _v = _menhir_action_09 x in
      _menhir_goto_facteur _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  and _menhir_goto_facteur : type  ttv_stack. ttv_stack -> _ -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok ->
      match _menhir_s with
      | MenhirState14 ->
          _menhir_run_15 _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | MenhirState12 ->
          _menhir_run_13 _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | MenhirState64 ->
          _menhir_run_11 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | MenhirState58 ->
          _menhir_run_11 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | MenhirState52 ->
          _menhir_run_11 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | MenhirState44 ->
          _menhir_run_11 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | MenhirState42 ->
          _menhir_run_11 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | MenhirState39 ->
          _menhir_run_11 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | MenhirState32 ->
          _menhir_run_11 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | MenhirState02 ->
          _menhir_run_11 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | MenhirState04 ->
          _menhir_run_11 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | MenhirState06 ->
          _menhir_run_11 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | MenhirState07 ->
          _menhir_run_11 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | MenhirState19 ->
          _menhir_run_11 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | MenhirState09 ->
          _menhir_run_11 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | _ ->
          _menhir_fail ()
  
  and _menhir_run_15 : type  ttv_stack. (ttv_stack, _menhir_box_input) _menhir_cell1_SLASH -> _ -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok ->
      let MenhirCell1_SLASH (_menhir_stack, _menhir_s) = _menhir_stack in
      let x = _v in
      let _v = _menhir_action_39 x in
      _menhir_goto_sep_term _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  and _menhir_goto_sep_term : type  ttv_stack. ttv_stack -> _ -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok ->
      let _menhir_stack = MenhirCell1_sep_term (_menhir_stack, _menhir_s, _v) in
      match (_tok : MenhirBasics.token) with
      | TIME ->
          _menhir_run_12 _menhir_stack _menhir_lexbuf _menhir_lexer MenhirState16
      | SLASH ->
          _menhir_run_14 _menhir_stack _menhir_lexbuf _menhir_lexer MenhirState16
      | ALORS | COMMA | CR | EOF | EQUAL | GT | GTEQUAL | LT | LTEQUAL | MINUS | NOMBRE _ | NOT | PLUS | RPAREN ->
          let _v_0 = _menhir_action_25 () in
          _menhir_run_17 _menhir_stack _menhir_lexbuf _menhir_lexer _v_0 _tok
      | _ ->
          _eRR ()
  
  and _menhir_run_12 : type  ttv_stack. ttv_stack -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s ->
      let _menhir_stack = MenhirCell1_TIME (_menhir_stack, _menhir_s) in
      let _menhir_s = MenhirState12 in
      let _tok = _menhir_lexer _menhir_lexbuf in
      match (_tok : MenhirBasics.token) with
      | VAR _v ->
          _menhir_run_03 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
      | NOMBRE _v ->
          _menhir_run_05 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
      | LPAREN ->
          _menhir_run_06 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | _ ->
          _eRR ()
  
  and _menhir_run_05 : type  ttv_stack. ttv_stack -> _ -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s ->
      let _tok = _menhir_lexer _menhir_lexbuf in
      let n = _v in
      let _v = _menhir_action_10 n in
      _menhir_goto_facteur _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  and _menhir_run_06 : type  ttv_stack. ttv_stack -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s ->
      let _menhir_stack = MenhirCell1_LPAREN (_menhir_stack, _menhir_s) in
      let _menhir_s = MenhirState06 in
      let _tok = _menhir_lexer _menhir_lexbuf in
      match (_tok : MenhirBasics.token) with
      | VAR _v ->
          _menhir_run_03 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
      | PLUS ->
          _menhir_run_04 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | NOMBRE _v ->
          _menhir_run_05 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
      | MINUS ->
          _menhir_run_07 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | LPAREN ->
          _menhir_run_06 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | _ ->
          _eRR ()
  
  and _menhir_run_04 : type  ttv_stack. ttv_stack -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s ->
      let _menhir_stack = MenhirCell1_PLUS (_menhir_stack, _menhir_s) in
      let _menhir_s = MenhirState04 in
      let _tok = _menhir_lexer _menhir_lexbuf in
      match (_tok : MenhirBasics.token) with
      | VAR _v ->
          _menhir_run_03 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
      | NOMBRE _v ->
          _menhir_run_05 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
      | LPAREN ->
          _menhir_run_06 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | _ ->
          _eRR ()
  
  and _menhir_run_07 : type  ttv_stack. ttv_stack -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s ->
      let _menhir_stack = MenhirCell1_MINUS (_menhir_stack, _menhir_s) in
      let _menhir_s = MenhirState07 in
      let _tok = _menhir_lexer _menhir_lexbuf in
      match (_tok : MenhirBasics.token) with
      | VAR _v ->
          _menhir_run_03 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
      | NOMBRE _v ->
          _menhir_run_05 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
      | LPAREN ->
          _menhir_run_06 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | _ ->
          _eRR ()
  
  and _menhir_run_14 : type  ttv_stack. ttv_stack -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s ->
      let _menhir_stack = MenhirCell1_SLASH (_menhir_stack, _menhir_s) in
      let _menhir_s = MenhirState14 in
      let _tok = _menhir_lexer _menhir_lexbuf in
      match (_tok : MenhirBasics.token) with
      | VAR _v ->
          _menhir_run_03 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
      | NOMBRE _v ->
          _menhir_run_05 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
      | LPAREN ->
          _menhir_run_06 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | _ ->
          _eRR ()
  
  and _menhir_run_17 : type  ttv_stack. (ttv_stack, _menhir_box_input) _menhir_cell1_sep_term -> _ -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok ->
      let MenhirCell1_sep_term (_menhir_stack, _menhir_s, x) = _menhir_stack in
      let xs = _v in
      let _v = _menhir_action_26 x xs in
      _menhir_goto_list_sep_term_ _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  and _menhir_goto_list_sep_term_ : type  ttv_stack. ttv_stack -> _ -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok ->
      match _menhir_s with
      | MenhirState11 ->
          _menhir_run_18 _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | MenhirState16 ->
          _menhir_run_17 _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | _ ->
          _menhir_fail ()
  
  and _menhir_run_18 : type  ttv_stack. (ttv_stack, _menhir_box_input) _menhir_cell1_facteur -> _ -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok ->
      let MenhirCell1_facteur (_menhir_stack, _menhir_s, f) = _menhir_stack in
      let l = _v in
      let _v = _menhir_action_48 f l in
      _menhir_goto_term _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  and _menhir_goto_term : type  ttv_stack. ttv_stack -> _ -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok ->
      match _menhir_s with
      | MenhirState04 ->
          _menhir_run_28 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | MenhirState64 ->
          _menhir_run_24 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | MenhirState58 ->
          _menhir_run_24 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | MenhirState52 ->
          _menhir_run_24 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | MenhirState44 ->
          _menhir_run_24 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | MenhirState42 ->
          _menhir_run_24 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | MenhirState39 ->
          _menhir_run_24 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | MenhirState32 ->
          _menhir_run_24 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | MenhirState02 ->
          _menhir_run_24 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | MenhirState06 ->
          _menhir_run_24 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | MenhirState19 ->
          _menhir_run_20 _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | MenhirState09 ->
          _menhir_run_10 _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | MenhirState07 ->
          _menhir_run_08 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | _ ->
          _menhir_fail ()
  
  and _menhir_run_28 : type  ttv_stack. ((ttv_stack, _menhir_box_input) _menhir_cell1_PLUS as 'stack) -> _ -> _ -> _ -> ('stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok ->
      let _menhir_stack = MenhirCell1_term (_menhir_stack, _menhir_s, _v) in
      match (_tok : MenhirBasics.token) with
      | PLUS ->
          _menhir_run_09 _menhir_stack _menhir_lexbuf _menhir_lexer MenhirState28
      | MINUS ->
          _menhir_run_19 _menhir_stack _menhir_lexbuf _menhir_lexer MenhirState28
      | ALORS | COMMA | CR | EOF | EQUAL | GT | GTEQUAL | LT | LTEQUAL | NOMBRE _ | NOT | RPAREN ->
          let _v_0 = _menhir_action_27 () in
          _menhir_run_29 _menhir_stack _menhir_lexbuf _menhir_lexer _v_0 _tok
      | _ ->
          _menhir_fail ()
  
  and _menhir_run_09 : type  ttv_stack. ttv_stack -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s ->
      let _menhir_stack = MenhirCell1_PLUS (_menhir_stack, _menhir_s) in
      let _menhir_s = MenhirState09 in
      let _tok = _menhir_lexer _menhir_lexbuf in
      match (_tok : MenhirBasics.token) with
      | VAR _v ->
          _menhir_run_03 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
      | NOMBRE _v ->
          _menhir_run_05 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
      | LPAREN ->
          _menhir_run_06 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | _ ->
          _eRR ()
  
  and _menhir_run_19 : type  ttv_stack. ttv_stack -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s ->
      let _menhir_stack = MenhirCell1_MINUS (_menhir_stack, _menhir_s) in
      let _menhir_s = MenhirState19 in
      let _tok = _menhir_lexer _menhir_lexbuf in
      match (_tok : MenhirBasics.token) with
      | VAR _v ->
          _menhir_run_03 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
      | NOMBRE _v ->
          _menhir_run_05 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
      | LPAREN ->
          _menhir_run_06 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | _ ->
          _eRR ()
  
  and _menhir_run_29 : type  ttv_stack. ((ttv_stack, _menhir_box_input) _menhir_cell1_PLUS, _menhir_box_input) _menhir_cell1_term -> _ -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok ->
      let MenhirCell1_term (_menhir_stack, _, t) = _menhir_stack in
      let MenhirCell1_PLUS (_menhir_stack, _menhir_s) = _menhir_stack in
      let l = _v in
      let _v = _menhir_action_07 l t in
      _menhir_goto_expression _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  and _menhir_goto_expression : type  ttv_stack. ttv_stack -> _ -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok ->
      match _menhir_s with
      | MenhirState64 ->
          _menhir_run_61 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | MenhirState58 ->
          _menhir_run_61 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | MenhirState52 ->
          _menhir_run_53 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | MenhirState44 ->
          _menhir_run_45 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | MenhirState42 ->
          _menhir_run_41 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | MenhirState39 ->
          _menhir_run_41 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | MenhirState32 ->
          _menhir_run_33 _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | MenhirState02 ->
          _menhir_run_30 _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | MenhirState06 ->
          _menhir_run_26 _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | _ ->
          _menhir_fail ()
  
  and _menhir_run_61 : type  ttv_stack. ttv_stack -> _ -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok ->
      let x = _v in
      let _v = _menhir_action_04 x in
      _menhir_goto_expr_i _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  and _menhir_goto_expr_i : type  ttv_stack. ttv_stack -> _ -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok ->
      match (_tok : MenhirBasics.token) with
      | COMMA ->
          let _menhir_stack = MenhirCell1_expr_i (_menhir_stack, _menhir_s, _v) in
          let _menhir_s = MenhirState64 in
          let _tok = _menhir_lexer _menhir_lexbuf in
          (match (_tok : MenhirBasics.token) with
          | VAR _v ->
              _menhir_run_03 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
          | STRING _v ->
              _menhir_run_59 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
          | PLUS ->
              _menhir_run_04 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | NOMBRE _v ->
              _menhir_run_05 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
          | MINUS ->
              _menhir_run_07 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | LPAREN ->
              _menhir_run_06 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | _ ->
              _eRR ())
      | CR | EOF | NOMBRE _ ->
          let x = _v in
          let _v = _menhir_action_44 x in
          _menhir_goto_separated_nonempty_list_COMMA_expr_i_ _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | _ ->
          _eRR ()
  
  and _menhir_run_59 : type  ttv_stack. ttv_stack -> _ -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s ->
      let _tok = _menhir_lexer _menhir_lexbuf in
      let x = _v in
      let _v = _menhir_action_03 x in
      _menhir_goto_expr_i _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  and _menhir_goto_separated_nonempty_list_COMMA_expr_i_ : type  ttv_stack. ttv_stack -> _ -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok ->
      match _menhir_s with
      | MenhirState64 ->
          _menhir_run_65 _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | MenhirState58 ->
          _menhir_run_60 _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | _ ->
          _menhir_fail ()
  
  and _menhir_run_65 : type  ttv_stack. (ttv_stack, _menhir_box_input) _menhir_cell1_expr_i -> _ -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok ->
      let MenhirCell1_expr_i (_menhir_stack, _menhir_s, x) = _menhir_stack in
      let xs = _v in
      let _v = _menhir_action_45 x xs in
      _menhir_goto_separated_nonempty_list_COMMA_expr_i_ _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  and _menhir_run_60 : type  ttv_stack. (ttv_stack, _menhir_box_input) _menhir_cell1_IMPRIME -> _ -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok ->
      let l = _v in
      let _v = _menhir_action_05 l in
      let MenhirCell1_IMPRIME (_menhir_stack, _menhir_s) = _menhir_stack in
      let l = _v in
      let _v = _menhir_action_13 l in
      _menhir_goto_instr _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  and _menhir_goto_instr : type  ttv_stack. ttv_stack -> _ -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok ->
      match _menhir_s with
      | MenhirState01 ->
          _menhir_run_77 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | MenhirState54 ->
          _menhir_run_71 _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | _ ->
          _menhir_fail ()
  
  and _menhir_run_77 : type  ttv_stack. ((ttv_stack, _menhir_box_input) _menhir_cell1_NOMBRE as 'stack) -> _ -> _ -> _ -> ('stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok ->
      let _menhir_stack = MenhirCell1_instr (_menhir_stack, _menhir_s, _v) in
      match (_tok : MenhirBasics.token) with
      | CR ->
          let _tok = _menhir_lexer _menhir_lexbuf in
          let x = () in
          let _ = _menhir_action_31 x in
          _menhir_goto_option_CR_ _menhir_stack _menhir_lexbuf _menhir_lexer _tok
      | EOF | NOMBRE _ ->
          let _ = _menhir_action_30 () in
          _menhir_goto_option_CR_ _menhir_stack _menhir_lexbuf _menhir_lexer _tok
      | _ ->
          _eRR ()
  
  and _menhir_goto_option_CR_ : type  ttv_stack. ((ttv_stack, _menhir_box_input) _menhir_cell1_NOMBRE, _menhir_box_input) _menhir_cell1_instr -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _tok ->
      let MenhirCell1_instr (_menhir_stack, _, o) = _menhir_stack in
      let MenhirCell1_NOMBRE (_menhir_stack, _menhir_s, n) = _menhir_stack in
      let _v = _menhir_action_22 n o in
      let _menhir_stack = MenhirCell1_ligne (_menhir_stack, _menhir_s, _v) in
      match (_tok : MenhirBasics.token) with
      | NOMBRE _v_0 ->
          _menhir_run_01 _menhir_stack _menhir_lexbuf _menhir_lexer _v_0 MenhirState82
      | EOF ->
          let _v_1 = _menhir_action_23 () in
          _menhir_run_83 _menhir_stack _v_1
      | _ ->
          _eRR ()
  
  and _menhir_run_71 : type  ttv_stack. (((ttv_stack, _menhir_box_input) _menhir_cell1_SI, _menhir_box_input) _menhir_cell1_expression _menhir_cell0_relop, _menhir_box_input) _menhir_cell1_expression -> _ -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok ->
      let MenhirCell1_expression (_menhir_stack, _, e2) = _menhir_stack in
      let MenhirCell0_relop (_menhir_stack, r) = _menhir_stack in
      let MenhirCell1_expression (_menhir_stack, _, e1) = _menhir_stack in
      let MenhirCell1_SI (_menhir_stack, _menhir_s) = _menhir_stack in
      let i = _v in
      let _v = _menhir_action_14 e1 e2 i r in
      _menhir_goto_instr _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  and _menhir_run_53 : type  ttv_stack. (((ttv_stack, _menhir_box_input) _menhir_cell1_SI, _menhir_box_input) _menhir_cell1_expression _menhir_cell0_relop as 'stack) -> _ -> _ -> _ -> ('stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok ->
      let _menhir_stack = MenhirCell1_expression (_menhir_stack, _menhir_s, _v) in
      match (_tok : MenhirBasics.token) with
      | ALORS ->
          let _menhir_s = MenhirState54 in
          let _tok = _menhir_lexer _menhir_lexbuf in
          (match (_tok : MenhirBasics.token) with
          | VAVERS ->
              _menhir_run_02 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | VAR _v ->
              _menhir_run_31 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
          | SI ->
              _menhir_run_44 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | REM ->
              _menhir_run_55 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | NL ->
              _menhir_run_57 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | IMPRIME ->
              _menhir_run_58 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | FIN ->
              _menhir_run_66 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | ENTREE ->
              _menhir_run_67 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | _ ->
              _eRR ())
      | _ ->
          _eRR ()
  
  and _menhir_run_31 : type  ttv_stack. ttv_stack -> _ -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s ->
      let _menhir_stack = MenhirCell1_VAR (_menhir_stack, _menhir_s, _v) in
      let _tok = _menhir_lexer _menhir_lexbuf in
      match (_tok : MenhirBasics.token) with
      | EQUAL ->
          _menhir_run_32 _menhir_stack _menhir_lexbuf _menhir_lexer
      | COMMA ->
          let _menhir_s = MenhirState34 in
          let _tok = _menhir_lexer _menhir_lexbuf in
          (match (_tok : MenhirBasics.token) with
          | VAR _v ->
              _menhir_run_35 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
          | _ ->
              _eRR ())
      | _ ->
          _eRR ()
  
  and _menhir_run_32 : type  ttv_stack. (ttv_stack, _menhir_box_input) _menhir_cell1_VAR -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer ->
      let _menhir_s = MenhirState32 in
      let _tok = _menhir_lexer _menhir_lexbuf in
      match (_tok : MenhirBasics.token) with
      | VAR _v ->
          _menhir_run_03 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
      | PLUS ->
          _menhir_run_04 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | NOMBRE _v ->
          _menhir_run_05 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
      | MINUS ->
          _menhir_run_07 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | LPAREN ->
          _menhir_run_06 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | _ ->
          _eRR ()
  
  and _menhir_run_35 : type  ttv_stack. ttv_stack -> _ -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s ->
      let _tok = _menhir_lexer _menhir_lexbuf in
      match (_tok : MenhirBasics.token) with
      | COMMA ->
          let _menhir_stack = MenhirCell1_VAR (_menhir_stack, _menhir_s, _v) in
          let _menhir_s = MenhirState36 in
          let _tok = _menhir_lexer _menhir_lexbuf in
          (match (_tok : MenhirBasics.token) with
          | VAR _v ->
              _menhir_run_35 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
          | _ ->
              _eRR ())
      | CR | EOF | EQUAL | NOMBRE _ ->
          let x = _v in
          let _v = _menhir_action_40 x in
          _menhir_goto_separated_nonempty_list_COMMA_VAR_ _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | _ ->
          _eRR ()
  
  and _menhir_goto_separated_nonempty_list_COMMA_VAR_ : type  ttv_stack. ttv_stack -> _ -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok ->
      match _menhir_s with
      | MenhirState67 ->
          _menhir_run_68 _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | MenhirState34 ->
          _menhir_run_38 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | MenhirState36 ->
          _menhir_run_37 _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | _ ->
          _menhir_fail ()
  
  and _menhir_run_68 : type  ttv_stack. (ttv_stack, _menhir_box_input) _menhir_cell1_ENTREE -> _ -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok ->
      let MenhirCell1_ENTREE (_menhir_stack, _menhir_s) = _menhir_stack in
      let l = _v in
      let _v = _menhir_action_16 l in
      _menhir_goto_instr _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  and _menhir_run_38 : type  ttv_stack. ((ttv_stack, _menhir_box_input) _menhir_cell1_VAR as 'stack) -> _ -> _ -> _ -> ('stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok ->
      let _menhir_stack = MenhirCell1_separated_nonempty_list_COMMA_VAR_ (_menhir_stack, _menhir_s, _v) in
      match (_tok : MenhirBasics.token) with
      | EQUAL ->
          let _menhir_s = MenhirState39 in
          let _tok = _menhir_lexer _menhir_lexbuf in
          (match (_tok : MenhirBasics.token) with
          | VAR _v ->
              _menhir_run_03 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
          | PLUS ->
              _menhir_run_04 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | NOMBRE _v ->
              _menhir_run_05 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
          | MINUS ->
              _menhir_run_07 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | LPAREN ->
              _menhir_run_06 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | _ ->
              _eRR ())
      | _ ->
          _eRR ()
  
  and _menhir_run_37 : type  ttv_stack. (ttv_stack, _menhir_box_input) _menhir_cell1_VAR -> _ -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok ->
      let MenhirCell1_VAR (_menhir_stack, _menhir_s, x) = _menhir_stack in
      let xs = _v in
      let _v = _menhir_action_41 x xs in
      _menhir_goto_separated_nonempty_list_COMMA_VAR_ _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  and _menhir_run_44 : type  ttv_stack. ttv_stack -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s ->
      let _menhir_stack = MenhirCell1_SI (_menhir_stack, _menhir_s) in
      let _menhir_s = MenhirState44 in
      let _tok = _menhir_lexer _menhir_lexbuf in
      match (_tok : MenhirBasics.token) with
      | VAR _v ->
          _menhir_run_03 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
      | PLUS ->
          _menhir_run_04 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | NOMBRE _v ->
          _menhir_run_05 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
      | MINUS ->
          _menhir_run_07 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | LPAREN ->
          _menhir_run_06 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | _ ->
          _eRR ()
  
  and _menhir_run_55 : type  ttv_stack. ttv_stack -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s ->
      let _tok = _menhir_lexer _menhir_lexbuf in
      match (_tok : MenhirBasics.token) with
      | STRING _v ->
          let _tok = _menhir_lexer _menhir_lexbuf in
          let s = _v in
          let _v = _menhir_action_20 s in
          _menhir_goto_instr _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | _ ->
          _eRR ()
  
  and _menhir_run_57 : type  ttv_stack. ttv_stack -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s ->
      let _tok = _menhir_lexer _menhir_lexbuf in
      let _v = _menhir_action_21 () in
      _menhir_goto_instr _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  and _menhir_run_58 : type  ttv_stack. ttv_stack -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s ->
      let _menhir_stack = MenhirCell1_IMPRIME (_menhir_stack, _menhir_s) in
      let _menhir_s = MenhirState58 in
      let _tok = _menhir_lexer _menhir_lexbuf in
      match (_tok : MenhirBasics.token) with
      | VAR _v ->
          _menhir_run_03 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
      | STRING _v ->
          _menhir_run_59 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
      | PLUS ->
          _menhir_run_04 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | NOMBRE _v ->
          _menhir_run_05 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
      | MINUS ->
          _menhir_run_07 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | LPAREN ->
          _menhir_run_06 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | _ ->
          _eRR ()
  
  and _menhir_run_66 : type  ttv_stack. ttv_stack -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s ->
      let _tok = _menhir_lexer _menhir_lexbuf in
      let _v = _menhir_action_19 () in
      _menhir_goto_instr _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  and _menhir_run_67 : type  ttv_stack. ttv_stack -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s ->
      let _menhir_stack = MenhirCell1_ENTREE (_menhir_stack, _menhir_s) in
      let _menhir_s = MenhirState67 in
      let _tok = _menhir_lexer _menhir_lexbuf in
      match (_tok : MenhirBasics.token) with
      | VAR _v ->
          _menhir_run_35 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
      | _ ->
          _eRR ()
  
  and _menhir_run_45 : type  ttv_stack. ((ttv_stack, _menhir_box_input) _menhir_cell1_SI as 'stack) -> _ -> _ -> _ -> ('stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok ->
      let _menhir_stack = MenhirCell1_expression (_menhir_stack, _menhir_s, _v) in
      match (_tok : MenhirBasics.token) with
      | NOT ->
          let _tok = _menhir_lexer _menhir_lexbuf in
          let _v = _menhir_action_37 () in
          _menhir_goto_relop _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | LTEQUAL ->
          let _tok = _menhir_lexer _menhir_lexbuf in
          let _v = _menhir_action_36 () in
          _menhir_goto_relop _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | LT ->
          let _tok = _menhir_lexer _menhir_lexbuf in
          let _v = _menhir_action_33 () in
          _menhir_goto_relop _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | GTEQUAL ->
          let _tok = _menhir_lexer _menhir_lexbuf in
          let _v = _menhir_action_35 () in
          _menhir_goto_relop _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | GT ->
          let _tok = _menhir_lexer _menhir_lexbuf in
          let _v = _menhir_action_32 () in
          _menhir_goto_relop _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | EQUAL ->
          let _tok = _menhir_lexer _menhir_lexbuf in
          let _v = _menhir_action_34 () in
          _menhir_goto_relop _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | _ ->
          _eRR ()
  
  and _menhir_goto_relop : type  ttv_stack. ((ttv_stack, _menhir_box_input) _menhir_cell1_SI, _menhir_box_input) _menhir_cell1_expression -> _ -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok ->
      let _menhir_stack = MenhirCell0_relop (_menhir_stack, _v) in
      match (_tok : MenhirBasics.token) with
      | VAR _v_0 ->
          _menhir_run_03 _menhir_stack _menhir_lexbuf _menhir_lexer _v_0 MenhirState52
      | PLUS ->
          _menhir_run_04 _menhir_stack _menhir_lexbuf _menhir_lexer MenhirState52
      | NOMBRE _v_1 ->
          _menhir_run_05 _menhir_stack _menhir_lexbuf _menhir_lexer _v_1 MenhirState52
      | MINUS ->
          _menhir_run_07 _menhir_stack _menhir_lexbuf _menhir_lexer MenhirState52
      | LPAREN ->
          _menhir_run_06 _menhir_stack _menhir_lexbuf _menhir_lexer MenhirState52
      | _ ->
          _eRR ()
  
  and _menhir_run_41 : type  ttv_stack. ttv_stack -> _ -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok ->
      match (_tok : MenhirBasics.token) with
      | COMMA ->
          let _menhir_stack = MenhirCell1_expression (_menhir_stack, _menhir_s, _v) in
          let _menhir_s = MenhirState42 in
          let _tok = _menhir_lexer _menhir_lexbuf in
          (match (_tok : MenhirBasics.token) with
          | VAR _v ->
              _menhir_run_03 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
          | PLUS ->
              _menhir_run_04 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | NOMBRE _v ->
              _menhir_run_05 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
          | MINUS ->
              _menhir_run_07 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | LPAREN ->
              _menhir_run_06 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | _ ->
              _eRR ())
      | CR | EOF | NOMBRE _ ->
          let x = _v in
          let _v = _menhir_action_46 x in
          _menhir_goto_separated_nonempty_list_COMMA_expression_ _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | _ ->
          _eRR ()
  
  and _menhir_goto_separated_nonempty_list_COMMA_expression_ : type  ttv_stack. ttv_stack -> _ -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok ->
      match _menhir_s with
      | MenhirState42 ->
          _menhir_run_43 _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | MenhirState39 ->
          _menhir_run_40 _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | _ ->
          _menhir_fail ()
  
  and _menhir_run_43 : type  ttv_stack. (ttv_stack, _menhir_box_input) _menhir_cell1_expression -> _ -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok ->
      let MenhirCell1_expression (_menhir_stack, _menhir_s, x) = _menhir_stack in
      let xs = _v in
      let _v = _menhir_action_47 x xs in
      _menhir_goto_separated_nonempty_list_COMMA_expression_ _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  and _menhir_run_40 : type  ttv_stack. ((ttv_stack, _menhir_box_input) _menhir_cell1_VAR, _menhir_box_input) _menhir_cell1_separated_nonempty_list_COMMA_VAR_ -> _ -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok ->
      let MenhirCell1_separated_nonempty_list_COMMA_VAR_ (_menhir_stack, _, vars) = _menhir_stack in
      let MenhirCell1_VAR (_menhir_stack, _menhir_s, c) = _menhir_stack in
      let exprs = _v in
      let _v = _menhir_action_29 c exprs vars in
      let ass = _v in
      let _v = _menhir_action_17 ass in
      _menhir_goto_instr _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  and _menhir_run_33 : type  ttv_stack. (ttv_stack, _menhir_box_input) _menhir_cell1_VAR -> _ -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok ->
      let MenhirCell1_VAR (_menhir_stack, _menhir_s, v) = _menhir_stack in
      let e = _v in
      let _v = _menhir_action_01 e v in
      match (_tok : MenhirBasics.token) with
      | COMMA ->
          let _menhir_stack = MenhirCell1_assignment (_menhir_stack, _menhir_s, _v) in
          let _menhir_s = MenhirState74 in
          let _tok = _menhir_lexer _menhir_lexbuf in
          (match (_tok : MenhirBasics.token) with
          | VAR _v ->
              let _menhir_stack = MenhirCell1_VAR (_menhir_stack, _menhir_s, _v) in
              let _tok = _menhir_lexer _menhir_lexbuf in
              (match (_tok : MenhirBasics.token) with
              | EQUAL ->
                  _menhir_run_32 _menhir_stack _menhir_lexbuf _menhir_lexer
              | _ ->
                  _eRR ())
          | _ ->
              _eRR ())
      | CR | EOF | NOMBRE _ ->
          let x = _v in
          let _v = _menhir_action_42 x in
          _menhir_goto_separated_nonempty_list_COMMA_assignment_ _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | _ ->
          _eRR ()
  
  and _menhir_goto_separated_nonempty_list_COMMA_assignment_ : type  ttv_stack. ttv_stack -> _ -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok ->
      match _menhir_s with
      | MenhirState74 ->
          _menhir_run_76 _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | MenhirState01 ->
          _menhir_run_69 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | MenhirState54 ->
          _menhir_run_69 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | _ ->
          _menhir_fail ()
  
  and _menhir_run_76 : type  ttv_stack. (ttv_stack, _menhir_box_input) _menhir_cell1_assignment -> _ -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok ->
      let MenhirCell1_assignment (_menhir_stack, _menhir_s, x) = _menhir_stack in
      let xs = _v in
      let _v = _menhir_action_43 x xs in
      _menhir_goto_separated_nonempty_list_COMMA_assignment_ _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  and _menhir_run_69 : type  ttv_stack. ttv_stack -> _ -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok ->
      let l = _v in
      let _v = _menhir_action_02 l in
      let ass = _v in
      let _v = _menhir_action_18 ass in
      _menhir_goto_instr _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  and _menhir_run_30 : type  ttv_stack. (ttv_stack, _menhir_box_input) _menhir_cell1_VAVERS -> _ -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok ->
      let MenhirCell1_VAVERS (_menhir_stack, _menhir_s) = _menhir_stack in
      let e = _v in
      let _v = _menhir_action_15 e in
      _menhir_goto_instr _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  and _menhir_run_26 : type  ttv_stack. (ttv_stack, _menhir_box_input) _menhir_cell1_LPAREN -> _ -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok ->
      match (_tok : MenhirBasics.token) with
      | RPAREN ->
          let _tok = _menhir_lexer _menhir_lexbuf in
          let MenhirCell1_LPAREN (_menhir_stack, _menhir_s) = _menhir_stack in
          let e = _v in
          let _v = _menhir_action_11 e in
          _menhir_goto_facteur _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | _ ->
          _eRR ()
  
  and _menhir_run_24 : type  ttv_stack. ttv_stack -> _ -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok ->
      let _menhir_stack = MenhirCell1_term (_menhir_stack, _menhir_s, _v) in
      match (_tok : MenhirBasics.token) with
      | PLUS ->
          _menhir_run_09 _menhir_stack _menhir_lexbuf _menhir_lexer MenhirState24
      | MINUS ->
          _menhir_run_19 _menhir_stack _menhir_lexbuf _menhir_lexer MenhirState24
      | ALORS | COMMA | CR | EOF | EQUAL | GT | GTEQUAL | LT | LTEQUAL | NOMBRE _ | NOT | RPAREN ->
          let _v_0 = _menhir_action_27 () in
          _menhir_run_25 _menhir_stack _menhir_lexbuf _menhir_lexer _v_0 _tok
      | _ ->
          _menhir_fail ()
  
  and _menhir_run_25 : type  ttv_stack. (ttv_stack, _menhir_box_input) _menhir_cell1_term -> _ -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok ->
      let MenhirCell1_term (_menhir_stack, _menhir_s, t) = _menhir_stack in
      let l = _v in
      let _v = _menhir_action_08 l t in
      _menhir_goto_expression _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  and _menhir_run_20 : type  ttv_stack. (ttv_stack, _menhir_box_input) _menhir_cell1_MINUS -> _ -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok ->
      let MenhirCell1_MINUS (_menhir_stack, _menhir_s) = _menhir_stack in
      let t = _v in
      let _v = _menhir_action_50 t in
      _menhir_goto_term_i _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  and _menhir_goto_term_i : type  ttv_stack. ttv_stack -> _ -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok ->
      let _menhir_stack = MenhirCell1_term_i (_menhir_stack, _menhir_s, _v) in
      match (_tok : MenhirBasics.token) with
      | PLUS ->
          _menhir_run_09 _menhir_stack _menhir_lexbuf _menhir_lexer MenhirState21
      | MINUS ->
          _menhir_run_19 _menhir_stack _menhir_lexbuf _menhir_lexer MenhirState21
      | ALORS | COMMA | CR | EOF | EQUAL | GT | GTEQUAL | LT | LTEQUAL | NOMBRE _ | NOT | RPAREN ->
          let _v_0 = _menhir_action_27 () in
          _menhir_run_22 _menhir_stack _menhir_lexbuf _menhir_lexer _v_0 _tok
      | _ ->
          _menhir_fail ()
  
  and _menhir_run_22 : type  ttv_stack. (ttv_stack, _menhir_box_input) _menhir_cell1_term_i -> _ -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok ->
      let MenhirCell1_term_i (_menhir_stack, _menhir_s, x) = _menhir_stack in
      let xs = _v in
      let _v = _menhir_action_28 x xs in
      _menhir_goto_list_term_i_ _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  and _menhir_goto_list_term_i_ : type  ttv_stack. ttv_stack -> _ -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok ->
      match _menhir_s with
      | MenhirState28 ->
          _menhir_run_29 _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | MenhirState24 ->
          _menhir_run_25 _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | MenhirState08 ->
          _menhir_run_23 _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | MenhirState21 ->
          _menhir_run_22 _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | _ ->
          _menhir_fail ()
  
  and _menhir_run_23 : type  ttv_stack. ((ttv_stack, _menhir_box_input) _menhir_cell1_MINUS, _menhir_box_input) _menhir_cell1_term -> _ -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok ->
      let MenhirCell1_term (_menhir_stack, _, t) = _menhir_stack in
      let MenhirCell1_MINUS (_menhir_stack, _menhir_s) = _menhir_stack in
      let l = _v in
      let _v = _menhir_action_06 l t in
      _menhir_goto_expression _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  and _menhir_run_10 : type  ttv_stack. (ttv_stack, _menhir_box_input) _menhir_cell1_PLUS -> _ -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok ->
      let MenhirCell1_PLUS (_menhir_stack, _menhir_s) = _menhir_stack in
      let t = _v in
      let _v = _menhir_action_49 t in
      _menhir_goto_term_i _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  and _menhir_run_08 : type  ttv_stack. ((ttv_stack, _menhir_box_input) _menhir_cell1_MINUS as 'stack) -> _ -> _ -> _ -> ('stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok ->
      let _menhir_stack = MenhirCell1_term (_menhir_stack, _menhir_s, _v) in
      match (_tok : MenhirBasics.token) with
      | PLUS ->
          _menhir_run_09 _menhir_stack _menhir_lexbuf _menhir_lexer MenhirState08
      | MINUS ->
          _menhir_run_19 _menhir_stack _menhir_lexbuf _menhir_lexer MenhirState08
      | ALORS | COMMA | CR | EOF | EQUAL | GT | GTEQUAL | LT | LTEQUAL | NOMBRE _ | NOT | RPAREN ->
          let _v_0 = _menhir_action_27 () in
          _menhir_run_23 _menhir_stack _menhir_lexbuf _menhir_lexer _v_0 _tok
      | _ ->
          _menhir_fail ()
  
  and _menhir_run_13 : type  ttv_stack. (ttv_stack, _menhir_box_input) _menhir_cell1_TIME -> _ -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok ->
      let MenhirCell1_TIME (_menhir_stack, _menhir_s) = _menhir_stack in
      let x = _v in
      let _v = _menhir_action_38 x in
      _menhir_goto_sep_term _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  and _menhir_run_11 : type  ttv_stack. ttv_stack -> _ -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok ->
      let _menhir_stack = MenhirCell1_facteur (_menhir_stack, _menhir_s, _v) in
      match (_tok : MenhirBasics.token) with
      | TIME ->
          _menhir_run_12 _menhir_stack _menhir_lexbuf _menhir_lexer MenhirState11
      | SLASH ->
          _menhir_run_14 _menhir_stack _menhir_lexbuf _menhir_lexer MenhirState11
      | ALORS | COMMA | CR | EOF | EQUAL | GT | GTEQUAL | LT | LTEQUAL | MINUS | NOMBRE _ | NOT | PLUS | RPAREN ->
          let _v_0 = _menhir_action_25 () in
          _menhir_run_18 _menhir_stack _menhir_lexbuf _menhir_lexer _v_0 _tok
      | _ ->
          _eRR ()
  
  let _menhir_run_00 : type  ttv_stack. ttv_stack -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer ->
      let _tok = _menhir_lexer _menhir_lexbuf in
      match (_tok : MenhirBasics.token) with
      | NOMBRE _v ->
          _menhir_run_01 _menhir_stack _menhir_lexbuf _menhir_lexer _v MenhirState00
      | EOF ->
          let _v = _menhir_action_23 () in
          _menhir_run_80 _menhir_stack _v
      | _ ->
          _eRR ()
  
end

let input =
  fun _menhir_lexer _menhir_lexbuf ->
    let _menhir_stack = () in
    let MenhirBox_input v = _menhir_run_00 _menhir_stack _menhir_lexbuf _menhir_lexer in
    v
