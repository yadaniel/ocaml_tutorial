open Printf

type r1 = {x: int}                      (* r1 points to block [hdr.tag=0,   field0=int] *)
type r2 = {x: float}                    (* r2 points to block [hdr.tag=254, field0=f64] *)

type r3 = {x: int; y:int}               (* r3 points to block [hdr.tag=0,   field0/1=int] *)
type r4 = {x: float; y:float}           (* r4 points to block [hdr.tag=254, field0/1=f64] *)

type r5 = {x: int; y:int; z:int}        (* r5 points to block [hdr.tag=0,   field0/1/2=int] *)
type r6 = {x: float; y:float; z:float}  (* r6 points to block [hdr.tag=254, field0/1/2=f64] *)

(* Obj.double_array_tag == 254 *)

type r3a = {x: int; y:float}            (* r3a points to block [hdr.tag=0, field0=int, field1=[hdr.tag=253, field0=f64]] *)
type r4a = {x:float; y:int}             (* r4a points to block [hdr.tag=0, field0=[hrd.tag=253, field0=f64], field1=int] *)

let r1_ = ({x=1} : r1)
let r2_ = ({x=1.0} : r2)
let r3_ : r3 = {x=1; y=1}
let r4_ : r4 = {x=1.0; y=1.0}
let r5_ : r5 = {x=1; y=1; z=1}
let r6_ : r6 = {x=1.0; y=1.0; z=1.0}

let r3a_ : r3a = {x=1; y=1.0}
let r4a_ : r4a = {x=1.0; y=1}

let tag x : int =
    let x = Obj.repr x in
    assert (Obj.is_block x);
    Obj.tag x

let size x : int =
    let x = Obj.repr x in
    assert (Obj.is_block x);
    Obj.size x

let word x : int =
    let x = Obj.repr x in
    assert (Obj.is_block x);
    Obj.reachable_words x

let print_tag () =
    print_endline "";
    printf "tag of r1 = %d\n" (tag r1_);
    printf "tag of r2 = %d\n" (tag r2_);
    printf "tag of r3 = %d\n" (tag r3_);
    printf "tag of r4 = %d\n" (tag r4_);
    printf "tag of r5 = %d\n" (tag r5_);
    printf "tag of r6 = %d\n" (tag r6_);
    printf "tag of r3a = %d\n" (tag r3a_);
    printf "tag of r4a = %d\n" (tag r4a_);
    print_endline "";
    ()

let print_size () =
    print_endline "";
    printf "size of r1 = %d\n" (size r1_);
    printf "size of r2 = %d\n" (size r2_);
    printf "size of r3 = %d\n" (size r3_);
    printf "size of r4 = %d\n" (size r4_);
    printf "size of r5 = %d\n" (size r5_);
    printf "size of r6 = %d\n" (size r6_);
    printf "size of r3a = %d\n" (size r3a_);
    printf "size of r4a = %d\n" (size r4a_);
    print_endline "";
    ()

let print_word () =
    print_endline "";
    printf "word of r1 = %d\n" (word r1_);
    printf "word of r2 = %d\n" (word r2_);
    printf "word of r3 = %d\n" (word r3_);
    printf "word of r4 = %d\n" (word r4_);
    printf "word of r5 = %d\n" (word r5_);
    printf "word of r6 = %d\n" (word r6_);
    printf "word of r3a = %d\n" (word r3a_);
    printf "word of r4a = %d\n" (word r4a_);
    print_endline "";
    ()

let main () =
    print_tag ();
    print_size ();
    print_word ();
    ()
 
let () = main ()

