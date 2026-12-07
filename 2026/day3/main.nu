
def count-matches [grid, columns, row, col, size] {
  let bottom = $row + $size - 1
  let right = $col + $size - 1

  # Walk clockwise, leaving the ending corner for the next side.
  let sides = [
    ($grid | get $row | str substring $col..<$right)
    ($columns | get $right | str substring $row..<$bottom)
    ($grid | get $bottom | str substring ($col + 1)..<($right + 1) | str reverse)
    ($columns | get $col | str substring ($row + 1)..<($bottom + 1) | str reverse)
  ]

  mut count = 0
  for pos in ($sides.0 | split chars | enumerate | where item == '#' | get index) {
    let char_range = $pos..<($pos + 1)
    if (($sides.1 | str substring $char_range) == '#' and
        ($sides.2 | str substring $char_range) == '#' and
        ($sides.3 | str substring $char_range) == '#') {
      $count += 1
    }
  }
  $count
}

def main [file: path = "in.txt"] {
  let grid = open $file | str trim | lines
  let rows = $grid | length
  let cols = $grid | first | str length
  let max_size = $cols

  let cells = $grid | each {|row| $row | split chars }
  let columns = 0..<$cols | each {|col| $cells | each {|row| $row | get $col } | str join }
  2..$max_size | par-each { |window|
    mut count = 0
    for row in 0..($rows - $window) {
      for col in 0..($cols - $window) {
        $count += (count-matches $grid $columns $row $col $window)
      }
    }
    $count
  } | math sum | print
}
