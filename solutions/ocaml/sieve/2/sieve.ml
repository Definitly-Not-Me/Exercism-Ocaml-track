
let primes num =
  let nat_under_num = List.init (num - 1) (fun i -> i + 2) in
  let rec sieve = function
  | [] -> []
  | prime::tail -> prime :: (sieve (List.filter (fun x -> x mod prime <> 0) tail))
in sieve nat_under_num


