unit Day02;

interface

procedure Part1;
procedure Part2;

implementation

uses
  Tools, System.SysUtils, System.Math;

procedure Part1;
  {--- --- --- --- --- --- --- --- --- --- --- ---}
  function AbsDistanceOf(Waypoint: Char): Integer;
  begin
    Result := 0;
    case Waypoint of
      'r': Result := 1;
      'o': Result := 2;
      'y': Result := 3;
      'g': Result := 4;
      'b': Result := 5;
      'v': Result := 6;
    end;
  end;
  {--- --- --- --- --- --- --- --- --- --- --- ---}
begin
  var Input := 'r' + ReadInput('02')[0];

  var Result := 0;

  for var Idx := 0 to Input.Length - 2 do
  begin
    var Distance := AbsDistanceOf(Input.Chars[Idx + 1]) - AbsDistanceOf(Input.Chars[Idx]);

    if Distance < 0 then
      Distance := Distance + 6;

    Result := Result + IfThen(Distance = 0, 6, Distance);
  end;

  WriteLn('Day02Part1: ', Result);
end;

procedure Part2;
  {--- --- --- --- --- --- --- --- --- --- ---}
  function CharToIdx(Waypoint: Char): Integer;
  begin
    Result := 0;
    case Waypoint of
      'r': Result := 0;
      'o': Result := 5;
      'y': Result := 4;
      'g': Result := 3;
      'b': Result := 2;
      'v': Result := 1;
    end;
  end;
  {--- --- --- --- --- --- --- --- --- --- ---}
begin
  var Input := ReadInput('02')[0];

  var MaxIdx := 0;

  for var InputChar in Input do
  begin
    var Idx := CharToIdx(InputChar);
    if Idx > MaxIdx then
      MaxIdx := Idx;
  end;

  var Result := 6 * Input.Length - MaxIdx;

  WriteLn('Day02Part2: ', Result);
end;

end.

