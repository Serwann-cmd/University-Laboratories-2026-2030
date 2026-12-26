{$codepage utf8}
program labafour;

uses
  crt;

type
  PNode = ^TNode;
  TNode = record
    Value: longint;
    NextNode: PNode;
    PrevNode: PNode;
  end;

procedure SafeReadValue(var v: longint);
var
  s: string;
  code: integer;
begin
  repeat
    readln(s);
    val(s, v, code);
    if code <> 0 then
      write('Ошибка! Введите число: ');
  until code = 0;
end;

procedure CreateList(var First, Last: PNode; var Total: integer);
begin
  First := nil;
  Last := nil;
  Total := 0;
end;

procedure AddEnd(NewValue: longint; var First, Last: PNode; var Total: integer);
var
  NewNode: PNode;
begin
  new(NewNode);
  NewNode^.Value := NewValue;
  NewNode^.NextNode := nil;
  NewNode^.PrevNode := Last;

  if Last <> nil then
    Last^.NextNode := NewNode
  else
    First := NewNode;

  Last := NewNode;
  inc(Total);
end;

procedure AddBegin(NewValue: longint; var First, Last: PNode; var Total: integer);
var
  NewNode: PNode;
begin
  new(NewNode);
  NewNode^.Value := NewValue;
  NewNode^.PrevNode := nil;
  NewNode^.NextNode := First;

  if First <> nil then
    First^.PrevNode := NewNode
  else
    Last := NewNode;

  First := NewNode;
  inc(Total);
end;

procedure InsertAt(Position: integer; NewValue: longint; var First, Last: PNode; var Total: integer);
var
  NewNode, Current: PNode;
  i: integer;
begin
  if Position <= 0 then
  begin
    AddBegin(NewValue, First, Last, Total);
    exit;
  end;

  if Position >= Total then
  begin
    AddEnd(NewValue, First, Last, Total);
    exit;
  end;

  Current := First;
  for i := 0 to Position - 1 do
    Current := Current^.NextNode;

  new(NewNode);
  NewNode^.Value := NewValue;
  NewNode^.NextNode := Current;
  NewNode^.PrevNode := Current^.PrevNode;

  if Current^.PrevNode <> nil then
    Current^.PrevNode^.NextNode := NewNode;
  Current^.PrevNode := NewNode;

  inc(Total);
end;

procedure DeleteAt(Position: integer; var First, Last: PNode; var Total: integer);
var
  Current: PNode;
  i: integer;
begin
  if (First = nil) or (Position < 0) or (Position >= Total) then
  begin
    writeln('Неверная позиция или список пуст.');
    exit;
  end;

  Current := First;
  for i := 1 to Position do
    Current := Current^.NextNode;

  if Current^.PrevNode <> nil then
    Current^.PrevNode^.NextNode := Current^.NextNode
  else
    First := Current^.NextNode;

  if Current^.NextNode <> nil then
    Current^.NextNode^.PrevNode := Current^.PrevNode
  else
    Last := Current^.PrevNode;

  dispose(Current);
  dec(Total);
end;

procedure InsertElements(ToBegin: boolean; var First, Last: PNode; var Total: integer);
var
  count, i: integer;
  val1: longint;
  s: string;
  code: integer;
  arr: array of longint;
begin
  write('Сколько элементов хотите добавить? (0 - отмена) ');
  
  repeat
    readln(s);
    val(s, val1, code);
    
    if code <> 0 then
      write('Ошибка! Введите число: ')
    else if val1 < 0 then
      write('Ошибка! Количество не может быть отрицательным. Введите еще раз: ');
  until (code = 0) and (val1 >= 0);

  if val1 = 0 then
  begin
    writeln('Вы отменили ввод. Нажмите любую клавишу для возврата в меню...');
    readkey;
    exit;
  end;

  count := val1;
  
  SetLength(arr, count);
  
  writeln('Введите ', count, ' чисел (каждое с новой строки):');
  for i := 0 to count - 1 do
  begin
    write(i + 1, '-е число: ');
    SafeReadValue(arr[i]);
  end;

  if ToBegin then
  begin
    for i := count - 1 downto 0 do
      AddBegin(arr[i], First, Last, Total);
  end
  else
  begin
    for i := 0 to count - 1 do
      AddEnd(arr[i], First, Last, Total);
  end;
  
  writeln('Успешно добавлено ', count, ' элементов.');
end;

procedure DeleteValue(TargetValue: longint; var First, Last: PNode; var Total: integer);
var
  Current: PNode;
begin
  if First = nil then
  begin
    writeln('Список пуст. Удалять нечего.');
    exit;
  end;

  Current := First;
  while (Current <> nil) and (Current^.Value <> TargetValue) do
    Current := Current^.NextNode;

  if Current = nil then
  begin
    writeln('Элемента с таким значением в списке нет.');
    exit;
  end;

  if Current^.PrevNode <> nil then
    Current^.PrevNode^.NextNode := Current^.NextNode
  else
    First := Current^.NextNode;

  if Current^.NextNode <> nil then
    Current^.NextNode^.PrevNode := Current^.PrevNode
  else
    Last := Current^.PrevNode;

  dispose(Current);
  dec(Total);
  writeln('Элемент со значением ', TargetValue, ' удален.');
end;

procedure ShowList(First: PNode; Total: integer);
var
  Current: PNode;
begin
  if First = nil then
  begin
    writeln('Список пуст.');
    exit;
  end;

  Current := First;
  write('Список (', Total, ' эл.): ');
  while Current <> nil do
  begin
    write(Current^.Value, ' ');
    Current := Current^.NextNode;
  end;
  writeln;
end;

procedure ClearList(var First, Last: PNode; var Total: integer);
var
  Current, NextNode1: PNode;
begin
  Current := First;
  while Current <> nil do
  begin
    NextNode1 := Current^.NextNode;
    dispose(Current);
    Current := NextNode1;
  end;
  First := nil;
  Last := nil;
  Total := 0;
  writeln('Список очищен, память освобождена.');
end;

function GetAt(Position: integer; First: PNode): longint;
var
  Current: PNode;
  i: integer;
begin
  Current := First;
  for i := 1 to Position do
    Current := Current^.NextNode;
  GetAt := Current^.Value;
end;

procedure ReverseList(var First, Last: PNode; var Total: integer);
var
  N, i: integer;
  Val1, Val2: longint;
begin
  if (First = nil) or (First = Last) then
  begin
    writeln('Список пуст или содержит 1 элемент. Реверс не нужен.');
    exit;
  end;

  N := Total;
  for i := 1 to N div 2 do
  begin
    Val1 := GetAt(i - 1, First);
    Val2 := GetAt(N - i, First);

    DeleteAt(N - i, First, Last, Total);
    InsertAt(i - 1, Val2, First, Last, Total);

    DeleteAt(i, First, Last, Total);
    InsertAt(N - i, Val1, First, Last, Total);
  end;

  writeln('Список перевернут.');
end;

procedure Menu(var First, Last: PNode; var Total: integer);
var
  choice: integer;
  key: char;
  UserValue: longint;
  Position: integer;
begin
  choice := 1;
  repeat
    clrscr;
    gotoxy(1, 1);
   
    writeln('----------- МЕНЮ -----------');
    writeln;

    if choice = 1 then begin textcolor(black); textbackground(white); end else begin textcolor(white); textbackground(black); end;
    writeln('1. Массовый ввод элементов');
    
    if choice = 2 then begin textcolor(black); textbackground(white); end else begin textcolor(white); textbackground(black); end;
    writeln('2. Добавить элемент(ы) в начало');
    
    if choice = 3 then begin textcolor(black); textbackground(white); end else begin textcolor(white); textbackground(black); end;
    writeln('3. Добавить элемент(ы) в конец');
    
    if choice = 4 then begin textcolor(black); textbackground(white); end else begin textcolor(white); textbackground(black); end;
    writeln('4. Удалить элемент по значению');
    
    if choice = 5 then begin textcolor(black); textbackground(white); end else begin textcolor(white); textbackground(black); end;
    writeln('5. Вывести список на экран');
    
    if choice = 6 then begin textcolor(black); textbackground(white); end else begin textcolor(white); textbackground(black); end;
    writeln('6. Очистить список');
    
    if choice = 7 then begin textcolor(black); textbackground(white); end else begin textcolor(white); textbackground(black); end;
    writeln('7. Реверс списка');
    
    if choice = 8 then begin textcolor(black); textbackground(white); end else begin textcolor(white); textbackground(black); end;
    writeln('8. Вставка по позиции');
    
    if choice = 9 then begin textcolor(black); textbackground(white); end else begin textcolor(white); textbackground(black); end;
    writeln('9. Удаление по позиции');
    
    if choice = 10 then begin textcolor(black); textbackground(white); end else begin textcolor(white); textbackground(black); end;
    writeln('10. Выход');
    
    textcolor(white); 
    textbackground(black);

    writeln;
    write('Выберите действие (стрелки + Enter): ');

    key := readkey;
    if key = #0 then
    begin
      key := readkey;
      case key of
        #72: if choice > 1 then dec(choice) else choice := 10;
        #80: if choice < 10 then inc(choice) else choice := 1;
      end;
    end
    else if key = #13 then
    begin
      clrscr;
      case choice of
        1: InsertElements(false, First, Last, Total);
        2: InsertElements(true, First, Last, Total);
        3: InsertElements(false, First, Last, Total);
        4: begin write('Введите число для удаления: '); SafeReadValue(UserValue); DeleteValue(UserValue, First, Last, Total); end;
        5: ShowList(First, Total);
        6: ClearList(First, Last, Total);
        7: ReverseList(First, Last, Total);
        8: begin
             write('Введите позицию (0 - в начало, Total - в конец): ');
             SafeReadValue(UserValue);
             Position := UserValue;
             write('Введите значение: ');
             SafeReadValue(UserValue);
             InsertAt(Position, UserValue, First, Last, Total);
           end;
        9: begin
             write('Введите позицию для удаления: ');
             SafeReadValue(UserValue);
             DeleteAt(UserValue, First, Last, Total);
           end;
        10: begin 
             ClearList(First, Last, Total); 
             writeln('Выход из программы...'); 
           end;
      end;
      
      if choice <> 10 then
      begin
        writeln;
        writeln('Нажмите любую клавишу для возврата в меню...');
        readkey;
      end;
    end;
  until (key = #13) and (choice = 10);
end;

var
  First, Last: PNode;
  Total: integer;

begin
  CreateList(First, Last, Total);
  Menu(First, Last, Total);
end.