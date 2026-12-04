import adventofcode2026/helpers/counter
import gleam/dict
import gleam/int
import gleam/list
import gleam/order
import gleam/result
import gleam/string

const pattern = "roygbv"

fn index_dict(items: List(a)) -> dict.Dict(a, Int) {
  list.index_fold(items, dict.new(), fn(acc, item, index) {
    dict.insert(acc, item, index)
  })
}

fn unwrap_or_0(res: Result(Int, _), zero_fallback: Int) -> Int {
  case result.unwrap(res, zero_fallback) {
    0 -> zero_fallback
    x -> x
  }
}

// Solution

pub fn part1(input: String) -> Int {
  // If we wanted to optimize this to the core we could extract the pattern_as_dict
  // creation to save when called len(pattern) times in part 2, but I think this is
  // more readable.
  let pattern_as_dict = index_dict(string.to_graphemes(pattern))
  let length = string.length(pattern)
  string.to_graphemes(input)
  |> list.fold(0, fn(distance, x) {
    let end = result.unwrap(dict.get(pattern_as_dict, x), length)
    distance + unwrap_or_0(int.modulo(end - distance, length), length)
  })
}

pub fn part2(input: String) -> Int {
  string.to_graphemes(input)
  |> list.fold(counter.new(), counter.increment)
  |> counter.to_list
  |> list.map(fn(entry) {
    // There's some logic that could be extracted from the pattern
    // (something along the line of reversing it and putting the  
    // last value back at the beginning) without using part1, but 
    // since the pattern is short I wanted to keep this loop.
    let #(grapheme, count) = entry
    let score = part1(grapheme)
    #(grapheme, count, score)
  })
  |> echo
  |> list.sort(fn(a, b) {
    let #(_, _, score_a) = a
    let #(_, _, score_b) = b
    order.reverse(int.compare)(score_a, score_b)
  })
  |> list.map(fn(scored) {
    let #(grapheme, count, _) = scored
    string.repeat(grapheme, count)
  })
  |> string.concat()
  |> part1
}
