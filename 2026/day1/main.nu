#!/usr/bin/env nu
def main [file: path = "in.txt", --pick: string@[first last] = "last"] {
    let input = open $file
        | lines
        | reduce --fold {} { |v, c|
             let n = ($c | get -o $v| default 0)
             $c | upsert $v ($n + 1)
        } | sort --values -r
        | transpose id count
        | match $pick {
            "first" => { $in | first 3 }
            "last"  => { $in | last 3 }
            _ => { error make {msg: "--pick must be first or last"} }
        }
        | get id
        | into int
        | math product
        | print
}
