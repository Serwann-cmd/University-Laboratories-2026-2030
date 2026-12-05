program tasktwo;
var
  N: longint;
  M, s: integer;
begin
  readln(N);
  readln(M);

  s := 0;
  while M > 0 do
  begin
    s := s + (N mod 10);
    N := N div 10;
    M := M - 1;
  end;

  writeln(s);
end.
