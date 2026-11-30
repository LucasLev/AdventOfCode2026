import gleam/int
import gleam/list
import gleam/string

pub fn parse(input: String) -> List(Int) {
  input
  |> string.split(on: "\n")
  |> list.filter_map(int.parse)
}

pub fn part1(input: String) -> Int {
  let _items = parse(input)
  // Solve part 1
  0
}

pub fn part2(input: String) -> Int {
  let _items = parse(input)
  // Solve part 2
  0
}
