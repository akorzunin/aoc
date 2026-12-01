#!/usr/bin/env nu
def main [file: path = "in.txt"] {
    let input = open $file
        | lines
        | reduce --fold {} { |v, c|
             let n = ($c | get -o $v| default 0)
             $c | upsert $v ($n + 1)
        } | sort --values -r
        | transpose id count
        | first 3
        | get id
        | into int
        | math product
        | print
}
