let transform scores =
   let aux = function
   | (score, letters) -> List.map (fun ch -> (Char.Ascii.lowercase ch, score)) letters
   in
scores
|> List.concat_map aux
|> List.sort (fun (ch1, _) (ch2, _) -> Stdlib.compare ch1 ch2)

