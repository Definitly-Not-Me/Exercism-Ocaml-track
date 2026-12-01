let hashtable =
let table = Hashtbl.create 26 in
let key_val =
[ ('a', 2); ('b', 3); ('c', 5); ('d', 7); ('e', 11); ('f', 13); ('g', 17);
('h', 19); ('i', 23); ('j', 29); ('k', 31); ('l', 37); ('m', 41); ('n', 43);
('o', 47); ('p', 53); ('q', 59); ('r', 61); ('s', 67); ('t', 71); ('u', 73);
('v', 79); ('w', 83); ('x', 89); ('y', 97); ('z', 101)
] in
List.to_seq key_val |> Hashtbl.add_seq table;
table

let hash word =
String.fold_left (fun acc char ->
    match Hashtbl.find_opt hashtable char with
    | Some p -> acc * p
    | None -> 0
) 1 word

let anagrams target candidates =
 let target_norm = String.lowercase_ascii target in
 let candidates_norm = List.map (fun x -> String.lowercase_ascii x) candidates in
 let target_hash = hash target_norm in
 let target_len = String.length target_norm in

 List.combine candidates candidates_norm
 |> List.filter_map (fun (origin, word) ->
 (* assert (hash word <> 0); *)
if ((hash word) = target_hash) && (String.length word = target_len) && (word <> target_norm)
then Some (origin)
else None
)
