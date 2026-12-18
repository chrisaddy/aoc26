let cycle = {
    r: 0,
    o: 1,
    y: 2,
    g: 3,
    b: 4,
    v: 5,
}

let alphabet = "rvbgyo"

def program [recompile: bool]: string -> table {
  let steps = $in
    | open
    | str trim
    | split chars
    | if $recompile {
      sort-by -c {|a, b| ($alphabet | str index-of $a) < ($alphabet | str index-of $b)}
    } else $in

  ($steps | prepend "r" | compact | enumerate | rename idx current)
  | join --left ($steps | enumerate | rename idx next) idx
  | drop 1
}

def main [input: string recompile: bool]: nothing -> int {
  $input
  | (program $recompile)
  | insert distance { |row| 
      let d = ((($cycle | get $row.next) - ($cycle | get $row.current)) mod 6)
      match $d {
        0 => 6
        _ => $d
      }
    }
  | get distance
  | math sum
}
