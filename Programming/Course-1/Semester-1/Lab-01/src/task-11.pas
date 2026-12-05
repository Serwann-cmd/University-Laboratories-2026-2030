program math;
var
  k1, b1, k2, b2, e: real;
  x, y, dist: real;
begin
  readln(k1, b1, k2, b2, e);

  if k1 = k2 then
  begin
    writeln('No');
    halt;
  end;

  x := (b2 - b1) / (k1 - k2);
  y := k1 * x + b1;
  dist := sqrt(x * x + y * y);

  if dist <= e then
    writeln('Yes')
  else
    writeln('No');
end.
