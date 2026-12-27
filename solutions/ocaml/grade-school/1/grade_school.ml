open Base

module Int_map = Map.M(Int)
type school = string list Int_map.t

let empty_school = Map.empty (module Int)

let add student grade school =
   let value = match Map.find school grade with
    | Some ls -> student :: ls
    | None -> [student]
    in
    Map.set school ~key:grade ~data:value


let grade num school =
    Option.value ~default:[] (Map.find school num )

let sorted school =
    school
    |> Map.to_alist
    |> List.map ~f:(fun (class_num, class_rooster) ->
    let sorted_rooster = List.sort ~compare:Stdlib.compare class_rooster in
     (class_num, sorted_rooster)
)
   |> Map.of_alist (module Int)
   |> function
   | `Ok m -> m
   | `Duplicate_key _ -> school

 (* failwith ("Unexpected error: encountered duplicate key" ^ Int.to_string n) *)

let roster school =
    school
    |> sorted
    |> Map.data
    |> List.concat_map ~f:Fn.id
