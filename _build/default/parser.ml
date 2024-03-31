
module MenhirBasics = struct
  
  exception Error
  
  let _eRR =
    fun _s ->
      raise Error
  
  type token = 
    | VAVERS
    | VAR of (
# 8 "parser.mly"
       (char)
# 16 "parser.ml"
  )
    | TIME
    | STRING of (
# 9 "parser.mly"
       (string)
# 22 "parser.ml"
  )
    | SLASH
    | SI
    | RPAREN
    | REM
    | PLUS
    | NOMBRE of (
# 10 "parser.mly"
       (int)
# 32 "parser.ml"
  )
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
  

# 56 "parser.ml"

type ('s, 'r) _menhir_state = 
  | MenhirState01 : ('s _menhir_cell0_NOMBRE, _menhir_box_input) _menhir_state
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

  | MenhirState13 : (('s, _menhir_box_input) _menhir_cell1_facteur _menhir_cell0_sep_term, _menhir_box_input) _menhir_state
    (** State 13.
        Stack shape : facteur sep_term.
        Start symbol: input. *)

  | MenhirState20 : (('s, _menhir_box_input) _menhir_cell1_expr, _menhir_box_input) _menhir_state
    (** State 20.
        Stack shape : expr.
        Start symbol: input. *)

  | MenhirState25 : (('s, _menhir_box_input) _menhir_cell1_VAR, _menhir_box_input) _menhir_state
    (** State 25.
        Stack shape : VAR.
        Start symbol: input. *)

  | MenhirState27 : (('s, _menhir_box_input) _menhir_cell1_SI, _menhir_box_input) _menhir_state
    (** State 27.
        Stack shape : SI.
        Start symbol: input. *)

  | MenhirState34 : ((('s, _menhir_box_input) _menhir_cell1_SI, _menhir_box_input) _menhir_cell1_expression _menhir_cell0_relop, _menhir_box_input) _menhir_state
    (** State 34.
        Stack shape : SI expression relop.
        Start symbol: input. *)

  | MenhirState36 : (((('s, _menhir_box_input) _menhir_cell1_SI, _menhir_box_input) _menhir_cell1_expression _menhir_cell0_relop, _menhir_box_input) _menhir_cell1_expression, _menhir_box_input) _menhir_state
    (** State 36.
        Stack shape : SI expression relop expression.
        Start symbol: input. *)

  | MenhirState39 : (('s, _menhir_box_input) _menhir_cell1_IMPRIME, _menhir_box_input) _menhir_state
    (** State 39.
        Stack shape : IMPRIME.
        Start symbol: input. *)

  | MenhirState43 : (('s, _menhir_box_input) _menhir_cell1_expr_list, _menhir_box_input) _menhir_state
    (** State 43.
        Stack shape : expr_list.
        Start symbol: input. *)

  | MenhirState46 : (('s, _menhir_box_input) _menhir_cell1_ENTREE, _menhir_box_input) _menhir_state
    (** State 46.
        Stack shape : ENTREE.
        Start symbol: input. *)

  | MenhirState48 : (('s, _menhir_box_input) _menhir_cell1_VAR, _menhir_box_input) _menhir_state
    (** State 48.
        Stack shape : VAR.
        Start symbol: input. *)


and ('s, 'r) _menhir_cell1_expr = 
  | MenhirCell1_expr of 's * ('s, 'r) _menhir_state * (unit)

and ('s, 'r) _menhir_cell1_expr_list = 
  | MenhirCell1_expr_list of 's * ('s, 'r) _menhir_state * (unit)

and ('s, 'r) _menhir_cell1_expression = 
  | MenhirCell1_expression of 's * ('s, 'r) _menhir_state * (unit)

and ('s, 'r) _menhir_cell1_facteur = 
  | MenhirCell1_facteur of 's * ('s, 'r) _menhir_state * (unit)

and 's _menhir_cell0_relop = 
  | MenhirCell0_relop of 's * (unit)

and 's _menhir_cell0_sep_term = 
  | MenhirCell0_sep_term of 's * (unit)

and ('s, 'r) _menhir_cell1_ENTREE = 
  | MenhirCell1_ENTREE of 's * ('s, 'r) _menhir_state

and ('s, 'r) _menhir_cell1_IMPRIME = 
  | MenhirCell1_IMPRIME of 's * ('s, 'r) _menhir_state

and ('s, 'r) _menhir_cell1_LPAREN = 
  | MenhirCell1_LPAREN of 's * ('s, 'r) _menhir_state

and ('s, 'r) _menhir_cell1_MINUS = 
  | MenhirCell1_MINUS of 's * ('s, 'r) _menhir_state

and 's _menhir_cell0_NOMBRE = 
  | MenhirCell0_NOMBRE of 's * (
# 10 "parser.mly"
       (int)
# 169 "parser.ml"
)

and ('s, 'r) _menhir_cell1_PLUS = 
  | MenhirCell1_PLUS of 's * ('s, 'r) _menhir_state

and ('s, 'r) _menhir_cell1_SI = 
  | MenhirCell1_SI of 's * ('s, 'r) _menhir_state

and ('s, 'r) _menhir_cell1_VAR = 
  | MenhirCell1_VAR of 's * ('s, 'r) _menhir_state * (
# 8 "parser.mly"
       (char)
# 182 "parser.ml"
)

and ('s, 'r) _menhir_cell1_VAVERS = 
  | MenhirCell1_VAVERS of 's * ('s, 'r) _menhir_state

and _menhir_box_input = 
  | MenhirBox_input of (unit) [@@unboxed]

let _menhir_action_01 =
  fun () ->
    (
# 34 "parser.mly"
          ()
# 196 "parser.ml"
     : (unit))

let _menhir_action_02 =
  fun () ->
    (
# 35 "parser.mly"
             ()
# 204 "parser.ml"
     : (unit))

let _menhir_action_03 =
  fun () ->
    (
# 36 "parser.mly"
       ()
# 212 "parser.ml"
     : (unit))

let _menhir_action_04 =
  fun () ->
    (
# 30 "parser.mly"
       ()
# 220 "parser.ml"
     : (unit))

let _menhir_action_05 =
  fun () ->
    (
# 31 "parser.mly"
             ()
# 228 "parser.ml"
     : (unit))

let _menhir_action_06 =
  fun () ->
    (
# 38 "parser.mly"
                                                 ()
# 236 "parser.ml"
     : (unit))

let _menhir_action_07 =
  fun () ->
    (
# 48 "parser.mly"
    ()
# 244 "parser.ml"
     : (unit))

let _menhir_action_08 =
  fun () ->
    (
# 49 "parser.mly"
         ()
# 252 "parser.ml"
     : (unit))

let _menhir_action_09 =
  fun () ->
    (
# 50 "parser.mly"
                           ()
# 260 "parser.ml"
     : (unit))

let _menhir_action_10 =
  fun () ->
    (
# 16 "parser.mly"
                  ()
# 268 "parser.ml"
     : (unit))

let _menhir_action_11 =
  fun () ->
    (
# 20 "parser.mly"
                                         ()
# 276 "parser.ml"
     : (unit))

let _menhir_action_12 =
  fun () ->
    (
# 21 "parser.mly"
                                            ()
# 284 "parser.ml"
     : (unit))

let _menhir_action_13 =
  fun () ->
    (
# 22 "parser.mly"
                   ()
# 292 "parser.ml"
     : (unit))

let _menhir_action_14 =
  fun () ->
    (
# 23 "parser.mly"
                                           ()
# 300 "parser.ml"
     : (unit))

let _menhir_action_15 =
  fun () ->
    (
# 24 "parser.mly"
                      ()
# 308 "parser.ml"
     : (unit))

let _menhir_action_16 =
  fun () ->
    (
# 25 "parser.mly"
     ()
# 316 "parser.ml"
     : (unit))

let _menhir_action_17 =
  fun () ->
    (
# 26 "parser.mly"
            ()
# 324 "parser.ml"
     : (unit))

let _menhir_action_18 =
  fun () ->
    (
# 18 "parser.mly"
                        ()
# 332 "parser.ml"
     : (unit))

let _menhir_action_19 =
  fun x ->
    (
# 228 "<standard.mly>"
    ( [ x ] )
# 340 "parser.ml"
     : (unit list))

let _menhir_action_20 =
  fun x xs ->
    (
# 231 "<standard.mly>"
    ( x :: xs )
# 348 "parser.ml"
     : (unit list))

let _menhir_action_21 =
  fun () ->
    (
# 53 "parser.mly"
          ()
# 356 "parser.ml"
     : (unit))

let _menhir_action_22 =
  fun () ->
    (
# 54 "parser.mly"
          ()
# 364 "parser.ml"
     : (unit))

let _menhir_action_23 =
  fun () ->
    (
# 55 "parser.mly"
          ()
# 372 "parser.ml"
     : (unit))

let _menhir_action_24 =
  fun () ->
    (
# 56 "parser.mly"
          ()
# 380 "parser.ml"
     : (unit))

let _menhir_action_25 =
  fun () ->
    (
# 57 "parser.mly"
          ()
# 388 "parser.ml"
     : (unit))

let _menhir_action_26 =
  fun () ->
    (
# 44 "parser.mly"
     ()
# 396 "parser.ml"
     : (unit))

let _menhir_action_27 =
  fun () ->
    (
# 45 "parser.mly"
        ()
# 404 "parser.ml"
     : (unit))

let _menhir_action_28 =
  fun x ->
    (
# 250 "<standard.mly>"
    ( [ x ] )
# 412 "parser.ml"
     : (char list))

let _menhir_action_29 =
  fun x xs ->
    (
# 253 "<standard.mly>"
    ( x :: xs )
# 420 "parser.ml"
     : (char list))

let _menhir_action_30 =
  fun x ->
    (
# 250 "<standard.mly>"
    ( [ x ] )
# 428 "parser.ml"
     : (unit list))

let _menhir_action_31 =
  fun x xs ->
    (
# 253 "<standard.mly>"
    ( x :: xs )
# 436 "parser.ml"
     : (unit list))

let _menhir_action_32 =
  fun x ->
    (
# 250 "<standard.mly>"
    ( [ x ] )
# 444 "parser.ml"
     : (unit list))

let _menhir_action_33 =
  fun x xs ->
    (
# 253 "<standard.mly>"
    ( x :: xs )
# 452 "parser.ml"
     : (unit list))

let _menhir_action_34 =
  fun () ->
    (
# 41 "parser.mly"
                                           ()
# 460 "parser.ml"
     : (unit))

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
    | NOMBRE _ ->
        "NOMBRE"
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
  
  let _menhir_run_52 : type  ttv_stack. ttv_stack _menhir_cell0_NOMBRE -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _tok ->
      match (_tok : MenhirBasics.token) with
      | CR ->
          let _tok = _menhir_lexer _menhir_lexbuf in
          let MenhirCell0_NOMBRE (_menhir_stack, _) = _menhir_stack in
          let _ = _menhir_action_18 () in
          (match (_tok : MenhirBasics.token) with
          | EOF ->
              let _v = _menhir_action_10 () in
              MenhirBox_input _v
          | _ ->
              _eRR ())
      | _ ->
          _eRR ()
  
  let rec _menhir_goto_instr : type  ttv_stack. ttv_stack -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok ->
      match _menhir_s with
      | MenhirState01 ->
          _menhir_run_52 _menhir_stack _menhir_lexbuf _menhir_lexer _tok
      | MenhirState36 ->
          _menhir_run_51 _menhir_stack _menhir_lexbuf _menhir_lexer _tok
      | _ ->
          _menhir_fail ()
  
  and _menhir_run_51 : type  ttv_stack. (((ttv_stack, _menhir_box_input) _menhir_cell1_SI, _menhir_box_input) _menhir_cell1_expression _menhir_cell0_relop, _menhir_box_input) _menhir_cell1_expression -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _tok ->
      let MenhirCell1_expression (_menhir_stack, _, _) = _menhir_stack in
      let MenhirCell0_relop (_menhir_stack, _) = _menhir_stack in
      let MenhirCell1_expression (_menhir_stack, _, _) = _menhir_stack in
      let MenhirCell1_SI (_menhir_stack, _menhir_s) = _menhir_stack in
      let _ = _menhir_action_12 () in
      _menhir_goto_instr _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok
  
  let _menhir_run_41 : type  ttv_stack. (ttv_stack, _menhir_box_input) _menhir_cell1_IMPRIME -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _tok ->
      let MenhirCell1_IMPRIME (_menhir_stack, _menhir_s) = _menhir_stack in
      let _ = _menhir_action_11 () in
      _menhir_goto_instr _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok
  
  let rec _menhir_goto_nonempty_list_expr_list_ : type  ttv_stack. ttv_stack -> _ -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok ->
      match _menhir_s with
      | MenhirState43 ->
          _menhir_run_44 _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | MenhirState39 ->
          _menhir_run_41 _menhir_stack _menhir_lexbuf _menhir_lexer _tok
      | _ ->
          _menhir_fail ()
  
  and _menhir_run_44 : type  ttv_stack. (ttv_stack, _menhir_box_input) _menhir_cell1_expr_list -> _ -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok ->
      let MenhirCell1_expr_list (_menhir_stack, _menhir_s, x) = _menhir_stack in
      let xs = _v in
      let _v = _menhir_action_20 x xs in
      _menhir_goto_nonempty_list_expr_list_ _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  let _menhir_run_37 : type  ttv_stack. ttv_stack -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s ->
      let _tok = _menhir_lexer _menhir_lexbuf in
      match (_tok : MenhirBasics.token) with
      | STRING _ ->
          let _tok = _menhir_lexer _menhir_lexbuf in
          let _ = _menhir_action_17 () in
          _menhir_goto_instr _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok
      | _ ->
          _eRR ()
  
  let _menhir_run_45 : type  ttv_stack. ttv_stack -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s ->
      let _tok = _menhir_lexer _menhir_lexbuf in
      let _ = _menhir_action_16 () in
      _menhir_goto_instr _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok
  
  let _menhir_run_50 : type  ttv_stack. (ttv_stack, _menhir_box_input) _menhir_cell1_ENTREE -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _tok ->
      let MenhirCell1_ENTREE (_menhir_stack, _menhir_s) = _menhir_stack in
      let _ = _menhir_action_14 () in
      _menhir_goto_instr _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok
  
  let rec _menhir_goto_separated_nonempty_list_COMMA_VAR_ : type  ttv_stack. ttv_stack -> _ -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok ->
      match _menhir_s with
      | MenhirState46 ->
          _menhir_run_50 _menhir_stack _menhir_lexbuf _menhir_lexer _tok
      | MenhirState48 ->
          _menhir_run_49 _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | _ ->
          _menhir_fail ()
  
  and _menhir_run_49 : type  ttv_stack. (ttv_stack, _menhir_box_input) _menhir_cell1_VAR -> _ -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok ->
      let MenhirCell1_VAR (_menhir_stack, _menhir_s, x) = _menhir_stack in
      let xs = _v in
      let _v = _menhir_action_29 x xs in
      _menhir_goto_separated_nonempty_list_COMMA_VAR_ _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  let rec _menhir_run_47 : type  ttv_stack. ttv_stack -> _ -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s ->
      let _tok = _menhir_lexer _menhir_lexbuf in
      match (_tok : MenhirBasics.token) with
      | COMMA ->
          let _menhir_stack = MenhirCell1_VAR (_menhir_stack, _menhir_s, _v) in
          let _menhir_s = MenhirState48 in
          let _tok = _menhir_lexer _menhir_lexbuf in
          (match (_tok : MenhirBasics.token) with
          | VAR _v ->
              _menhir_run_47 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
          | _ ->
              _eRR ())
      | CR ->
          let x = _v in
          let _v = _menhir_action_28 x in
          _menhir_goto_separated_nonempty_list_COMMA_VAR_ _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | _ ->
          _eRR ()
  
  let _menhir_run_46 : type  ttv_stack. ttv_stack -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s ->
      let _menhir_stack = MenhirCell1_ENTREE (_menhir_stack, _menhir_s) in
      let _menhir_s = MenhirState46 in
      let _tok = _menhir_lexer _menhir_lexbuf in
      match (_tok : MenhirBasics.token) with
      | VAR _v ->
          _menhir_run_47 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
      | _ ->
          _eRR ()
  
  let _menhir_run_26 : type  ttv_stack. (ttv_stack, _menhir_box_input) _menhir_cell1_VAR -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _tok ->
      let MenhirCell1_VAR (_menhir_stack, _menhir_s, _) = _menhir_stack in
      let _ = _menhir_action_15 () in
      _menhir_goto_instr _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok
  
  let _menhir_run_23 : type  ttv_stack. (ttv_stack, _menhir_box_input) _menhir_cell1_VAVERS -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _tok ->
      let MenhirCell1_VAVERS (_menhir_stack, _menhir_s) = _menhir_stack in
      let _ = _menhir_action_13 () in
      _menhir_goto_instr _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok
  
  let rec _menhir_run_02 : type  ttv_stack. ttv_stack -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s ->
      let _menhir_stack = MenhirCell1_VAVERS (_menhir_stack, _menhir_s) in
      let _menhir_s = MenhirState02 in
      let _tok = _menhir_lexer _menhir_lexbuf in
      match (_tok : MenhirBasics.token) with
      | VAR _ ->
          _menhir_run_03 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | PLUS ->
          _menhir_run_04 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | NOMBRE _ ->
          _menhir_run_05 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | MINUS ->
          _menhir_run_07 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | LPAREN ->
          _menhir_run_06 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | _ ->
          _eRR ()
  
  and _menhir_run_03 : type  ttv_stack. ttv_stack -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s ->
      let _tok = _menhir_lexer _menhir_lexbuf in
      let _v = _menhir_action_07 () in
      _menhir_goto_facteur _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  and _menhir_goto_facteur : type  ttv_stack. ttv_stack -> _ -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok ->
      match (_tok : MenhirBasics.token) with
      | TIME ->
          let _menhir_stack = MenhirCell1_facteur (_menhir_stack, _menhir_s, _v) in
          let _tok = _menhir_lexer _menhir_lexbuf in
          let _v = _menhir_action_26 () in
          _menhir_goto_sep_term _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | SLASH ->
          let _menhir_stack = MenhirCell1_facteur (_menhir_stack, _menhir_s, _v) in
          let _tok = _menhir_lexer _menhir_lexbuf in
          let _v = _menhir_action_27 () in
          _menhir_goto_sep_term _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | ALORS | COMMA | CR | EQUAL | GT | GTEQUAL | LPAREN | LT | LTEQUAL | MINUS | NOMBRE _ | PLUS | RPAREN | STRING _ | VAR _ ->
          let x = _v in
          let _v = _menhir_action_32 x in
          _menhir_goto_separated_nonempty_list_sep_term_facteur_ _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | _ ->
          _eRR ()
  
  and _menhir_goto_sep_term : type  ttv_stack. (ttv_stack, _menhir_box_input) _menhir_cell1_facteur -> _ -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok ->
      let _menhir_stack = MenhirCell0_sep_term (_menhir_stack, _v) in
      match (_tok : MenhirBasics.token) with
      | VAR _ ->
          _menhir_run_03 _menhir_stack _menhir_lexbuf _menhir_lexer MenhirState13
      | NOMBRE _ ->
          _menhir_run_05 _menhir_stack _menhir_lexbuf _menhir_lexer MenhirState13
      | LPAREN ->
          _menhir_run_06 _menhir_stack _menhir_lexbuf _menhir_lexer MenhirState13
      | _ ->
          _eRR ()
  
  and _menhir_run_05 : type  ttv_stack. ttv_stack -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s ->
      let _tok = _menhir_lexer _menhir_lexbuf in
      let _v = _menhir_action_08 () in
      _menhir_goto_facteur _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  and _menhir_run_06 : type  ttv_stack. ttv_stack -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s ->
      let _menhir_stack = MenhirCell1_LPAREN (_menhir_stack, _menhir_s) in
      let _menhir_s = MenhirState06 in
      let _tok = _menhir_lexer _menhir_lexbuf in
      match (_tok : MenhirBasics.token) with
      | VAR _ ->
          _menhir_run_03 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | PLUS ->
          _menhir_run_04 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | NOMBRE _ ->
          _menhir_run_05 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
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
      | VAR _ ->
          _menhir_run_03 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | NOMBRE _ ->
          _menhir_run_05 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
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
      | VAR _ ->
          _menhir_run_03 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | NOMBRE _ ->
          _menhir_run_05 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | LPAREN ->
          _menhir_run_06 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | _ ->
          _eRR ()
  
  and _menhir_goto_separated_nonempty_list_sep_term_facteur_ : type  ttv_stack. ttv_stack -> _ -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok ->
      match _menhir_s with
      | MenhirState13 ->
          _menhir_run_14 _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | MenhirState43 ->
          _menhir_run_09 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok
      | MenhirState39 ->
          _menhir_run_09 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok
      | MenhirState34 ->
          _menhir_run_09 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok
      | MenhirState27 ->
          _menhir_run_09 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok
      | MenhirState25 ->
          _menhir_run_09 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok
      | MenhirState02 ->
          _menhir_run_09 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok
      | MenhirState04 ->
          _menhir_run_09 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok
      | MenhirState20 ->
          _menhir_run_09 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok
      | MenhirState06 ->
          _menhir_run_09 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok
      | MenhirState07 ->
          _menhir_run_09 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok
      | _ ->
          _menhir_fail ()
  
  and _menhir_run_14 : type  ttv_stack. (ttv_stack, _menhir_box_input) _menhir_cell1_facteur _menhir_cell0_sep_term -> _ -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok ->
      let MenhirCell0_sep_term (_menhir_stack, _) = _menhir_stack in
      let MenhirCell1_facteur (_menhir_stack, _menhir_s, x) = _menhir_stack in
      let xs = _v in
      let _v = _menhir_action_33 x xs in
      _menhir_goto_separated_nonempty_list_sep_term_facteur_ _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  and _menhir_run_09 : type  ttv_stack. ttv_stack -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok ->
      let _ = _menhir_action_34 () in
      _menhir_goto_term _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok
  
  and _menhir_goto_term : type  ttv_stack. ttv_stack -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok ->
      match _menhir_s with
      | MenhirState04 ->
          _menhir_run_22 _menhir_stack _menhir_lexbuf _menhir_lexer _tok
      | MenhirState43 ->
          _menhir_run_15 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok
      | MenhirState39 ->
          _menhir_run_15 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok
      | MenhirState34 ->
          _menhir_run_15 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok
      | MenhirState27 ->
          _menhir_run_15 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok
      | MenhirState25 ->
          _menhir_run_15 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok
      | MenhirState02 ->
          _menhir_run_15 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok
      | MenhirState20 ->
          _menhir_run_15 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok
      | MenhirState06 ->
          _menhir_run_15 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok
      | MenhirState07 ->
          _menhir_run_08 _menhir_stack _menhir_lexbuf _menhir_lexer _tok
      | _ ->
          _menhir_fail ()
  
  and _menhir_run_22 : type  ttv_stack. (ttv_stack, _menhir_box_input) _menhir_cell1_PLUS -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _tok ->
      let MenhirCell1_PLUS (_menhir_stack, _menhir_s) = _menhir_stack in
      let _v = _menhir_action_01 () in
      _menhir_goto_expr _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  and _menhir_goto_expr : type  ttv_stack. ttv_stack -> _ -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok ->
      match (_tok : MenhirBasics.token) with
      | COMMA ->
          let _menhir_stack = MenhirCell1_expr (_menhir_stack, _menhir_s, _v) in
          let _menhir_s = MenhirState20 in
          let _tok = _menhir_lexer _menhir_lexbuf in
          (match (_tok : MenhirBasics.token) with
          | VAR _ ->
              _menhir_run_03 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | PLUS ->
              _menhir_run_04 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | NOMBRE _ ->
              _menhir_run_05 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | MINUS ->
              _menhir_run_07 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | LPAREN ->
              _menhir_run_06 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | _ ->
              _eRR ())
      | ALORS | CR | EQUAL | GT | GTEQUAL | LPAREN | LT | LTEQUAL | MINUS | NOMBRE _ | PLUS | RPAREN | STRING _ | VAR _ ->
          let x = _v in
          let _v = _menhir_action_30 x in
          _menhir_goto_separated_nonempty_list_COMMA_expr_ _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | _ ->
          _menhir_fail ()
  
  and _menhir_goto_separated_nonempty_list_COMMA_expr_ : type  ttv_stack. ttv_stack -> _ -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok ->
      match _menhir_s with
      | MenhirState20 ->
          _menhir_run_21 _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | MenhirState43 ->
          _menhir_run_16 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok
      | MenhirState39 ->
          _menhir_run_16 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok
      | MenhirState34 ->
          _menhir_run_16 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok
      | MenhirState27 ->
          _menhir_run_16 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok
      | MenhirState25 ->
          _menhir_run_16 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok
      | MenhirState02 ->
          _menhir_run_16 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok
      | MenhirState06 ->
          _menhir_run_16 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok
      | _ ->
          _menhir_fail ()
  
  and _menhir_run_21 : type  ttv_stack. (ttv_stack, _menhir_box_input) _menhir_cell1_expr -> _ -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok ->
      let MenhirCell1_expr (_menhir_stack, _menhir_s, x) = _menhir_stack in
      let xs = _v in
      let _v = _menhir_action_31 x xs in
      _menhir_goto_separated_nonempty_list_COMMA_expr_ _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  and _menhir_run_16 : type  ttv_stack. ttv_stack -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok ->
      let _v = _menhir_action_06 () in
      _menhir_goto_expression _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  and _menhir_goto_expression : type  ttv_stack. ttv_stack -> _ -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok ->
      match _menhir_s with
      | MenhirState43 ->
          _menhir_run_42 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok
      | MenhirState39 ->
          _menhir_run_42 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok
      | MenhirState34 ->
          _menhir_run_35 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | MenhirState27 ->
          _menhir_run_28 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | MenhirState25 ->
          _menhir_run_26 _menhir_stack _menhir_lexbuf _menhir_lexer _tok
      | MenhirState02 ->
          _menhir_run_23 _menhir_stack _menhir_lexbuf _menhir_lexer _tok
      | MenhirState06 ->
          _menhir_run_17 _menhir_stack _menhir_lexbuf _menhir_lexer _tok
      | _ ->
          _menhir_fail ()
  
  and _menhir_run_42 : type  ttv_stack. ttv_stack -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok ->
      let _v = _menhir_action_05 () in
      _menhir_goto_expr_list _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  and _menhir_goto_expr_list : type  ttv_stack. ttv_stack -> _ -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok ->
      match (_tok : MenhirBasics.token) with
      | VAR _ ->
          let _menhir_stack = MenhirCell1_expr_list (_menhir_stack, _menhir_s, _v) in
          _menhir_run_03 _menhir_stack _menhir_lexbuf _menhir_lexer MenhirState43
      | STRING _ ->
          let _menhir_stack = MenhirCell1_expr_list (_menhir_stack, _menhir_s, _v) in
          _menhir_run_40 _menhir_stack _menhir_lexbuf _menhir_lexer MenhirState43
      | PLUS ->
          let _menhir_stack = MenhirCell1_expr_list (_menhir_stack, _menhir_s, _v) in
          _menhir_run_04 _menhir_stack _menhir_lexbuf _menhir_lexer MenhirState43
      | NOMBRE _ ->
          let _menhir_stack = MenhirCell1_expr_list (_menhir_stack, _menhir_s, _v) in
          _menhir_run_05 _menhir_stack _menhir_lexbuf _menhir_lexer MenhirState43
      | MINUS ->
          let _menhir_stack = MenhirCell1_expr_list (_menhir_stack, _menhir_s, _v) in
          _menhir_run_07 _menhir_stack _menhir_lexbuf _menhir_lexer MenhirState43
      | LPAREN ->
          let _menhir_stack = MenhirCell1_expr_list (_menhir_stack, _menhir_s, _v) in
          _menhir_run_06 _menhir_stack _menhir_lexbuf _menhir_lexer MenhirState43
      | CR ->
          let x = _v in
          let _v = _menhir_action_19 x in
          _menhir_goto_nonempty_list_expr_list_ _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | _ ->
          _eRR ()
  
  and _menhir_run_40 : type  ttv_stack. ttv_stack -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s ->
      let _tok = _menhir_lexer _menhir_lexbuf in
      let _v = _menhir_action_04 () in
      _menhir_goto_expr_list _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  and _menhir_run_35 : type  ttv_stack. (((ttv_stack, _menhir_box_input) _menhir_cell1_SI, _menhir_box_input) _menhir_cell1_expression _menhir_cell0_relop as 'stack) -> _ -> _ -> _ -> ('stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok ->
      let _menhir_stack = MenhirCell1_expression (_menhir_stack, _menhir_s, _v) in
      match (_tok : MenhirBasics.token) with
      | ALORS ->
          let _menhir_s = MenhirState36 in
          let _tok = _menhir_lexer _menhir_lexbuf in
          (match (_tok : MenhirBasics.token) with
          | VAVERS ->
              _menhir_run_02 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | VAR _v ->
              _menhir_run_24 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
          | SI ->
              _menhir_run_27 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | REM ->
              _menhir_run_37 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | IMPRIME ->
              _menhir_run_39 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | FIN ->
              _menhir_run_45 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | ENTREE ->
              _menhir_run_46 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | _ ->
              _eRR ())
      | _ ->
          _eRR ()
  
  and _menhir_run_24 : type  ttv_stack. ttv_stack -> _ -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s ->
      let _menhir_stack = MenhirCell1_VAR (_menhir_stack, _menhir_s, _v) in
      let _tok = _menhir_lexer _menhir_lexbuf in
      match (_tok : MenhirBasics.token) with
      | EQUAL ->
          let _menhir_s = MenhirState25 in
          let _tok = _menhir_lexer _menhir_lexbuf in
          (match (_tok : MenhirBasics.token) with
          | VAR _ ->
              _menhir_run_03 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | PLUS ->
              _menhir_run_04 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | NOMBRE _ ->
              _menhir_run_05 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | MINUS ->
              _menhir_run_07 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | LPAREN ->
              _menhir_run_06 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | _ ->
              _eRR ())
      | _ ->
          _eRR ()
  
  and _menhir_run_27 : type  ttv_stack. ttv_stack -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s ->
      let _menhir_stack = MenhirCell1_SI (_menhir_stack, _menhir_s) in
      let _menhir_s = MenhirState27 in
      let _tok = _menhir_lexer _menhir_lexbuf in
      match (_tok : MenhirBasics.token) with
      | VAR _ ->
          _menhir_run_03 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | PLUS ->
          _menhir_run_04 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | NOMBRE _ ->
          _menhir_run_05 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | MINUS ->
          _menhir_run_07 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | LPAREN ->
          _menhir_run_06 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | _ ->
          _eRR ()
  
  and _menhir_run_39 : type  ttv_stack. ttv_stack -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s ->
      let _menhir_stack = MenhirCell1_IMPRIME (_menhir_stack, _menhir_s) in
      let _menhir_s = MenhirState39 in
      let _tok = _menhir_lexer _menhir_lexbuf in
      match (_tok : MenhirBasics.token) with
      | VAR _ ->
          _menhir_run_03 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | STRING _ ->
          _menhir_run_40 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | PLUS ->
          _menhir_run_04 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | NOMBRE _ ->
          _menhir_run_05 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | MINUS ->
          _menhir_run_07 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | LPAREN ->
          _menhir_run_06 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
      | _ ->
          _eRR ()
  
  and _menhir_run_28 : type  ttv_stack. ((ttv_stack, _menhir_box_input) _menhir_cell1_SI as 'stack) -> _ -> _ -> _ -> ('stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok ->
      let _menhir_stack = MenhirCell1_expression (_menhir_stack, _menhir_s, _v) in
      match (_tok : MenhirBasics.token) with
      | LTEQUAL ->
          let _tok = _menhir_lexer _menhir_lexbuf in
          let _v = _menhir_action_25 () in
          _menhir_goto_relop _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | LT ->
          let _tok = _menhir_lexer _menhir_lexbuf in
          let _v = _menhir_action_22 () in
          _menhir_goto_relop _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | GTEQUAL ->
          let _tok = _menhir_lexer _menhir_lexbuf in
          let _v = _menhir_action_24 () in
          _menhir_goto_relop _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | GT ->
          let _tok = _menhir_lexer _menhir_lexbuf in
          let _v = _menhir_action_21 () in
          _menhir_goto_relop _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | EQUAL ->
          let _tok = _menhir_lexer _menhir_lexbuf in
          let _v = _menhir_action_23 () in
          _menhir_goto_relop _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok
      | _ ->
          _eRR ()
  
  and _menhir_goto_relop : type  ttv_stack. ((ttv_stack, _menhir_box_input) _menhir_cell1_SI, _menhir_box_input) _menhir_cell1_expression -> _ -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _v _tok ->
      let _menhir_stack = MenhirCell0_relop (_menhir_stack, _v) in
      match (_tok : MenhirBasics.token) with
      | VAR _ ->
          _menhir_run_03 _menhir_stack _menhir_lexbuf _menhir_lexer MenhirState34
      | PLUS ->
          _menhir_run_04 _menhir_stack _menhir_lexbuf _menhir_lexer MenhirState34
      | NOMBRE _ ->
          _menhir_run_05 _menhir_stack _menhir_lexbuf _menhir_lexer MenhirState34
      | MINUS ->
          _menhir_run_07 _menhir_stack _menhir_lexbuf _menhir_lexer MenhirState34
      | LPAREN ->
          _menhir_run_06 _menhir_stack _menhir_lexbuf _menhir_lexer MenhirState34
      | _ ->
          _eRR ()
  
  and _menhir_run_17 : type  ttv_stack. (ttv_stack, _menhir_box_input) _menhir_cell1_LPAREN -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _tok ->
      match (_tok : MenhirBasics.token) with
      | RPAREN ->
          let _tok = _menhir_lexer _menhir_lexbuf in
          let MenhirCell1_LPAREN (_menhir_stack, _menhir_s) = _menhir_stack in
          let _v = _menhir_action_09 () in
          _menhir_goto_facteur _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
      | _ ->
          _eRR ()
  
  and _menhir_run_15 : type  ttv_stack. ttv_stack -> _ -> _ -> (ttv_stack, _menhir_box_input) _menhir_state -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s _tok ->
      let _v = _menhir_action_03 () in
      _menhir_goto_expr _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  and _menhir_run_08 : type  ttv_stack. (ttv_stack, _menhir_box_input) _menhir_cell1_MINUS -> _ -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer _tok ->
      let MenhirCell1_MINUS (_menhir_stack, _menhir_s) = _menhir_stack in
      let _v = _menhir_action_02 () in
      _menhir_goto_expr _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s _tok
  
  let _menhir_run_00 : type  ttv_stack. ttv_stack -> _ -> _ -> _menhir_box_input =
    fun _menhir_stack _menhir_lexbuf _menhir_lexer ->
      let _tok = _menhir_lexer _menhir_lexbuf in
      match (_tok : MenhirBasics.token) with
      | NOMBRE _v ->
          let _menhir_stack = MenhirCell0_NOMBRE (_menhir_stack, _v) in
          let _menhir_s = MenhirState01 in
          let _tok = _menhir_lexer _menhir_lexbuf in
          (match (_tok : MenhirBasics.token) with
          | VAVERS ->
              _menhir_run_02 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | VAR _v ->
              _menhir_run_24 _menhir_stack _menhir_lexbuf _menhir_lexer _v _menhir_s
          | SI ->
              _menhir_run_27 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | REM ->
              _menhir_run_37 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | IMPRIME ->
              _menhir_run_39 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | FIN ->
              _menhir_run_45 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | ENTREE ->
              _menhir_run_46 _menhir_stack _menhir_lexbuf _menhir_lexer _menhir_s
          | _ ->
              _eRR ())
      | _ ->
          _eRR ()
  
end

let input =
  fun _menhir_lexer _menhir_lexbuf ->
    let _menhir_stack = () in
    let MenhirBox_input v = _menhir_run_00 _menhir_stack _menhir_lexbuf _menhir_lexer in
    v
