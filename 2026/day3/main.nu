
def mt [row, col, size] {
   let grid = $in
   let bottom = $row + $size - 1
   let right = $col + $size - 1
   (
     ($grid | get $row    | get $col) == '#' and
     ($grid | get $row    | get $right) == '#' and
     ($grid | get $bottom | get $col) == '#' and
     ($grid | get $bottom | get $right) == '#'
   )
}

def main [file: path = "in.txt"] {
  let grid = open $file | str trim | lines | each {|$r| $r | split chars }
  let rows = $grid | length
  let cols = $grid | first | length
  2..$cols | par-each { |window|
    mut count = 0
    for row in 0..($rows - $window) {
       for col in 0..($cols - $window) {
           if ($grid | mt $row $col $window) {
             $count += 1
           }
       }
    }
    $count
  } | math sum | print
}
