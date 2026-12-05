program bnumber;
var
  n, a, b, c, min, max, sr: integer;
  p: real;
begin
  readln(n);

  a := n div 100;
  b := (n div 10) mod 10;
  c := n mod 10;

  min := a; max := a;
  if b < min then min := b;
  if c < min then min := c;
  if b > max then max := b;
  if c > max then max := c;

  sr := a + b + c - min - max;
  p := (max + min) / 2;

  if p < sr then
    writeln('YES')
  else
    writeln('NO');
end.
