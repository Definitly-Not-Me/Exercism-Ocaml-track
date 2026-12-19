let collatz_conjecture n =
 let rec aux acc = function
| 1 -> acc
| num when (num mod 2) = 0 -> aux (acc + 1) (num/2)
| _ as num -> aux (acc + 1) (1 + num * 3)

in if n > 0 then Ok(aux 0 n) else Error("Only positive integers are allowed")
