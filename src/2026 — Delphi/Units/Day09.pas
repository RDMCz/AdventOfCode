unit Day09;

interface

procedure Part1;

implementation

uses
  Tools, System.SysUtils;

procedure Part1;
var
  Input    : TArray<string>;
  MaxWidth : Integer;
  MaxHeight: Integer;
  {--- --- --- --- --- --- --- --- --- --- --- --- --- --- --- ---}
  function At(Y, X: Integer): Char;
  begin
    if (Y < 0) or (Y > MaxHeight) or (X < 0) or (X > MaxWidth) then
      Exit('#');
    Result := Input[Y].Chars[X];
  end;
  {--- --- --- --- --- --- --- --- --- --- --- --- --- --- --- ---}
  function Deduce(Y, X: Integer): Boolean;
  begin
    Result := False;

    var Up := At(Y - 1, X);
    var Right := At(Y, X + 1);
    var Down := At(Y + 1, X);
    var Left := At(Y, X - 1);

    var UpBlocked := CharInSet(Up, ['#', 'J', 'L', '-']);
    var RightBlocked := CharInSet(Right, ['#', 'F', 'L', '|']);
    var DownBlocked := CharInSet(Down, ['#', '7', 'F', '-']);
    var LeftBlocked := CharInSet(Left, ['#', '7', 'J', '|']);

    if UpBlocked then
    begin
      if RightBlocked then
      begin
        Input[Y][X + 1] := '7';
        Exit(True);
      end
      else if DownBlocked then
      begin
        Input[Y][X + 1] := '-';
        Exit(True);
      end
      else if LeftBlocked then
      begin
        Input[Y][X + 1] := 'F';
        Exit(True);
      end
    end
    else if RightBlocked then
    begin
      if DownBlocked then
      begin
        Input[Y][X + 1] := 'J';
        Exit(True);
      end
      else if LeftBlocked then
      begin
        Input[Y][X + 1] := '|';
        Exit(True);
      end
    end
    else if DownBlocked and LeftBlocked then
    begin
      Input[Y][X + 1] := 'L';
      Exit(True);
    end;

    var UpPath := CharInSet(Up, ['7', 'F', '|']);
    var RightPath := CharInSet(Right, ['7', 'J', '-']);
    var DownPath := CharInSet(Down, ['J', 'L', '|']);
    var LeftPath := CharInSet(Left, ['F', 'L', '-']);

    if UpPath then
    begin
      if RightPath then
      begin
        Input[Y][X + 1] := 'L';
        Exit(True);
      end
      else if DownPath then
      begin
        Input[Y][X + 1] := '|';
        Exit(True);
      end
      else if LeftPath then
      begin
        Input[Y][X + 1] := 'J';
        Exit(True);
      end
    end
    else if RightPath then
    begin
      if DownPath then
      begin
        Input[Y][X + 1] := 'F';
        Exit(True);
      end
      else if LeftPath then
      begin
        Input[Y][X + 1] := '-';
        Exit(True);
      end
    end
    else if DownPath and LeftPath then
    begin
      Input[Y][X + 1] := '7';
      Exit(True);
    end;
  end;
  {--- --- --- --- --- --- --- --- --- --- --- --- --- --- --- ---}
  function Price(Y, X: Integer): Integer;
  begin
    case Input[Y].Chars[X] of
      '|': Result := 2;
      '-': Result := 3;
      'F': Result := 5;
      '7': Result := 7;
      'L': Result := 11;
      'J': Result := 13;
    else
      Exit(0);
    end;
    Result := Result * (1 + Y + X * 1000);
  end;
  {--- --- --- --- --- --- --- --- --- --- --- --- --- --- --- ---}
begin
  Input := ReadInput('09');

  MaxWidth := Input[0].Length - 1;
  MaxHeight := High(Input);

  var Anything : Boolean;

  repeat
    Anything := False;
    for var Y := 0 to MaxHeight do
      for var X := 0 to MaxWidth do
        if (At(Y, X) = '.') and Deduce(Y, X) then
          Anything := True;
  until not Anything;

  var Result := Int64(0);

  for var Y := 0 to MaxHeight do
      for var X := 0 to MaxWidth do
        Result := Result + Price(Y, X);

  WriteLn('Day09Part1: ', Result);
end;

end.

