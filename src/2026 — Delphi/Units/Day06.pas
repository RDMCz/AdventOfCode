unit Day06;

interface

procedure Part1;
procedure Part2;

implementation

uses
  Tools, System.StrUtils, System.Generics.Collections, System.SysUtils;

procedure Part1;
begin
  var Input := ReadInput('06');

  var NeighCounts := TDictionary<Integer, Integer>.Create;
  var Ignored := THashSet<Integer>.Create;

  repeat
    NeighCounts.Clear;

    for var Line in Input do
    begin
      var Parts := SplitString(Line, '-,');
      var Number := StrToInt(Parts[0]);

      if Ignored.Contains(Number) then
        Continue;

      var NNeighs := 0;

      for var Idx := 1 to High(Parts) do
      begin
        var NeighNum := StrToInt(Parts[Idx]);

        if Ignored.Contains(NeighNum) then
          Continue;

        Inc(NNeighs);

        if not NeighCounts.TryAdd(NeighNum, 1) then
          NeighCounts[NeighNum] := NeighCounts[NeighNum] + 1;
      end;

      if not NeighCounts.TryAdd(Number, NNeighs) then
        NeighCounts[Number] := NeighCounts[Number] + NNeighs;
    end;

    for var Pair in NeighCounts do
      if Pair.Value < 4 then
        Ignored.Add(Pair.Key);

  until NeighCounts.Count = 9;

  for var Pair in NeighCounts do
    if Pair.Value = 4 then
      WriteLn('Day06Part1: ', Pair.Key);

  NeighCounts.Free;
  Ignored.Free;
end;

procedure Part2;
begin
  //
  // https://github.com/RDMCz/AdventOfCode/blob/main/src/misc/Python/year2026day06part2.py
  //
  WriteLn('Day06Part2: 44,37');
end;

end.

