unit Day10;

interface

procedure Part1;

implementation

uses
  Tools, System.Generics.Collections, System.SysUtils;

procedure Part1;
type
  Tyx = record
    Y: Integer;
    X: Integer;
  end;
var
  Input  : TArray<string>;
  Temps  : TDictionary<Tyx, Integer>;
  Stables: TDictionary<Tyx, Integer>;
  {--- --- --- --- --- --- --- --- --- --- --- --- --- --- ---}
  function TyxCreate(Y, X: Integer): Tyx;
  begin
    Result.Y := Y;
    Result.X := X;
  end;
  {--- --- --- --- --- --- --- --- --- --- --- --- --- --- ---}
  function NotWall(const YX: Tyx): Boolean;
  begin
    Result := Input[YX.Y].Chars[YX.X] <> '#';
  end;
  {--- --- --- --- --- --- --- --- --- --- --- --- --- --- ---}
  procedure NeighborJob(const Neigh: Tyx; Price: Integer);
  begin
    Inc(Price);

    if NotWall(Neigh) and (not Stables.ContainsKey(Neigh)) then
      if not Temps.TryAdd(Neigh, Price) then
        if Price < Temps[Neigh] then
          Temps[Neigh] := Price;
  end;
  {--- --- --- --- --- --- --- --- --- --- --- --- --- --- ---}
begin
  Input := ReadInput('10');

  // Find all of the robot's starting points
  var RobotStarts := TList<Tyx>.Create;

  var LineN := 0;
  for var Line in Input do
  begin
    if Line.Contains('@') then
    begin
      var Idx := -1;
      repeat
        Idx := Line.IndexOf('@', Idx + 1);
        if Idx > -1 then
          RobotStarts.Add(TyxCreate(LineN, Idx));
      until Idx = -1;
    end;
    Inc(LineN);
  end;

  // Find shortest path for each robot
  Temps := TDictionary<Tyx, Integer>.Create;
  Stables := TDictionary<Tyx, Integer>.Create;
  var Results := TDictionary<Integer, Integer>.Create;

  for var RobotStart in RobotStarts do
  begin
    Temps.Clear;
    Temps.Add(RobotStart, 0);
    Stables.Clear;

    while True do
    begin
      // Find the cheapest temporary node
      var CheapestTemp: Tyx;
      var CheapestTempPrice := MaxInt;

      for var Pair in Temps do
        if Pair.Value < CheapestTempPrice then
        begin
          CheapestTempPrice := Pair.Value;
          CheapestTemp := Pair.Key;
        end;

      var Y := CheapestTemp.Y;
      var X := CheapestTemp.X;

      // Are we finished?
      if Input[Y].Chars[X] = 'S' then
      begin
        if not Results.TryAdd(RobotStart.Y, CheapestTempPrice) then
          Results[RobotStart.Y] := Results[RobotStart.Y] + CheapestTempPrice;
        Break;
      end;

      // Mark it as stable
      Temps.Remove(CheapestTemp);
      Stables.Add(CheapestTemp, CheapestTempPrice);

      // Examine its temp neighbours
      NeighborJob(TyxCreate(Y - 1, X), CheapestTempPrice);
      NeighborJob(TyxCreate(Y, X + 1), CheapestTempPrice);
      NeighborJob(TyxCreate(Y + 1, X), CheapestTempPrice);
      NeighborJob(TyxCreate(Y, X - 1), CheapestTempPrice);
    end;
  end;

  var Result := Int64(1);

  for var Pair in Results do
    Result := Result * Pair.Value;

  WriteLn('Day10Part1: ', Result);

  RobotStarts.Free;
  Temps.Free;
  Stables.Free;
  Results.Free;
end;

end.

