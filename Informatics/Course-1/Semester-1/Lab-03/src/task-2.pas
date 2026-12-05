program two;
var
  x, d: longint;
  s, i: integer;
begin
  readln(x, d, s);
  for i := 1 to s do
    x := x div d;
  writeln(x mod d);
end.
