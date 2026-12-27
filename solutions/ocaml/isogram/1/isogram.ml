
module CharSet = Set.Make(Char)
let is_isogram (word: string) : bool =
  let len = word
    |> String.replace_all ~sub:"-" ~by:" "
    |> String.split_on_char ' '
    |> String.concat ""
    |> String.length in
  let unique = word
  |> String.to_seq
  |> Seq.fold_left (fun acc ch -> if ch = ' ' || ch = '-' then acc else  CharSet.add (Char.Ascii.lowercase ch) acc) CharSet.empty
  |> CharSet.cardinal
  in
unique = len


