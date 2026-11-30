import adventofcode2026/days/day01
import adventofcode2026/input.{Example}
import gleeunit
import gleeunit/should

pub fn main() {
  gleeunit.main()
}

pub fn day01_example_test() {
  let assert Ok(sample) = input.load(1, Example)
  day01.part1(sample)
  |> should.equal(0)
}
