def main [file: path = "in.txt"] {
  let i = [ r o y g b v]
  let rank = {r: 0, o: 5, y: 4, g: 3, b: 2, v: 1}
  let m = ($i | enumerate | reduce --fold {} {|row, rows|
       let inner = ($i | enumerate | reduce --fold {} {|col, cols|
           $cols | upsert $col.item ($col.index | do {
       let n = $in - $row.index
       if $n == 0 { 6 } else if $n < 0 { $n + 6 } else { $n }
   })
       })
       $rows | upsert $row.item $inner
   }); $m | table -e
  open --raw $file | str trim | split chars | sort-by {|color| $rank | get $color}
  | reduce --fold {curr: r, res: 0} {|next, acc|
    {curr: $next, res: ($acc.res + ($m | get $acc.curr | get $next))}
  } | get res
}
