unit Day01;

interface

procedure Parts1and2;

implementation

uses
  Tools, System.SysUtils, System.Generics.Collections;

procedure Parts1and2;
begin
  var Input := ReadInput('01');

  var Occurences := TOrderedDictionary<Integer, Integer>.Create;

  for var Idx := 0 to High(Input) do
  begin
    var Number := Input[Idx].ToInteger;
    if not Occurences.TryAdd(Number, 1) then
      Occurences[Number] := Occurences[Number] + 1;
  end;

  Occurences.SortByValues;

  var Sorted := Occurences.Keys.ToArray;
  var H := High(Sorted);

  WriteLn('Day01Part1: ', Sorted[H] * Sorted[H - 1] * Sorted[H - 2]);
  WriteLn('Day01Part2: ', Sorted[0] * Sorted[1] * Sorted[2]);

  Occurences.Free;
end;

end.

