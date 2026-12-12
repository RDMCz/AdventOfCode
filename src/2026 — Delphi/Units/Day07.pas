unit Day07;

interface

procedure Part1;

implementation

uses
  Tools, System.StrUtils, System.Generics.Collections, System.SysUtils;

procedure Part1;
const
  ShovelKey = 'SHOVEL';
begin
  var Input := ReadInput('07');

  var Xs := TDictionary<string, Integer>.Create;
  var Ys := TDictionary<string, Integer>.Create;

  repeat
    for var Line in Input do
    begin
      var Parts := SplitString(Line, ' ');
      var NParts := Length(Parts);
      var Name := Parts[0];

      if not Xs.ContainsKey(Name) then
        if NParts = 4 then
        begin
          var Coors := SplitString(Parts[3], ',');
          Xs.Add(Name, StrToInt(Coors[0]));
          Ys.Add(Name, StrToInt(Coors[1]));
        end
        else if (NParts = 5) and Xs.ContainsKey(Parts[4]) then
        begin
          var Coors := SplitString(Parts[2], ',');
          Xs.Add(Name, Xs[Parts[4]] + StrToInt(Coors[0]));
          Ys.Add(Name, Ys[Parts[4]] + StrToInt(Coors[1]));
        end
        else if (NParts = 6) and Xs.ContainsKey(Parts[3]) and Xs.ContainsKey(Parts[5]) then
        begin
          Xs.Add(Name, (Xs[Parts[3]] + Xs[Parts[5]]) div 2);
          Ys.Add(Name, (Ys[Parts[3]] + Ys[Parts[5]]) div 2);
        end;
    end;
  until Xs.ContainsKey(ShovelKey);

  WriteLn('Day07Part1: ', Xs[ShovelKey], ',', Ys[ShovelKey]);

  Xs.Free;
  Ys.Free;
end;

end.

