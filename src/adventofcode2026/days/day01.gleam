import adventofcode2026/input
import gleam/dict
import gleam/int
import gleam/list
import gleam/option
import gleam/order

// Counter helper

type Counter(key) =
  dict.Dict(key, Int)

fn increment(counter: Counter(k), for element: k) -> Counter(k) {
  dict.upsert(counter, element, fn(prev) { option.unwrap(prev, 0) + 1 })
}

fn new_counter() -> Counter(k) {
  dict.new()
}

fn to_list(counter: Counter(k)) -> List(#(k, Int)) {
  dict.to_list(counter)
}

// Solution

pub fn part1(input: String) -> Int {
  // Most common first
  solve(input, by: fn(a, b) { int.compare(b.1, a.1) })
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
  |> list.fold(new_counter(), increment)
  |> to_list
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
