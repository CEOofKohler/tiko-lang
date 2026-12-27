// binary-trees: allocate, walk and free many perfect binary trees.
//
// Nodes are objects of a class; the garbage collector frees them.

using System;

int n = args.Length > 0 ? int.Parse(args[0]) : 10;
const int MinDepth = 4;
int maxDepth = Math.Max(n, MinDepth + 2);
int stretch = maxDepth + 1;

Console.Write($"stretch tree of depth {stretch}\t check: {Node.BottomUp(stretch).Check()}\n");

Node longLived = Node.BottomUp(maxDepth);
for (int depth = MinDepth; depth <= maxDepth; depth += 2)
{
    int iterations = 1 << (maxDepth - depth + MinDepth);
    int sum = 0;
    for (int i = 0; i < iterations; i++)
        sum += Node.BottomUp(depth).Check();
    Console.Write($"{iterations}\t trees of depth {depth}\t check: {sum}\n");
}
Console.Write($"long lived tree of depth {maxDepth}\t check: {longLived.Check()}\n");

sealed class Node
{
    private readonly Node? left, right;

    private Node(Node? left, Node? right)
    {
        this.left = left;
        this.right = right;
    }

    public static Node BottomUp(int depth) =>
        depth > 0 ? new Node(BottomUp(depth - 1), BottomUp(depth - 1)) : new Node(null, null);

    public int Check() => left == null ? 1 : 1 + left.Check() + right!.Check();
}
