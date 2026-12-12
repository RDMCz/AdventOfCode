unit Tools;

interface

uses
  System.Generics.Collections;

function ReadInput(ID: string): TArray<string>;

type
  CollectionTools = class
    class procedure Print<T>(const Items: array of T; NewLines: Boolean = False); overload;
    class procedure Print<K, V>(const Dict: TEnumerable<TPair<K,V>>); overload;
    class procedure Print<T>(const HSet: THashSet<T>); overload;
  end;

implementation

uses
  IOUtils, System.Rtti, System.StrUtils;

function ReadInput(ID: string): TArray<string>;
begin
  Result := TFile.ReadAllLines('..\..\Inputs\day' + ID + '.txt');
end;


class procedure CollectionTools.Print<K, V>(const Dict: TEnumerable<TPair<K,V>>);
begin
  WriteLn('{');

  for var Pair in Dict do
    WriteLn('  ', TValue.From<K>(Pair.Key).ToString, ' : ', TValue.From<V>(Pair.Value).ToString);

  WriteLn('}');
end;

class procedure CollectionTools.Print<T>(const Items: array of T; NewLines: Boolean);
begin
  Write(IfThen(NewLines, sLineBreak, '['));

  for var I := Low(Items) to High(Items) do
  begin
    Write(TValue.From<T>(Items[I]).ToString);
    if I <> High(Items) then
      Write(IfThen(NewLines, sLineBreak, ', '));
  end;

  WriteLn(IfThen(NewLines, sLineBreak, ']'));
end;

class procedure CollectionTools.Print<T>(const HSet: THashSet<T>);
begin
  Write('{ ');

  var IsFirst := True;
  for var Item in HSet do
  begin
    if IsFirst then
      IsFirst := False
    else
      Write(', ');

    Write(TValue.From<T>(Item).ToString);
  end;

  WriteLn(' }')
end;

end.

