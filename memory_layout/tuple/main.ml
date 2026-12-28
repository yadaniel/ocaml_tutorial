open Printf

(* 
   t1 points field0 inside block with the structure
   header ... [size:54bits, gc:2bits, tag:8bits]
   > field0
   field1*
   field2*

   fields with * are actually pointers to blocks
*)

(* let t1 = 1,1.0,"1" *)
(* let t1 = 1,1.0,"12345678123456781234567"    (* 3 *) *)
let t1 = 1,1.0,"123456781234567812345678"    (* 4 *)

let tuple_access_size x =
    let x = Obj.repr x in
    assert (Obj.is_block x);
    Obj.size x

let tuple_access_tag x =
    let x = Obj.repr x in
    assert (Obj.is_block x);
    Obj.tag x

let tuple_access_field w x n =
    let x = Obj.repr x in
    assert (Obj.is_block x);
    let y = Obj.repr (Obj.field x n) in
    assert (Obj.is_block y);
    match w with
    | `Tag -> Obj.tag y
    | `Size -> Obj.size y

let print_known_tags () =
    print_endline "";
    printf "tag of float = %d\n" (Obj.double_tag);      (* 253 *)
    printf "tag of string = %d\n" (Obj.string_tag);     (* 252 *)
    printf "tag of closure = %d\n" (Obj.closure_tag);   (* 247 *)
    printf "tag of infix = %d\n" (Obj.infix_tag);       (* 249 *)
    printf "tag of abstract = %d\n" (Obj.abstract_tag); (* 251 *)
    printf "tag of int = %d\n" (Obj.int_tag);           (* 1000 *)
    print_endline "";
    ()

let run_tests () =
    printf "t1.size = %d\n" (tuple_access_size t1);
    printf "t1.tag = %d\n" (tuple_access_tag t1);
    (* printf "t1.field 0 = %d\n" (tuple_access_field t1 0); *)
    printf "t1.field 1 tag = %d\n" (tuple_access_field `Tag t1 1);   (* 253 *)
    printf "t1.field 2 tag = %d\n" (tuple_access_field `Tag t1 2);   (* 252 *)
    printf "t1.field 1 size = %d\n" (tuple_access_field `Size t1 1);   (* 1 *)
    printf "t1.field 2 size = %d\n" (tuple_access_field `Size t1 2);   (* 1 *)
    ()

let main () =
    printf "in main\n";
    print_known_tags ();
    run_tests ();
    ()

let () = main ()

