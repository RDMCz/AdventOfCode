program aoc2026;

{$APPTYPE CONSOLE}

{$R *.res}

uses
  System.Diagnostics,
  System.SysUtils,
  Tools in 'Units\Tools.pas',
  Day01 in 'Units\Day01.pas',
  Day02 in 'Units\Day02.pas',
  Day03 in 'Units\Day03.pas',
  Day04 in 'Units\Day04.pas',
  Day05 in 'Units\Day05.pas',
  Day06 in 'Units\Day06.pas',
  Day07 in 'Units\Day07.pas',
  Day08 in 'Units\Day08.pas',
  Day09 in 'Units\Day09.pas',
  Day10 in 'Units\Day10.pas',
  Day11 in 'Units\Day11.pas';

var
  Stopwatch: TStopwatch;

begin
  try
    Stopwatch := TStopwatch.StartNew;
    Stopwatch.Start;

    Day01.Parts1and2;
    WriteLn;

    Day02.Part1;
    Day02.Part2;
    WriteLn;

    Day03.Part1;
    Day03.Part2;
    WriteLn;

    Day04.Part1;
    Day04.Part2;
    WriteLn;

    Day05.Part1;
    Day05.Part2;
    WriteLn;

    Day06.Part1;
    Day06.Part2;
    WriteLn;

    Day07.Part1;
    WriteLn;

    Day08.Part1;
    WriteLn;

    Day09.Part1;
    WriteLn;

    Day10.Part1;
    WriteLn;

    Day11.Part1;

    Stopwatch.Stop;

    WriteLn(sLineBreak, 'Elapsed ', Stopwatch.Elapsed.ToString);

  except
    on E: Exception do
      Writeln(E.ClassName, ': ', E.Message);
  end;

  ReadLn;
end.

