let () = 
  let ch = open_in (Sys.argv.(1)) in
  let lexbuf = Lexing.from_channel ch in
  try
    let ast = Parser.input Lexer.main lexbuf in
    Ast.execute_programme ast
  with _  ->  Stdlib.print_endline "Erreur de syntaxe" 
  



