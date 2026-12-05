program F;

var

    a: array[1..1000] of integer;
    b: array[1..1000] of integer;
    n, i, count3, sum_even, count_even: integer;
    sr: real;

begin

    readln(n);
    count3 := 0;
    sum_even := 0;
    count_even := 0;

    for i := 1 to n do

    begin

        read(a[i]);

        if a[i] mod 3 = 0 then

        begin

            count3 := count3 + 1;
            b[count3] := a[i];

        end;

        if a[i] mod 2 = 0 then

        begin

            sum_even := sum_even + a[i];
            count_even := count_even + 1;

        end;

    end;

    write(count3, ' ');
    
    for i := 1 to n do

        write(a[i], ' ');

    if count_even > 0 then

    begin

        sr := sum_even / count_even;
        write(round(sr)); 

    end

    else
        write(0); 
        
    writeln;

end.
