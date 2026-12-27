{ binary-trees: allocate, walk and free many perfect binary trees. }
program binary_trees;

{$mode objfpc}

uses SysUtils;

type
  PNode = ^TNode;
  TNode = record
    left, right: PNode;
  end;

function BottomUp(depth: LongInt): PNode;
begin
  New(Result);
  if depth > 0 then
  begin
    Result^.left := BottomUp(depth - 1);
    Result^.right := BottomUp(depth - 1);
  end
  else
  begin
    Result^.left := nil;
    Result^.right := nil;
  end;
end;

function Check(t: PNode): LongInt;
begin
  if t^.left = nil then
    Exit(1);
  Result := 1 + Check(t^.left) + Check(t^.right);
end;

procedure DeleteTree(t: PNode);
begin
  if t^.left <> nil then
  begin
    DeleteTree(t^.left);
    DeleteTree(t^.right);
  end;
  Dispose(t);
end;

const
  MinDepth = 4;
var
  n, maxDepth, stretch, depth, iterations, sum, i: LongInt;
  t, longLived: PNode;
begin
  SetTextLineEnding(Output, #10);
  n := StrToIntDef(ParamStr(1), 10);
  if n > MinDepth + 2 then
    maxDepth := n
  else
    maxDepth := MinDepth + 2;
  stretch := maxDepth + 1;

  t := BottomUp(stretch);
  WriteLn('stretch tree of depth ', stretch, #9' check: ', Check(t));
  DeleteTree(t);

  longLived := BottomUp(maxDepth);
  depth := MinDepth;
  while depth <= maxDepth do
  begin
    iterations := 1 shl (maxDepth - depth + MinDepth);
    sum := 0;
    for i := 1 to iterations do
    begin
      t := BottomUp(depth);
      sum := sum + Check(t);
      DeleteTree(t);
    end;
    WriteLn(iterations, #9' trees of depth ', depth, #9' check: ', sum);
    depth := depth + 2;
  end;
  WriteLn('long lived tree of depth ', maxDepth, #9' check: ', Check(longLived));
  DeleteTree(longLived);
end.
