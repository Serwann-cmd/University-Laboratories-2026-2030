program qq;
var n,a,b,c,max,dl: integer;
begin
  read(n);
  read(a);
  max:=1;
  dl:=1;
  for b:=2 to n do
    begin
      read(c);
      if c>a then
        dl:=dl+1
      else
        dl:=1;
      if dl>max then
        max:=dl;
      a:=c;
    end;
  writeln(max);
end.
