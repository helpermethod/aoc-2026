import gleam/dict
import gleam/int
import gleam/list
import gleam/option.{type Option, None, Some}
import gleam/order
import gleam/pair
import gleam/result
import gleam/string
import simplifile

fn increment(v: Option(Int)) {
  case v {
    Some(i) -> i + 1
    None -> 0
  }
}

pub fn main() {
  simplifile.read("src/input.txt")
  |> result.unwrap("")
  |> string.drop_end(1)
  |> string.split("\n")
  |> list.map(fn(s) { int.parse(s) |> result.unwrap(0) })
  |> list.fold(dict.new(), fn(acc, v) { dict.upsert(acc, v, increment) })
  |> dict.to_list
  |> list.sort(fn(a, b) { int.compare(a.1, b.1) |> order.negate })
  |> list.take(3)
  |> list.map(pair.first)
  |> int.product
  |> echo
}
