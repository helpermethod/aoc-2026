import gleam/dict
import gleam/int
import gleam/io
import gleam/list
import gleam/order
import gleam/result
import gleam/string
import simplifile


fn next_waypoint(waypoint: String) {
  case waypoint {
    "r" -> "o"
    "o" -> "y"
    "y" -> "g"
    "g" -> "b"
    "b" -> "v"
     _  -> "r"
  }  
}

fn compute_distance(program: List(String)) {
  case program {
    [ins, ..rest] -> compute_distance_loop(1, "o", ins, rest)
    _ -> 0
  }
}

fn custom_compare() {
  let order = dict.from_list([#("o", 0), #("y", 1), #("g", 2), #("b", 3), #("v", 4), #("r", 5)])

  fn(left: String, right: String) {
    int.compare(dict.get(order, left) |> result.unwrap(0), dict.get(order, right) |> result.unwrap(0)) |> order.negate 
  }
}

fn compute_distance_loop(acc: Int, waypoint: String, instruction: String, program: List(String)) {
  case program {
    [..rest] if instruction != waypoint -> compute_distance_loop(acc + 1, next_waypoint(waypoint), instruction, rest)
    [ins, ..rest] -> compute_distance_loop(acc + 1, next_waypoint(waypoint), ins, rest)
     _ -> acc
  }
}

pub fn main() {

  simplifile.read("src/input.txt")
  |> result.unwrap("")
  |> string.drop_end(1)
  |> string.split("")
  |> list.sort(custom_compare())
  |> compute_distance
  |> echo
}
