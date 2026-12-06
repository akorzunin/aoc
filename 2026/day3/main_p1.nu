
def mt [row, col, size] {
   let grid = $in
   let bottom = $row + $size - 1
   let right = $col + $size - 1
   [
     [  ($grid | get $row    | get $col)
       ($grid | get $row    | get $right)]
[       ($grid | get $bottom | get $col)
       ($grid | get $bottom | get $right)]
   ]
}

def main [file: path = "in.txt"] {
  let grid = open $file | str trim | lines | each {|$r| $r | split chars }
  let rows = $grid | length
  let cols = $grid | first | length
  2..$cols | reduce --fold 0 { |window, acc|
    mut count = $acc
    for row in 0..($rows - $window) {
       for col in 0..($cols - $window) {
           if ($grid | mt $row $col $window | flatten | all { |char| $char == "#" }) {
             $count += 1
           }
       }
    }
    $count
  } | print
}
