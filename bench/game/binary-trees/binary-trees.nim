# binary-trees: allocate, walk and free many perfect binary trees.
#
# Nodes are refs, freed by ORC's reference counting when the last reference
# goes; acyclic tells ORC a Node can never be part of a cycle.

import std/os, std/strutils

when defined(windows):
  proc c_setmode(fd, mode: cint): cint {.importc: "_setmode", header: "<io.h>".}
  discard c_setmode(1, 0x8000)  # stdout binary: _O_BINARY

type Node {.acyclic.} = ref object
  left, right: Node

proc bottomUp(depth: int): Node =
  if depth > 0:
    Node(left: bottomUp(depth - 1), right: bottomUp(depth - 1))
  else:
    Node()

proc check(t: Node): int =
  if t.left == nil:
    return 1
  1 + check(t.left) + check(t.right)

let n = if paramCount() > 0: parseInt(paramStr(1)) else: 10
const minDepth = 4
let maxDepth = max(n, minDepth + 2)
let stretch = maxDepth + 1

var t = bottomUp(stretch)
stdout.write "stretch tree of depth ", stretch, "\t check: ", check(t), "\n"
t = nil

let longLived = bottomUp(maxDepth)
for depth in countup(minDepth, maxDepth, 2):
  let iterations = 1 shl (maxDepth - depth + minDepth)
  var sum = 0
  for i in 1 .. iterations:
    t = bottomUp(depth)
    sum += check(t)
    t = nil
  stdout.write iterations, "\t trees of depth ", depth, "\t check: ", sum, "\n"
stdout.write "long lived tree of depth ", maxDepth, "\t check: ", check(longLived), "\n"
