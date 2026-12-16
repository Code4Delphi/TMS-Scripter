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
  ScrMemo,
  ScrMps,
  Report.Script;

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
    OpenScript: TOpenDialog;
    SaveScript: TSaveDialog;
    SaveCSV: TSaveDialog;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure btnNewClick(Sender: TObject);
    procedure btnOpenClick(Sender: TObject);
    procedure btnSaveClick(Sender: TObject);
    procedure btnRunClick(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure btnOpenInExcelClick(Sender: TObject);
    procedure mmScriptChange(Sender: TObject);
    procedure ScripterError(Sender: TObject; var Msg: string; Row, Col: Integer;
      var ShowException: Boolean);
  private
    FRunner: TReportScript;
    FFileName, FCSV: string;
    FModified: Boolean;
    procedure LoadScript(const AFileName: string);
    function SaveChanges(ASaveAs: Boolean): Boolean;
    function CanDiscard: Boolean;
    function CSVFileName: string;
    procedure ResetPreview(const AMessage: string);
  end;

var
  MainView: TMainView;

implementation

{$R *.dfm}

procedure TMainView.FormCreate(Sender: TObject);
begin
  var LRoot := TPath.GetFullPath(TPath.Combine(ExtractFilePath(ParamStr(0)), '..\..'));
  OpenScript.InitialDir := TPath.Combine(LRoot, 'Scripts');
  SaveScript.InitialDir := OpenScript.InitialDir;
  Connection.Params.Database := TPath.Combine(LRoot, 'Data\orders.sqlite');
  try
    QOrders.Open;
    FRunner := TReportScript.Create(Scripter, QOrders);
    btnRun.Enabled := True;
    Self.LoadScript(TPath.Combine(OpenScript.InitialDir, 'OrdersByCustomer.psc'));
  except
    on E: Exception do
      Self.ResetPreview(E.Message);
  end;
end;

procedure TMainView.FormDestroy(Sender: TObject);
begin
  FRunner.Free;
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
  FModified := False;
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
    SaveScript.FileName := LFileName;
    if not SaveScript.Execute then
      Exit;
    LFileName := SaveScript.FileName;
  end;
  TFile.WriteAllText(LFileName, mmScript.Lines.Text, TEncoding.UTF8);
  FFileName := LFileName;
  FModified := False;
  lbFile.Caption := ExtractFileName(FFileName);
  lbStatus.Caption := 'Saved ' + FFileName;
  Result := True;
end;

function TMainView.CanDiscard: Boolean;
begin
  if not FModified then
    Exit(True);
  case MessageDlg('Save changes to the current script?', mtConfirmation,
    [mbYes, mbNo, mbCancel], 0) of
    mrYes: Result := Self.SaveChanges(False);
    mrNo: Result := True;
  else
    Result := False;
  end;
end;

procedure TMainView.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := Self.CanDiscard;
end;

procedure TMainView.btnNewClick(Sender: TObject);
begin
  if Self.CanDiscard then
    Self.LoadScript('');
end;

procedure TMainView.btnOpenClick(Sender: TObject);
begin
  if Self.CanDiscard and OpenScript.Execute then
    Self.LoadScript(OpenScript.FileName);
end;

procedure TMainView.btnSaveClick(Sender: TObject);
begin
  Self.SaveChanges(Sender = btnSaveAs);
end;

procedure TMainView.btnRunClick(Sender: TObject);
begin
  Self.ResetPreview('Running...');
  try
    FCSV := FRunner.Run(mmScript.Lines);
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
  SaveCSV.FileName := Self.CSVFileName;
  if SaveCSV.Execute then
  begin
    TFile.WriteAllText(SaveCSV.FileName, FCSV, TEncoding.UTF8);
    lbStatus.Caption := 'Exported ' + SaveCSV.FileName;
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
  if not FModified then
    lbFile.Caption := lbFile.Caption + ' *';
  FModified := True;
  Self.ResetPreview('Script changed. Click Run to refresh the preview.');
end;

procedure TMainView.ScripterError(Sender: TObject; var Msg: string; Row, Col: Integer;
  var ShowException: Boolean);
begin
  if Row > 0 then
    Msg := Format('Line %d, column %d: %s', [Row, Col, Msg]);
end;

end.
