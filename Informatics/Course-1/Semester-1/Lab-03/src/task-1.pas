program one;
var
  x, a, b: qword;
begin
  readln(x);
  a := 0;
  b := 0;
  repeat
    b := b + (x - (x div 2) * 2);
    a := a + 1;
    x := x div 2;
  until x = 0;
  writeln(a - b);
end.
