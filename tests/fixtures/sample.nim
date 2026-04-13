## Sample Nim module for parser tests.

import strutils
from os import walkDir, existsDir
include helpers
export mymodule

type
  Animal = object of RootObj
    name: string
    age: int

  Dog = object of Animal
    breed: string

  Color = enum
    Red
    Green
    Blue

  Printable = concept x
    $x is string

proc greet*(name: string): string =
  ## Return a greeting.
  result = "Hello, " & name

func add(x, y: int): int =
  x + y

method speak*(self: Animal): string {.base.} =
  "..."

iterator items*(a: Animal): string =
  yield a.name

converter toInt*(x: string): int =
  parseInt(x)

template withFile(f, filename, mode, body: untyped) =
  var f: File
  body

macro generateProc(name: untyped): untyped =
  result = newNimNode(nnkStmtList)

proc test_greet() =
  ## Test the greet proc.
  let greeting = greet("world")
  assert greeting == "Hello, world"

proc main() =
  let greeting = greet("world")
  echo greeting
  let x = add(1, 2)
  echo x
  let dog = Dog(name: "Rex", breed: "Labrador")
  echo dog.speak()
  let s = newSeq[int](10)
  echo s.len()
