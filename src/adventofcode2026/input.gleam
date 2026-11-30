import gleam/int
import gleam/string
import simplifile

pub type InputKind {
  Puzzle
  Example
}

pub type InputError {
  ReadFailed(path: String, reason: simplifile.FileError)
}

pub fn path_for(day: Int, kind: InputKind) -> String {
  let day_str =
    day
    |> int.to_string
    |> string.pad_start(to: 2, with: "0")

  case kind {
    Puzzle -> "inputs/day" <> day_str <> ".txt"
    Example -> "inputs/day" <> day_str <> "_example.txt"
  }
}

pub fn load(day: Int, kind: InputKind) -> Result(String, InputError) {
  echo kind
  let path = path_for(day, kind)
  case simplifile.read(from: path) {
    Ok(raw) -> Ok(normalize(raw))
    Error(err) -> Error(ReadFailed(path: path, reason: err))
  }
}

/// Strips a single trailing newline.
pub fn normalize(raw: String) -> String {
  raw
  |> string.trim_end
}

pub fn lines(content: String) -> List(String) {
  string.split(content, on: "\n")
}

pub fn blocks(content: String) -> List(String) {
  string.split(content, on: "\n\n")
}
