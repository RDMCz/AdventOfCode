unit Day05;

interface

procedure Part1;
procedure Part2;

implementation

uses
  Tools, System.StrUtils, System.Generics.Collections, System.SysUtils;

function ToOctal(Value: Integer): Integer;
begin
  var ResultStr := '';
  repeat
    ResultStr := (Value mod 8).ToString + ResultStr;
    Value := Value div 8;
  until Value = 0;
  Result := StrToInt(ResultStr);
end;

function Button(const BtnStr: string; Value: Integer): Integer;
begin
  if BtnStr.Chars[2] = ']' then // [A]
    Result := Value * 10 + StrToInt(BtnStr.Chars[1])
  else if BtnStr.Chars[1] = '*' then // [*A]
    Result := Value * StrToInt(BtnStr.Chars[2])
  else if BtnStr.Chars[1] = '/' then // [/A]
    Result := Value div StrToInt(BtnStr.Chars[2])
  else if BtnStr.Chars[2] = '-' then // [A->B]
    Result := StrToInt(ReplaceStr(Value.ToString, BtnStr.Chars[1], BtnStr.Chars[4]))
  else if BtnStr.Chars[1] = 'o' then // [oct]
    Result := ToOctal(Value)
  else // [bksp]
    Result := Value div 10;
end;

procedure Part1;
begin
  var Input := SplitString(ReadInput('05')[0], ' ');
  var MaxBtnIdx := High(Input);
  var NumSet := THashSet<Integer>.Create;

  NumSet.Add(0); // Zero button presses

  for var ButtonIdx1 := 0 to MaxBtnIdx do // One button presses
  begin
    NumSet.Add(Button(Input[ButtonIdx1], 0));

    for var ButtonIdx2 := 0 to MaxBtnIdx do // Two button presses
    begin
      NumSet.Add(Button(Input[ButtonIdx2], Button(Input[ButtonIdx1], 0)));

      for var ButtonIdx3 := 0 to MaxBtnIdx do // Three button presses
        NumSet.Add(Button(Input[ButtonIdx3], Button(Input[ButtonIdx2], Button(Input[ButtonIdx1], 0))));
    end;
  end;

  var Result := 0;
  for var Number in NumSet do
    Result := Result + Number;

  WriteLn('Day05Part1: ', Result);

  NumSet.Free;
end;

procedure Part2;
var
  Input    : TArray<string>;
  MaxBtnIdx: Integer;
  NumSet   : THashSet<Integer>;
  {--- --- --- --- --- --- --- --- --- --- --- --- ---}
  procedure Seek(Value: Integer);
  begin
    if NumSet.Contains(Value) or (Value > 9999) then
      Exit;

    NumSet.Add(Value);

    for var ButtonIdx := 0 to MaxBtnIdx do
      Seek(Button(Input[ButtonIdx], Value));
  end;
  {--- --- --- --- --- --- --- --- --- --- --- --- ---}
begin
  Input := SplitString(ReadInput('05')[0], ' ');
  MaxBtnIdx := High(Input);
  NumSet := THashSet<Integer>.Create;

  Seek(0);

  var Result := 0;
  for var Number in NumSet do
    Result := Result + Number;

  WriteLn('Day05Part2: ', Result);

  NumSet.Free;
end;

end.

