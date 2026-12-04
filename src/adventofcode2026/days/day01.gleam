import adventofcode2026/helpers/counter
import adventofcode2026/input
import gleam/int
import gleam/list
import gleam/order

// Solution

pub fn part1(input: String) -> Int {
  // Most common first
  solve(input, by: fn(a, b) { order.reverse(int.compare)(a.1, b.1) })
}

pub fn part2(input: String) -> Int {
  // Least common first
  solve(input, by: fn(a, b) { int.compare(a.1, b.1) })
}

fn solve(
  input: String,
  by compare: fn(#(Int, Int), #(Int, Int)) -> order.Order,
) -> Int {
  parse(input)
  |> list.fold(counter.new(), counter.increment)
  |> counter.to_list
  |> list.sort(by: compare)
  |> list.take(3)
  |> list.map(fn(pair) { pair.0 })
  |> int.product
}

fn parse(input: String) -> List(Int) {
  input
  |> input.lines
  |> list.filter_map(int.parse)
}
