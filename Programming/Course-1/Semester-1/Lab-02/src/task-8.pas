program taskI;
var 
    a: array[1..1000] of longint;
    n, sum, i, pos1, pos2: integer;
begin 
    readln(n);
    pos1 := 0;
    pos2 := 0;
    for i := 1 to n do
        read(a[i]);
    for i := n downto 1 do 
    begin
        if a[i] = 0 then
        begin
            if pos1 = 0 then 
                pos1 := i
            else 
            begin
                pos2 := i;
                break;
            end;
        end;
    end;
    sum := 0;
    for i := pos2 + 1 to pos1 - 1 do 
        sum := sum + a[i];
    writeln(sum);
end.
