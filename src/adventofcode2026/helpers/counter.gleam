import gleam/dict
import gleam/option

// Counter helper

pub type Counter(key) =
  dict.Dict(key, Int)

/// Creates a new counter with its value for `k` incremented
/// If `k` wasn't previously tracked, it's added with a count of 1
pub fn increment(counter: Counter(k), for element: k) -> Counter(k) {
  dict.upsert(counter, element, fn(prev) { option.unwrap(prev, 0) + 1 })
}

/// Creates an fresh counter with no values
pub fn new() -> Counter(k) {
  dict.new()
}

/// Converts the counter to a list of 2-element tuples #(element, count),
/// one for each element tracked in the counter. Returns an empty array
/// if called on an empty counter.
pub fn to_list(counter: Counter(k)) -> List(#(k, Int)) {
  dict.to_list(counter)
}
