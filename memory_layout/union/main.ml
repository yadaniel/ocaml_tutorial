open Printf

(* memory layout of union object *)
(* unlike tuple, which is always block with fields *)
(* the constructor of union object sets the layout *)
(* A, C are immediate, they are exactly the same as immediate int = 63bit *)
(* B, D, E, P are blocks *)
(* B1 has size 1 => b points to field0 within [header.tag=0, field0], field0 is immediate int *)
(* B2 has size 1 => b points to field0 within [header.tag=1, field0], field0 points to f64 within [header.tag=253, f64] *)
(* D1 has size 2 => d points to field0 within [header.tag=2, field0, field1], field0/1 are immediate int *)
(* D2 has size 2 => d points to field0 within [header.tag=3, field0, field1], field0/1 points to f64 within [header.tag=253, f64] *)
(* E1 has size 2 => e points to field0 within [header.tag=4, field0, field1], field0/1 are immediate int *)
(* E2 has size 2 => e points to field0 within [header.tag=5, field0, field1], field0/1 points to f64 within [header.tag=253, f64] *)
(* P has size 1  => p points to field0 within [header.tag=6, field0], field0 points to [header.tag=254, f64, f64] *)

type p = {x:float; y:float}         (* plain record type .. tag 254 and one fat block *)
type pn = Pn of {x:float; y:float}  (* union type with inline defined record .. tag 0 (first complex constructor) with 2 fields pointing to f64 *)

type abcde =
    | A
    | B1 of int
    | B2 of float
    | C
    | D1 of int*int
    | D2 of float*float
    | E1 of {x:int; y:int}
    | E2 of {x:float; y:float}      (* inline record *)
    | P of p                        (* plain record *)

let a = A
let b1 = B1 1
let b2 = B2 1.0
let c = C
let d1 = D1 (1,1)
let d2 = D2 (1.0,1.0)
let e1 = E1 {x=1; y=1}
let e2 = E2 {x=1.0; y=1.0}
let p = P {x=1.0; y=1.0}

let union_access_tags x =
    let x = (Obj.repr x) in
    Obj.tag x

let union_access_size x =
    let x = (Obj.repr x) in
    assert (Obj.is_block x);    (* now fields and size are set *)
    Obj.size x

let print_tags () =
    printf "union tag of A = %d\n" (union_access_tags a);                   (* tag = 1000, just as int .. with value of 0 *)
    printf "union tag of B1 1 = %d\n" (union_access_tags b1);               (* tag = 0 .. index within the type *)
    printf "union tag of B2 1.0 = %d\n" (union_access_tags b2);             (* tag = 1 .. index within the type *)
    printf "union tag of C = %d\n" (union_access_tags c);                   (* tag = 1000, just as int .. with value of 1 *)
    printf "union tag of D1 (1,1) = %d\n" (union_access_tags d1);           (* tag = 2 .. index within the type *)
    printf "union tag of D2 (1.0,1.0) = %d\n" (union_access_tags d2);       (* tag = 3 .. index within the type *)
    printf "union tag of E1 {x=1;y=1} = %d\n" (union_access_tags e1);       (* tag = 4 .. index within the type *)
    printf "union tag of E2 {x=1.0;y=1.0} = %d\n" (union_access_tags e2);   (* tag = 5 .. index within the type *)
    printf "union tag of P {x=1;y=1} = %d\n" (union_access_tags p);         (* tag = 6 .. index within the type *)
    ()

let print_size () =
    (* printf "union size of A = %d\n" (union_access_size a); *)            (* immediate have not fields, with lsb 1 *)
    printf "union size of B1 1 = %d\n" (union_access_size b1);              (* 1 field, lsb = 0 => follow the pointer *)
    printf "union size of B2 1.0 = %d\n" (union_access_size b2);            (* 1 field, lsb = 0 => follow the pointer *)
    (* printf "union size of C = %d\n" (union_access_size c); *)
    printf "union size of D1 (1,1) = %d\n" (union_access_size d1);          (* 2 fields, each with lsb = 0 => follow the pointers *)
    printf "union size of D2 (1.0,1.0) = %d\n" (union_access_size d2);      (* 2 fields, each with lsb = 0 => follow the pointers *)
    printf "union size of E1 {x=1;y=1} = %d\n" (union_access_size e1);      (* 2 fields, each with lsb = 0 => follow the pointers *)
    printf "union size of E2 {x=1.0;y=1.0} = %d\n" (union_access_size e2);  (* 2 fields, each with lsb = 0 => follow the pointers *)
    printf "union size of P {x=1;y=1} = %d\n" (union_access_size p);        (* 1 field, lsb = 0 => follow the pointer to block with 2 f64 *)
    ()

let total_size x =
    let x = Obj.repr x in
    Obj.reachable_words x

(* this corresonds to layout comments above *)
let print_reachable () =
    printf "union words of A = %d\n" (total_size a);                        (* 0 *)
    printf "union words of B1 1 = %d\n" (total_size b1);                    (* 2 *)
    printf "union words of B2 1.0 = %d\n" (total_size b2);                  (* 4 *)
    printf "union words of C = %d\n" (total_size c);                        (* 0 *)
    printf "union words of D1 (1,1) = %d\n" (total_size d1);                (* 3 *)
    printf "union words of D2 (1.0,1.0) = %d\n" (total_size d2);            (* 7 *)
    printf "union words of E1 {x=1;y=1} = %d\n" (total_size e1);            (* 3 *)
    printf "union words of E2 {x=1.0;y=1.0} = %d\n" (total_size e2);        (* 7 *)
    printf "union words of P {x=1;y=1} = %d\n" (total_size p);              (* 5 *)
    ()

let main () =
    print_endline "";
    print_tags ();
    print_endline "";
    print_size ();
    print_endline "";
    print_reachable ();
    print_endline "";
    ()

let () = main ()

