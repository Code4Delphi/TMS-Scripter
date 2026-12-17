unit Main.View;

interface

uses
  Winapi.Windows,
  Winapi.ShellAPI,
  System.SysUtils,
  System.Classes,
  System.IOUtils,
  System.UITypes,
  Data.DB,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  Vcl.Dialogs,
  Vcl.ScripterInit,
  FireDAC.Stan.Intf,
  FireDAC.Stan.Option,
  FireDAC.Stan.Param,
  FireDAC.Stan.Error,
  FireDAC.Stan.Def,
  FireDAC.Stan.ExprFuncs,
  FireDAC.Stan.Pool,
  FireDAC.DatS,
  FireDAC.Phys.Intf,
  FireDAC.DApt.Intf,
  FireDAC.Stan.Async,
  FireDAC.DApt,
  FireDAC.Comp.DataSet,
  FireDAC.Comp.Client,
  FireDAC.UI.Intf,
  FireDAC.VCLUI.Wait,
  FireDAC.Phys,
  FireDAC.Phys.SQLite,
  FireDAC.Phys.SQLiteDef,
  FireDAC.Phys.SQLiteWrapper.Stat,
  atScript,
  atScripter,
  ap_DB,
  ScrMemo,
  ScrMps,
  Report.Engine;

type
  TMainView = class(TForm)
    pnActions: TPanel;
    btnNew: TButton;
    btnOpen: TButton;
    btnSave: TButton;
    btnSaveAs: TButton;
    btnRun: TButton;
    btnExport: TButton;
    btnOpenInExcel: TButton;
    lbFile: TLabel;
    pnContent: TPanel;
    gBoxScript: TGroupBox;
    mmScript: TScrMemo;
    splitterPreview: TSplitter;
    gBoxPreview: TGroupBox;
    memoPreview: TMemo;
    pnStatus: TPanel;
    lbStatus: TLabel;
    Scripter: TatScripter;
    PascalStyler: TScrPascalMemoStyler;
    Connection: TFDConnection;
    SQLiteDriver: TFDPhysSQLiteDriverLink;
    QOrders: TFDQuery;
    OpenDialog1: TOpenDialog;
    SaveDialog1: TSaveDialog;
    SaveDialogCSV: TSaveDialog;
    procedure FormCreate(Sender: TObject);
    procedure btnNewClick(Sender: TObject);
    procedure btnOpenClick(Sender: TObject);
    procedure btnSaveClick(Sender: TObject);
    procedure btnRunClick(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure btnOpenInExcelClick(Sender: TObject);
    procedure mmScriptChange(Sender: TObject);
    procedure ScripterError(Sender: TObject; var Msg: string; Row, Col: Integer; var ShowException: Boolean);
  private
    FFileName: string;
    FCSV: string;
    FReport: TReportEngine;
    FGenerateRequested: Boolean;
    procedure ConfigureScripter;
    function RunScript: string;
    function CalculateColumn(const AName: string): Variant;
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
    procedure LoadScript(const AFileName: string);
    function SaveChanges(ASaveAs: Boolean): Boolean;
    function CSVFileName: string;
    procedure ResetPreview(const AMessage: string);
  end;

var
  MainView: TMainView;

implementation

{$R *.dfm}

procedure TMainView.FormCreate(Sender: TObject);
begin
  var LRootFolder := TPath.GetFullPath(TPath.Combine(ExtractFilePath(ParamStr(0)), '..\..'));
  OpenDialog1.InitialDir := TPath.Combine(LRootFolder, 'Scripts');
  SaveDialog1.InitialDir := OpenDialog1.InitialDir;
  Connection.Params.Database := TPath.Combine(LRootFolder, 'Data\orders.sqlite');
  try
    QOrders.Open;
    Self.ConfigureScripter;
    btnRun.Enabled := True;
    Self.LoadScript(TPath.Combine(OpenDialog1.InitialDir, 'OrdersByCustomer.psc'));
  except
    on E: Exception do
      Self.ResetPreview(E.Message);
  end;
end;

procedure TMainView.ConfigureScripter;
begin
  Scripter.CurrentScript := Scripter.AddScript(slPascal);
  Scripter.AddLibrary(TatDBLibrary);
  Scripter.AddObject('Orders', QOrders);
  Scripter.DefineMethod('SetReportMode', 1, tkNone, nil, Self.SetReportMode);
  Scripter.DefineMethod('SetTitle', 1, tkNone, nil, Self.SetTitle);
  Scripter.DefineMethod('AddColumn', 2, tkNone, nil, Self.AddColumn);
  Scripter.DefineMethod('AddCalculatedColumn', 2, tkNone, nil, Self.AddCalculatedColumn);
  Scripter.DefineMethod('GroupBy', 1, tkNone, nil, Self.GroupBy);
  Scripter.DefineMethod('OrderBy', 2, tkNone, nil, Self.OrderBy);
  Scripter.DefineMethod('AddSummary', 3, tkNone, nil, Self.AddSummary);
  Scripter.DefineMethod('GenerateReport', 0, tkNone, nil, Self.GenerateReport);
  Scripter.DefineMethod('AddCell', 1, tkNone, nil, Self.AddCell);
  Scripter.DefineMethod('EndRow', 0, tkNone, nil, Self.EndRow);
end;

function TMainView.RunScript: string;
begin
  QOrders.First;
  FGenerateRequested := False;
  FReport := TReportEngine.Create(QOrders);
  try
    Scripter.SourceCode := mmScript.Lines;
    Scripter.Compile;
    Scripter.Execute;

    // Calculated columns call back into the script after its main block finishes.
    if FGenerateRequested then
      FReport.Generate(Self.CalculateColumn);
    Result := FReport.OutputText;
  finally
    FreeAndNil(FReport);
  end;
end;

function TMainView.CalculateColumn(const AName: string): Variant;
begin
  Result := Scripter.ExecuteSubroutineAsVariant(AName);
end;

procedure TMainView.SetReportMode(AMachine: TatVirtualMachine);
begin
  FReport.Mode := AMachine.GetInputArgAsString(0);
end;

procedure TMainView.SetTitle(AMachine: TatVirtualMachine);
begin
  FReport.Title := AMachine.GetInputArgAsString(0);
end;

procedure TMainView.AddColumn(AMachine: TatVirtualMachine);
begin
  FReport.AddColumn(AMachine.GetInputArgAsString(0), AMachine.GetInputArgAsString(1), False);
end;

procedure TMainView.AddCalculatedColumn(AMachine: TatVirtualMachine);
begin
  FReport.AddColumn(AMachine.GetInputArgAsString(0), AMachine.GetInputArgAsString(1), True);
end;

procedure TMainView.GroupBy(AMachine: TatVirtualMachine);
begin
  FReport.GroupBy(AMachine.GetInputArgAsString(0));
end;

procedure TMainView.OrderBy(AMachine: TatVirtualMachine);
begin
  FReport.OrderBy(AMachine.GetInputArgAsString(0), AMachine.GetInputArgAsString(1));
end;

procedure TMainView.AddSummary(AMachine: TatVirtualMachine);
begin
  FReport.AddSummary(AMachine.GetInputArgAsString(0), AMachine.GetInputArgAsString(1),
    AMachine.GetInputArgAsString(2));
end;

procedure TMainView.GenerateReport(AMachine: TatVirtualMachine);
begin
  FGenerateRequested := True;
end;

procedure TMainView.AddCell(AMachine: TatVirtualMachine);
begin
  FReport.AddCell(AMachine.GetInputArgAsVariant(0));
end;

procedure TMainView.EndRow(AMachine: TatVirtualMachine);
begin
  FReport.EndRow;
end;

procedure TMainView.ResetPreview(const AMessage: string);
begin
  FCSV := '';
  memoPreview.Clear;
  btnExport.Enabled := False;
  btnOpenInExcel.Enabled := False;
  lbStatus.Caption := AMessage;
end;

procedure TMainView.LoadScript(const AFileName: string);
begin
  if AFileName.IsEmpty then
    mmScript.Lines.Text := 'begin' + sLineBreak +
      '  SetReportMode(''Table'');' + sLineBreak +
      '  AddColumn(''id'', ''Order ID'');' + sLineBreak +
      '  GenerateReport;' + sLineBreak + 'end.'
  else
    mmScript.Lines.Text := TFile.ReadAllText(AFileName, TEncoding.UTF8);
  mmScript.ClearUndoRedo;
  mmScript.CurY := 0;
  mmScript.CurX := 0;
  mmScript.TopLine := 0;
  FFileName := AFileName;

  if FFileName.IsEmpty then
    lbFile.Caption := 'Untitled.psc'
  else
    lbFile.Caption := ExtractFileName(FFileName);
  Self.ResetPreview('Edit the script and click Run to preview the CSV.');
end;

function TMainView.SaveChanges(ASaveAs: Boolean): Boolean;
begin
  Result := False;
  var LFileName := FFileName;
  if ASaveAs or LFileName.IsEmpty then
  begin
    SaveDialog1.FileName := LFileName;
    if not SaveDialog1.Execute then
      Exit;
    LFileName := SaveDialog1.FileName;
  end;
  TFile.WriteAllText(LFileName, mmScript.Lines.Text, TEncoding.UTF8);
  FFileName := LFileName;

  lbFile.Caption := ExtractFileName(FFileName);
  lbStatus.Caption := 'Saved ' + FFileName;
  Result := True;
end;

procedure TMainView.btnNewClick(Sender: TObject);
begin
  Self.LoadScript('');
end;

procedure TMainView.btnOpenClick(Sender: TObject);
begin
  if OpenDialog1.Execute then
    Self.LoadScript(OpenDialog1.FileName);
end;

procedure TMainView.btnSaveClick(Sender: TObject);
begin
  Self.SaveChanges(Sender = btnSaveAs);
end;

procedure TMainView.btnRunClick(Sender: TObject);
begin
  Self.ResetPreview('Running...');
  try
    FCSV := Self.RunScript;
    memoPreview.Text := FCSV;
    btnExport.Enabled := True;
    btnOpenInExcel.Enabled := True;
    lbStatus.Caption := 'Preview ready. Export the CSV or open it in Excel.';
  except
    on E: Exception do
      Self.ResetPreview('Error: ' + E.Message);
  end;
end;

function TMainView.CSVFileName: string;
begin
  if FFileName.IsEmpty then
    Exit('Orders.csv');
  Result := ChangeFileExt(ExtractFileName(FFileName), '.csv');
end;

procedure TMainView.btnExportClick(Sender: TObject);
begin
  SaveDialogCSV.FileName := Self.CSVFileName;
  if SaveDialogCSV.Execute then
  begin
    TFile.WriteAllText(SaveDialogCSV.FileName, FCSV, TEncoding.UTF8);
    lbStatus.Caption := 'Exported ' + SaveDialogCSV.FileName;
  end;
end;

procedure TMainView.btnOpenInExcelClick(Sender: TObject);
begin
  try
    var LSuffix := '_' + ChangeFileExt(TPath.GetRandomFileName, '.csv');
    var LFileName := TPath.Combine(TPath.GetTempPath, ChangeFileExt(Self.CSVFileName, LSuffix));
    TFile.WriteAllText(LFileName, FCSV, TEncoding.UTF8);
    if ShellExecute(Handle, 'open', 'excel.exe', PChar('"' + LFileName + '"'), nil, SW_SHOWNORMAL) <= 32 then
      lbStatus.Caption := 'Could not start Excel. CSV saved to ' + LFileName
    else
      lbStatus.Caption := 'Opening in Excel: ' + LFileName;
  except
    on E: Exception do
      lbStatus.Caption := 'Could not save the temporary CSV: ' + E.Message;
  end;
end;

procedure TMainView.mmScriptChange(Sender: TObject);
begin
  lbFile.Caption := lbFile.Caption + ' *';

  Self.ResetPreview('Script changed. Click Run to refresh the preview.');
end;

procedure TMainView.ScripterError(Sender: TObject; var Msg: string; Row, Col: Integer; var ShowException: Boolean);
begin
  if Row > 0 then
    Msg := Format('Line %d, column %d: %s', [Row, Col, Msg]);
end;

end.
