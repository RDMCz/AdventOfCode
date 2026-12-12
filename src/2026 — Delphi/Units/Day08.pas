unit Day08;

interface

procedure Part1;

implementation

uses
  Tools, System.SysUtils;

procedure Part1;
begin
  var Input := ReadInput('08');

  var Seed := Input[0].Substring(6);
  var PassStart := StrToInt(Input[1].Substring(16));
  var PassLen := StrToInt(Input[2].Substring(17));
  var LenGoal := PassStart + PassLen;
  var N := 1;

  repeat
    for var Idx := (2 * N - 1) downto N do
      Seed := Seed + Seed[Idx]; // Not using Chars, so indexing from 1

    Inc(N);
  until Length(Seed) >= LenGoal;

  WriteLn('Day08Part1: ', Seed.Substring(PassStart - 1, PassLen));
end;

end.

