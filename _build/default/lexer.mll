{
open Parser
}

rule main = parse
|_  { failwith "unexpected character" }