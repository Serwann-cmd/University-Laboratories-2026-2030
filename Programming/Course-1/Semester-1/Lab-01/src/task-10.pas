program GoodGroup;
var
  m, i, j, k, x, sum: integer;
  avg: real;
begin
  readln(m);
  for i := 1 to m do
  begin
    read(k);
    sum := 0;
    for j := 1 to k do
    begin
      read(x);
      sum := sum + x;
    end;
    avg := sum / k;
    if avg < 10 then
    begin
      writeln('The good group ', i);
      halt;
    end;
  end;

  writeln('No');
end.
