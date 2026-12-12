unit Day04;

interface

procedure Part1;
procedure Part2;

implementation

uses
  Tools, System.SysUtils, System.Generics.Collections;

function Check(const Code: string; Len: Integer): Boolean;
begin
  Result := True;
  var CharSet := THashSet<Char>.Create;
  try
    for var Start := 0 to Len - 1 do
    begin
      var Index := Start;
      CharSet.Clear;
      while Index < Length(Code) do
      begin
        CharSet.Add(Code.Chars[Index]);
        Index := Index + Len;
      end;
      if not ((CharSet.Count = 1) or ((CharSet.Count = 2) and (CharSet.Contains('?')))) then
        Exit(False);
    end;
  finally
    CharSet.Free;
  end;
end;

procedure Part1;
begin
  var Input := ReadInput('04');

  var Result := 0;

  for var Code in Input do
  begin
    var Subresult := 0;

    repeat
      Inc(Subresult);
    until Check(Code, Subresult);

    Result := Result + Subresult;
  end;

  WriteLn('Day04Part1: ', Result);
end;

procedure Part2;
begin
  var Input := ReadInput('04');

  var Code := '';
  for var Subcode in Input do
    Code := Code + Subcode;

  var Result := 0;

  repeat
    Inc(Result);
  until Check(Code, Result);

  WriteLn('Day04Part2: ', Result);
end;

end.

