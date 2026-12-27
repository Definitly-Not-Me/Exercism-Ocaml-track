open Base

let is_pangram (word: string): bool =
    let numbers_of_letters_in_alphabet = 26 in
    let num_unique  =
    word
    |> String.to_sequence
    |> Sequence.fold ~f:(fun acc ch ->
    if Char.is_alpha ch
    then (Set.add acc (Char.lowercase ch))
    else acc
    ) ~init:(Set.empty (module Char))
    |> Set.length
    in
    num_unique = numbers_of_letters_in_alphabet
