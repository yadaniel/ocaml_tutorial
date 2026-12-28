open IX

module Foo : IX = struct
    let step = 1
    let inc (x:int) = x + step
end

