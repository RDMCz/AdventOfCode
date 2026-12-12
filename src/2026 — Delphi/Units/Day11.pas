unit Day11;

interface

procedure Part1;

implementation

uses
  Tools, System.StrUtils, System.SysUtils;

procedure Part1;
begin
  var Input := ReadInput('11');

  var Acc := Int64(2026);

  for var Line in Input do
  begin
    var Parts := SplitString(Line, ' ');

    if Length(Parts) = 9 then
    begin
      var VY := StrToInt64(Parts[8]);
      if ((Parts[7] = '<') and not (Acc < VY)) or ((Parts[7] = '>') and not (Acc > VY)) then
        Continue;
    end;

    if Parts[3] = '+' then
      Acc := Acc + StrToInt64(Parts[4])
    else
      Acc := StrToInt64(Parts[2]) - Acc;
  end;

  WriteLn('Day11Part1: ', Acc);
end;

end.

