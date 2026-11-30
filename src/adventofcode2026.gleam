import adventofcode2026/days/day01
import adventofcode2026/input.{Example, Puzzle}
import argv
import gleam/int
import gleam/io
import gleam/string

pub fn main() {
  case argv.load().arguments {
    ["example", day_arg] -> run_day(day_arg, Example)
    [day_arg] -> run_day(day_arg, Puzzle)
    _ -> {
      io.println("Usage: gleam run -- [example] <day>")
    }
  }
}

fn run_day(day_arg: String, kind: input.InputKind) {
  case int.parse(day_arg) {
    Ok(day) if 1 <= day && day <= 12 -> {
      case input.load(day, kind) {
        Ok(content) -> dispatch(day, content)
        Error(input.ReadFailed(path, err)) -> {
          io.println("Failed to read " <> path <> ": " <> string.inspect(err))
        }
      }
    }
    _ ->
      io.println(
        "Invalid day number: " <> day_arg <> " (try a number between 1 and 12)",
      )
  }
}

fn dispatch(day: Int, content: String) {
  case day {
    1 -> {
      io.println("Day 1 Part 1: " <> int.to_string(day01.part1(content)))
      io.println("Day 1 Part 2: " <> int.to_string(day01.part2(content)))
    }
    _ -> io.println("Day " <> int.to_string(day) <> " is not implemented yet.")
  }
}
