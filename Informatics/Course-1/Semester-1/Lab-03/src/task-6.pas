program six;
var
  x, p, d: int64;
begin

  readln(x);

  p := 3;
  
  while (2 * x > p) or (2 * x < -p) do
  
    p := p * 3;
  p := p div 3;

  while p >= 1 do
  begin
  
    d := ord(2 * x > p) - ord(2 * x < -p);
    x := x - d * p;
    write(chr(63 * d * d + d + 48));
    p := p div 3;
    
  end;
  writeln;
end.
