program D;

var 
    a: array[1..1000] of longint;
    b: array[1..1000] of longint;
    n, i, count: integer;

begin 
    readln(n);
    count := 0;

    if n > 0 then
    begin
        for i := 1 to n do 
            read(a[i]);

        for i := 1 to n - 1 do
        begin
            if a[i] < a[i+1] then
            begin
                count := count + 1;
                b[count] := a[i];
            end;
        end;
    end;

    if count = 0 then
        writeln('NO')
    else
    begin
        writeln(count);
        for i := 1 to count do
        begin
            write(b[i]);
            if i < count then 
                write(' '); 
        end;
        writeln;
    end;
end.
