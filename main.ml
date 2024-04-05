(*A partir du terminal*)

let f = 
  let lexbuf = Lexing.from_channel stdin in
  let ast = Parser.input Lexer.main lexbuf in
  Printf.printf "Parse:\n%s\n" (Ast.programme_to_string ast)
in
  f

(*A partir d'un fichier *)
(*
let g = 
  let ch = open_in (Sys.argv.(1)) in
  let lexbuf = Lexing.from_channel ch in
  let ast = Parser.input Lexer.main lexbuf in
  Printf.printf "Parse:\n%s\n" (Ast.programme_to_string ast)
in
  g
*)