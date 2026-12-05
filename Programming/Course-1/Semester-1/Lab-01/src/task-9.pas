program tickets;
var
  n, m, i, count: longint;
  d1, d2, d3, d4, d5, d6, s1, s2: integer;
begin
  readln(n, m);
  count := 0;

  for i := n to m do
  begin
    d1 := i div 100000;
    d2 := (i div 10000) mod 10;
    d3 := (i div 1000) mod 10;
    d4 := (i div 100) mod 10;
    d5 := (i div 10) mod 10;
    d6 := i mod 10;

    s1 := d1 + d2 + d3;
    s2 := d4 + d5 + d6;

    if s1 = s2 then
      count := count + 1;
  end;

  writeln(count);
end.
