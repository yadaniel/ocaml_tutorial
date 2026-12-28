open Foo
open Bar

(* module as namespaces = let *)
(* module as encapsulation = ref 0 *)
(* module as abstraction = sig *)
(* module as functor = module parametrized by other modules*)

let m = (module struct 
    let step = 10
    let inc x = x + step
end : IX.IX)

open IX

let f (module M : IX) x0 : int =
    M.inc x0

let main () = 
    Printf.printf "in main\n";
    Printf.printf "Foo.inc(1) = %i\n" (Foo.inc 1);
    Printf.printf "Bar.inc(1) = %i\n" (Bar.inc 1);
    Printf.printf "inc(1) = %i\n" (f m 1);
    let module M' = (val m : IX) in
        Printf.printf "inc(1) = %i\n" (M'.inc 1);

    ()

let _ = main ()

