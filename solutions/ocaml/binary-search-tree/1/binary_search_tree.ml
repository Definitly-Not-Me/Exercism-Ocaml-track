open Base

type  bst =
| Leaf
| Node of node
and node = {
  value: int;
  left: bst;
  right: bst;
}


let empty = Leaf

let value  = function
| Leaf -> Error("Empty node doesn't have a value")
| Node {value; _} -> Ok(value)

let left  = function
| Leaf -> Error("Empty node doesn't have children")
| Node {left; _} -> Ok(left)

let right = function
| Leaf -> Error("Empty node doesn't have children")
| Node {right; _} -> Ok(right)

let insert num tree =
    let rec get_bottom item =
    match item with
    | Leaf -> Node {value = num; left = Leaf; right = Leaf}
    | Node ({value; left = l; right = r} as og) -> if value < num
       then Node {og with right = get_bottom r}
       else Node {og with left = get_bottom l}
    in get_bottom tree

let  to_list tree =
    let rec order acc = function
    | Leaf -> acc
    | Node {value; left; right} -> order (value :: (order acc right)) left
    in order [] tree

