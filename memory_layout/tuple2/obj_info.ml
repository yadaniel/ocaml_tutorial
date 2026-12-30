open Printf

(* note: non-optional arg must follow optional arg *)
(* the presence of non-optional arg => application is complete ... default used *)
(* otherwise, providing of non-optional arg => partial application *)

(* warning 16: this optional argument cannot be erased *)
(* let f0 ?(x:int = 0) = 0 *)
(* let f1 ?(x:int option) = 0 *)
let f2 ?(x:int = 0) y = 0
let f3 ?(x:int option) y = 0
let f4 ?(x:int = 0) _ = 0
let f5 ?(x:int option) _ = 0
(* warning 16: this optional argument cannot be erased => because named arg may be appear first *)
(* let f4 ?(x:int = 0) ~y = 0 *)
(* let f5 ?(x:int option) ~y = 0 *)

(* let obj_info x ?(msg:string="") : unit = *)
let obj_info ?(msg:string="") x : unit =
    let x = (Obj.repr x) in
    match (Obj.is_block x) with
    | false -> (printf "%5s\tis_block: false, tag=%-4d\n"  (if msg <> "" then msg ^ " =>" else "") (Obj.tag x))
    | true ->  (printf "%5s\tis_block: true,  tag=%-4d, size=%d, words=%d\n" (if msg <> "" then msg ^ " =>" else "") (Obj.tag x) (Obj.size x) (Obj.reachable_words x))

