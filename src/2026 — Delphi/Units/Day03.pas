unit Day03;

interface

procedure Part1;
procedure Part2;

implementation

uses
  Tools, System.SysUtils;

procedure Part1;
var
  Input    : TArray<string>;
  MaxHeight: Integer;
  {--- --- --- --- --- --- --- --- ---}
  function At(Y, X: Integer): Boolean;
  begin
    if Y > MaxHeight then
      Exit(False);
    Result := Input[Y].Chars[X] = '#';
  end;
  {--- --- --- --- --- --- --- --- ---}
begin
  Input := ReadInput('03');

  var MaxWidth := Input[0].Length - 1;
  MaxHeight := High(Input);

  var Result := 0;

  for var Yt := 0 to MaxHeight do
    for var Xl := 0 to MaxWidth do
      if At(Yt, Xl) then
        for var Xr := Xl + 1 to MaxWidth do
          if At(Yt, Xr) then
          begin
            var Yb := Yt + (Xr - Xl);
            if At(Yb, Xl) and At(Yb, Xr) then
              Inc(Result);
          end;

  WriteLn('Day03Part1: ', Result);
end;

procedure Part2;
var
  Input    : TArray<string>;
  MaxWidth : Integer;
  MaxHeight: Integer;
  {--- --- --- --- --- --- --- --- --- --- --- --- --- --- --- ---}
  function At(Y, X: Integer): Boolean;
  begin
    if (Y < 0) or (Y > MaxHeight) or (X < 0) or (X > MaxWidth) then
      Exit(False);
    Result := Input[Y].Chars[X] = '#';
  end;
  {--- --- --- --- --- --- --- --- --- --- --- --- --- --- --- ---}
begin
  Input := ReadInput('03');

  MaxWidth := Input[0].Length - 1;
  MaxHeight := High(Input);

  var Result := 0;

  for var TL_Y := 0 to MaxHeight do
    for var TL_X := 0 to MaxWidth do
      if At(TL_Y, TL_X) then
        for var TR_Y := TL_Y to MaxHeight do
          for var TR_X := TL_X + 1 to MaxWidth do
            if At(TR_Y, TR_X) then
            begin
              var DiffX := TR_X - TL_X;
              var DiffY := TR_Y - TL_Y;
              if At(TR_Y + DiffX, TR_X - DiffY) and At(TL_Y + DiffX, TL_X - DiffY) then
                Inc(Result);
            end;

  WriteLn('Day03Part2: ', Result);
end;

end.

