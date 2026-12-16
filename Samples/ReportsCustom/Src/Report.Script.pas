unit Report.Script;

interface

uses
  System.SysUtils,
  System.Classes,
  Data.DB,
  Vcl.ScripterInit,
  atScript,
  atScripter,
  ap_DB,
  Report.Engine;

type
  TReportScript = class
  private
    FScripter: TatScripter;
    FOrders: TDataSet;
    FReport: TReportEngine;
    FGenerate: Boolean;
    function Calculate(const AName: string): Variant;
    procedure SetReportMode(AMachine: TatVirtualMachine);
    procedure SetTitle(AMachine: TatVirtualMachine);
    procedure AddColumn(AMachine: TatVirtualMachine);
    procedure AddCalculatedColumn(AMachine: TatVirtualMachine);
    procedure GroupBy(AMachine: TatVirtualMachine);
    procedure OrderBy(AMachine: TatVirtualMachine);
    procedure AddSummary(AMachine: TatVirtualMachine);
    procedure GenerateReport(AMachine: TatVirtualMachine);
    procedure AddCell(AMachine: TatVirtualMachine);
    procedure EndRow(AMachine: TatVirtualMachine);
  public
    constructor Create(AScripter: TatScripter; AOrders: TDataSet);
    function Run(ASource: TStrings): string;
  end;

implementation

constructor TReportScript.Create(AScripter: TatScripter; AOrders: TDataSet);
begin
  inherited Create;
  FScripter := AScripter;
  FOrders := AOrders;
  FScripter.CurrentScript := FScripter.AddScript(slPascal);
  FScripter.AddLibrary(TatDBLibrary);
  FScripter.AddObject('Orders', FOrders);
  FScripter.DefineMethod('SetReportMode', 1, tkNone, nil, Self.SetReportMode);
  FScripter.DefineMethod('SetTitle', 1, tkNone, nil, Self.SetTitle);
  FScripter.DefineMethod('AddColumn', 2, tkNone, nil, Self.AddColumn);
  FScripter.DefineMethod('AddCalculatedColumn', 2, tkNone, nil, Self.AddCalculatedColumn);
  FScripter.DefineMethod('GroupBy', 1, tkNone, nil, Self.GroupBy);
  FScripter.DefineMethod('OrderBy', 2, tkNone, nil, Self.OrderBy);
  FScripter.DefineMethod('AddSummary', 3, tkNone, nil, Self.AddSummary);
  FScripter.DefineMethod('GenerateReport', 0, tkNone, nil, Self.GenerateReport);
  FScripter.DefineMethod('AddCell', 1, tkNone, nil, Self.AddCell);
  FScripter.DefineMethod('EndRow', 0, tkNone, nil, Self.EndRow);
end;

function TReportScript.Run(ASource: TStrings): string;
begin
  FOrders.First;
  FGenerate := False;
  FReport := TReportEngine.Create(FOrders);
  try
    FScripter.SourceCode := ASource;
    FScripter.Compile;
    FScripter.Execute;
    // Run callbacks only after the main script has returned.
    if FGenerate then
      FReport.Generate(Self.Calculate);
    Result := FReport.OutputText;
  finally
    FreeAndNil(FReport);
  end;
end;

function TReportScript.Calculate(const AName: string): Variant;
begin
  Result := FScripter.ExecuteSubroutineAsVariant(AName);
end;

procedure TReportScript.SetReportMode(AMachine: TatVirtualMachine);
begin
  FReport.Mode := AMachine.GetInputArgAsString(0);
end;

procedure TReportScript.SetTitle(AMachine: TatVirtualMachine);
begin
  FReport.Title := AMachine.GetInputArgAsString(0);
end;

procedure TReportScript.AddColumn(AMachine: TatVirtualMachine);
begin
  FReport.AddColumn(AMachine.GetInputArgAsString(0), AMachine.GetInputArgAsString(1), False);
end;

procedure TReportScript.AddCalculatedColumn(AMachine: TatVirtualMachine);
begin
  FReport.AddColumn(AMachine.GetInputArgAsString(0), AMachine.GetInputArgAsString(1), True);
end;

procedure TReportScript.GroupBy(AMachine: TatVirtualMachine);
begin
  FReport.GroupBy(AMachine.GetInputArgAsString(0));
end;

procedure TReportScript.OrderBy(AMachine: TatVirtualMachine);
begin
  FReport.OrderBy(AMachine.GetInputArgAsString(0), AMachine.GetInputArgAsString(1));
end;

procedure TReportScript.AddSummary(AMachine: TatVirtualMachine);
begin
  FReport.AddSummary(AMachine.GetInputArgAsString(0), AMachine.GetInputArgAsString(1),
    AMachine.GetInputArgAsString(2));
end;

procedure TReportScript.GenerateReport(AMachine: TatVirtualMachine);
begin
  FGenerate := True;
end;

procedure TReportScript.AddCell(AMachine: TatVirtualMachine);
begin
  FReport.AddCell(AMachine.GetInputArgAsVariant(0));
end;

procedure TReportScript.EndRow(AMachine: TatVirtualMachine);
begin
  FReport.EndRow;
end;

end.
