open Printf
open Obj_info

(* record *)
type r1 = {x1:int}
type r1i = {x1:int} [@@unboxed]
type r2 = {x1:int; x2:int}
type r3 = {x1:int; x2:int; x3:int}

(* tuple *)
type t1 = int           (* alias, not tuple *)
type t2 = int*int
type t3 = int*int*int

(* note: fst function must work with tuples, which have fields of different types in different order *)
(* thus tuple cannot use double_array_tag optimization *)
(* tuple knows it size -> number of fields *)
(* each field is either immediate or pointer to block with own [hdr | field] *)
(* record with all floats encodes this info in tag -> double_array_tag and puts f64 in fields *)
(* the presence of any non-float field makes this optimization not possible *)

(* union *)
type u1 = X1 of int
type u1i = X1 of int [@@unboxed]
(* type u1i2 = X0 | X1 of int [@@unboxed]  (* cannot be unboxed *) *)
type u2 = X0 | X1 of int
type u3 = X0 | X1 of int | X2 of int*int | X3 of {x3a:int; x3b:int}
  
(* order of fields in record *)
type r_iiii = {x1:int; x2:int; x3:int; x4:int}
type r_ffff = {x1:float; x2:float; x3:float; x4:float}  (* records have optimization when all fields are float *)
(* 2 int, 2 float *)
type r_iiff = {x1:int; x2:int; x3:float; x4:float}
type r_iffi = {x1:int; x2:float; x3:float; x4:int}
(* 3 int, 1 float *)
type r_iiif = {x1:int; x2:int; x3:int; x4:float}
type r_iifi = {x1:int; x2:int; x3:float; x4:int}

(* order of fields in tuple *)
type t_iiii = (int*int*int*int)
type t_ffff = (float*float*float*float)  (* tuples do not have optimization when all fields are float *)
(* 2 int, 2 float *)
type t_iiff = (int*int*float*float)
type t_iffi = (int*float*float*int)
(* 3 int, 1 float *)
type t_iiif = (int*int*int*float)
type t_iifi = (int*int*float*int)

let main () =
    (* test obj_info *)
    obj_info 0;
    obj_info 0 ~msg:"0";
    obj_info ~msg:"0" 0;
    (* record *)
    obj_info ~msg:"r1" ({x1=0}:r1);
    obj_info ~msg:"r1i" ({x1=0}:r1i);
    obj_info ~msg:"r2" ({x1=0; x2=0}:r2);
    obj_info ~msg:"r3" ({x1=0; x2=0; x3=0}:r3);
    (* tuple *)
    obj_info ~msg:"t1" (0:t1);
    obj_info ~msg:"t2" ((0,0):t2);
    obj_info ~msg:"t3" ((0,0,0):t3);
    (* union *)
    obj_info ~msg:"u1" ((X1 0):u1);
    obj_info ~msg:"u1i" ((X1 0):u1i);
    obj_info ~msg:"u2.X0" (X0:u2);
    obj_info ~msg:"u2.X1 0" ((X1 0):u2);
    obj_info ~msg:"u3.X0" (X0:u3);
    obj_info ~msg:"u3.X1 0" ((X1 0):u3);
    obj_info ~msg:"u3.X2 (0,0)" ((X2 (0,0)):u3);
    obj_info ~msg:"u3.X3 {x=0;y=0}" ((X3 {x3a=0;x3b=0}):u3);
    (* order of fields in records *)
    print_endline "order of fields in records";
    obj_info ~msg:"r_iiii" ({x1=0;x2=0;x3=0;x4=0}:r_iiii);
    obj_info ~msg:"r_iiff" ({x1=0;x2=0;x3=0.0;x4=0.0}:r_iiff);
    obj_info ~msg:"r_iffi" ({x1=0;x2=0.0;x3=0.0;x4=0}:r_iffi);
    obj_info ~msg:"r_ffff" ({x1=0.0;x2=0.0;x3=0.0;x4=0.0}:r_ffff);
    obj_info ~msg:"r_iiif" ({x1=0;x2=0;x3=0;x4=0.0}:r_iiif);
    obj_info ~msg:"r_iifi" ({x1=0;x2=0;x3=0.0;x4=0}:r_iifi);
    (* order of fields in tuples *)
    print_endline "order of fields in tuples";
    obj_info ~msg:"t_iiii" ((0,0,0,0):t_iiii);
    obj_info ~msg:"t_iiff" ((0,0,0.0,0.0):t_iiff);
    obj_info ~msg:"t_iffi" ((0,0.0,0.0,0):t_iffi);
    obj_info ~msg:"t_ffff" ((0.0,0.0,0.0,0.0):t_ffff);
    obj_info ~msg:"t_iiif" ((0,0,0,0.0):t_iiif);
    obj_info ~msg:"t_iifi" ((0,0,0.0,0):t_iifi);
    ()

let () = main ()

