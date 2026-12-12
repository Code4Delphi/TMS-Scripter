unit Main.View;

interface

uses
  System.SysUtils,
  System.Classes,
  System.IOUtils,
  System.Math,
  System.UITypes,
  System.Actions,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  Vcl.ComCtrls,
  Vcl.ActnList,
  Vcl.Dialogs,
  frxClass,
  frxDBSet,
  Vcl.ScripterInit,
  atScript,
  atScripter,
  Languages.Basic,
  Languages.JavaScript,
  ComponentInspector,
  IDEMain,
  ap_Classes,
  ap_Graphics,
  ap_Controls,
  ap_Forms,
  ap_Dialogs,
  ap_StdCtrls,
  ap_ExtCtrls,
  ap_Buttons,
  ap_Menus,
  ap_Mask,
  ap_ImgList,
  ap_ComCtrls,
  ScrMemo,
  Vcl.CategoryButtons,
  InspectorControls, Vcl.Menus, Vcl.Buttons;

type
  TMainView = class(TForm)
    pnHeader: TPanel;
    lbBrand: TLabel;
    lbProject: TLabel;
    lbStatus: TLabel;
    pnCommands: TPanel;
    btnNewProject: TButton;
    btnOpen: TButton;
    btnSave: TButton;
    btnNewUnit: TButton;
    btnNewForm: TButton;
    btnRun: TButton;
    btnStepOver: TButton;
    btnTraceInto: TButton;
    btnStop: TButton;
    btnBreakpoint: TButton;
    btnAddWatch: TButton;
    pnFooter: TPanel;
    lbDisplay: TLabel;
    ckCode: TCheckBox;
    ckDesigner: TCheckBox;
    ckObjectInspector: TCheckBox;
    ckSelector: TCheckBox;
    ckPalette: TCheckBox;
    ckWatchList: TCheckBox;
    ckFileTabs: TCheckBox;
    pnWatchList: TPanel;
    pnWatchListTitle: TPanel;
    IDEWatchList: TIDEWatchListView;
    pnWorkspace: TPanel;
    pnNavigation: TPanel;
    pnSelector: TPanel;
    IDESelector: TIDEComponentComboBox;
    pnFileTabs: TPanel;
    tabFiles: TTabControl;
    pnObjectInspector: TPanel;
    pnObjectInspectorTitle: TPanel;
    tabObjectInspector: TTabControl;
    IDEObjectInspector: TIDEInspector;
    pnPalette: TPanel;
    pnPaletteTitle: TPanel;
    IDEPalette: TIDEPaletteButtons;
    pnCenter: TPanel;
    pnCode: TPanel;
    pnCodeTitle: TPanel;
    IDECode: TIDEMemo;
    splCode: TSplitter;
    pnDesigner: TPanel;
    pnDesignerTitle: TPanel;
    IDEDesigner: TIDEFormDesignControl;
    IDEScripter: TIDEScripter;
    IDEEngine: TIDEEngine;
    dlgSave: TSaveDialog;
    dlgOpen: TOpenDialog;
    actionList: TActionList;
    acNewProject: TAction;
    acOpen: TAction;
    acSave: TAction;
    acNewUnit: TAction;
    acNewForm: TAction;
    acRun: TAction;
    acStepOver: TAction;
    acTraceInto: TAction;
    acStop: TAction;
    acBreakpoint: TAction;
    acAddWatch: TAction;
    btnOpenTestProject: TButton;
    splObjectInspector: TSplitter;
    splPalette: TSplitter;
    SplitterWatchList: TSplitter;
    MainMenu1: TMainMenu;
    File1: TMenuItem;
    Newproject1: TMenuItem;
    Open1: TMenuItem;
    Save1: TMenuItem;
    Newunit1: TMenuItem;
    NewForm1: TMenuItem;
    Run1: TMenuItem;
    Run2: TMenuItem;
    Stop1: TMenuItem;
    N1: TMenuItem;
    StepOver1: TMenuItem;
    raceinto1: TMenuItem;
    Stop2: TMenuItem;
    Breakpoint1: TMenuItem;
    Addwatch1: TMenuItem;
    btnConfigPalette: TSpeedButton;
    pMenuConfigPalette: TPopupMenu;
    abWin322: TMenuItem;
    Unregister2: TMenuItem;
    Register2: TMenuItem;
    CollapseAll1: TMenuItem;
    ExpandAll1: TMenuItem;
    N2: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure VisibilityClick(Sender: TObject);
    procedure splCodeMoved(Sender: TObject);
    procedure pnCenterResize(Sender: TObject);
    procedure AreaEnter(Sender: TObject);
    procedure tabObjectInspectorChange(Sender: TObject);
    procedure IDEObjectInspectorUpdate(Sender: TObject);
    procedure IDEEngineActiveFileChanged(Sender: TObject);
    procedure IDEEngineSaveDialog(Sender: TObject; IDEFileType: TIDEFileType;
      var AFileName: string; AFile: TIDEProjectFile; var ResultOk, Handled: Boolean);
    procedure actionListUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acNewProjectExecute(Sender: TObject);
    procedure acOpenExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acNewUnitExecute(Sender: TObject);
    procedure acNewFormExecute(Sender: TObject);
    procedure acRunExecute(Sender: TObject);
    procedure acStepOverExecute(Sender: TObject);
    procedure acTraceIntoExecute(Sender: TObject);
    procedure acStopExecute(Sender: TObject);
    procedure acBreakpointExecute(Sender: TObject);
    procedure acAddWatchExecute(Sender: TObject);
    procedure btnOpenTestProjectClick(Sender: TObject);
    procedure Unregister2Click(Sender: TObject);
    procedure Register2Click(Sender: TObject);
    procedure btnConfigPaletteClick(Sender: TObject);
    procedure CollapseAll1Click(Sender: TObject);
    procedure ExpandAll1Click(Sender: TObject);
  private
    FCodeWidthRatio: Double;
    FHasNewFiles: Boolean;
    FCollapsePalette: Boolean;
    procedure OpenTestProject;
    procedure SelectFirstForm;
    procedure SetAreaVisible(APanel: TPanel; AControl: TControl; AVisible: Boolean);
    procedure UpdateAreaVisibility;
    procedure AdjustCodeSplitter;
    function HasChanges: Boolean;
    function GetUnitFilePath(AFile: TIDEProjectFile): string;
    function FindExistingFile(AFile: TIDEProjectFile): string;
    function SaveProject: Boolean;
    function CanCloseProject: Boolean;
    procedure CollapsePalette(ACollapse: Boolean);
  public
    procedure BeforeDestruction; override;
  end;

var
  MainView: TMainView;

implementation

{$R *.dfm}

procedure TMainView.FormCreate(Sender: TObject);
begin
  IDEEngine.RegisterComponent('FastReport', TfrxReport, 'frxClass');
  IDEEngine.RegisterComponent('FastReport', TfrxDBDataset, 'frxDBSet');

  FCodeWidthRatio := 0.5;
  IDEWatchList.Column[0].Caption := 'Expression';
  IDEWatchList.Column[1].Caption := 'Value';
  Self.UpdateAreaVisibility;
  FCollapsePalette := False;
end;

procedure TMainView.OpenTestProject;
begin
  var LFolder :=  '../../Scripts';
  IDEEngine.NewProject;
  IDEEngine.CreateMainUnits(slPascal);
  IDEEngine.ProjectName := 'DemoBoasVindas';
  IDEEngine.ActiveFile := nil;

  var LFormFile := IDEEngine.Files[1];
  LFormFile.UnitName := 'BoasVindas';
  LFormFile.LoadFormFromString(TFile.ReadAllText(TPath.Combine(LFolder, 'BoasVindas.sfm')));
  LFormFile.Script.SourceCode.Text := TFile.ReadAllText(TPath.Combine(LFolder, 'BoasVindas.psc'));
  IDEEngine.MainUnit.UnitName := 'Principal';
  IDEEngine.MainUnit.Script.SourceCode.Text := TFile.ReadAllText(TPath.Combine(LFolder, 'Principal.psc'));
  IDEEngine.ActiveFile := LFormFile;
end;

procedure TMainView.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if IDEScripter.Running then
    IDEEngine.DebugReset;
  CanClose := not IDEScripter.Running and Self.CanCloseProject;
end;

procedure TMainView.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  // A aplicação marca os controles para destruição antes de liberar a janela principal.
  IDEEngine.UpdateIDE(nil);
end;

procedure TMainView.BeforeDestruction;
begin
  // A liberação direta do formulário não passa pelo OnClose.
  if Assigned(IDEEngine) and Assigned(IDEEngine.ActiveFile) then
    IDEEngine.UpdateIDE(nil);

  inherited;
end;

procedure TMainView.btnOpenTestProjectClick(Sender: TObject);
begin
  Self.OpenTestProject;
end;

procedure TMainView.SetAreaVisible(APanel: TPanel; AControl: TControl; AVisible: Boolean);
begin
  APanel.Visible := AVisible;
  APanel.Enabled := AVisible;
  AControl.Visible := AVisible;
  AControl.Enabled := AVisible;
end;

procedure TMainView.UpdateAreaVisibility;
begin
  var LHasForm := Assigned(IDEEngine.ActiveFile) and IDEEngine.ActiveFile.IsForm;
  Self.SetAreaVisible(pnCode, IDECode, ckCode.Checked);
  Self.SetAreaVisible(pnDesigner, IDEDesigner, ckDesigner.Checked and LHasForm);
  Self.SetAreaVisible(pnObjectInspector, IDEObjectInspector, ckObjectInspector.Checked);
  Self.SetAreaVisible(pnSelector, IDESelector, ckSelector.Checked);
  Self.SetAreaVisible(pnPalette, IDEPalette, ckPalette.Checked);
  Self.SetAreaVisible(pnWatchList, IDEWatchList, ckWatchList.Checked);
  Self.SetAreaVisible(pnFileTabs, tabFiles, ckFileTabs.Checked);
  pnNavigation.Visible := pnSelector.Visible or pnFileTabs.Visible;
  splCode.Visible := pnCode.Visible and pnDesigner.Visible;
  Self.AdjustCodeSplitter;
end;

procedure TMainView.VisibilityClick(Sender: TObject);
begin
  Self.UpdateAreaVisibility;
  if (Sender = ckWatchList) and ckWatchList.Checked then
    IDEWatchList.UpdateList;

  SplitterWatchList.Align := alTop;
  SplitterWatchList.Align := alBottom;
end;

procedure TMainView.AdjustCodeSplitter;
begin
  if not pnCode.Visible then
    Exit;

  if not splCode.Visible then
    pnCode.Width := pnCenter.ClientWidth
  else
  begin
    var LAvailableWidth := pnCenter.ClientWidth - splCode.Width;
    if LAvailableWidth >= 2 * splCode.MinSize then
      pnCode.Width := EnsureRange(Integer(Round(LAvailableWidth * FCodeWidthRatio)), splCode.MinSize, LAvailableWidth - splCode.MinSize);
    splCode.Left := pnCode.Width;
  end;
end;

procedure TMainView.pnCenterResize(Sender: TObject);
begin
  if FCodeWidthRatio > 0 then
    Self.AdjustCodeSplitter;
end;

procedure TMainView.splCodeMoved(Sender: TObject);
begin
  var LAvailableWidth := pnCenter.ClientWidth - splCode.Width;
  if LAvailableWidth > 0 then
    FCodeWidthRatio := pnCode.Width / LAvailableWidth;
end;

procedure TMainView.AreaEnter(Sender: TObject);
begin
  if not Assigned(IDEEngine.ActiveFile) then
    Exit;

  if Sender = pnCode then
    IDEEngine.ActiveFile.ViewMode := vmUnit
  else
    IDEEngine.ActiveFile.ViewMode := vmForm;
end;

procedure TMainView.tabObjectInspectorChange(Sender: TObject);
begin
  IDEObjectInspector.Mode := TCompInspMode(tabObjectInspector.TabIndex);
end;

procedure TMainView.IDEObjectInspectorUpdate(Sender: TObject);
begin
  if tabObjectInspector.TabIndex <> Ord(IDEObjectInspector.Mode) then
    tabObjectInspector.TabIndex := Ord(IDEObjectInspector.Mode);
end;

procedure TMainView.IDEEngineActiveFileChanged(Sender: TObject);
begin
  if not (csDestroying in ComponentState) then
    Self.UpdateAreaVisibility;
end;

procedure TMainView.SelectFirstForm;
begin
  for var I := 0 to Pred(IDEEngine.Files.Count) do
    if IDEEngine.Files[I].IsForm then
    begin
      IDEEngine.ActiveFile := IDEEngine.Files[I];
      Exit;
    end;
  IDEEngine.ActiveFile := IDEEngine.MainUnit;
end;

function TMainView.HasChanges: Boolean;
begin
  for var I := 0 to Pred(IDEEngine.Files.Count) do
    if IDEEngine.Files[I].Modified then
      Exit(True);
  Result := FHasNewFiles;
end;

function TMainView.CanCloseProject: Boolean;
begin
  if not Self.HasChanges then
    Exit(True);

  case MessageDlg('Salvar as alterações do projeto antes de continuar?', mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
    mrYes: Result := Self.SaveProject;
    mrNo: Result := True;
  else
    Result := False;
  end;
end;

function TMainView.GetUnitFilePath(AFile: TIDEProjectFile): string;
begin
  var LFolder := IDEEngine.BasePath;
  if LFolder.IsEmpty then
    LFolder := ExtractFilePath(dlgSave.FileName);

  var LFileExtension := IDEEngine.FileExtPascalUnit;
  if AFile.Script is TatBasicScript then
    LFileExtension := IDEEngine.FileExtBasicUnit
  else if AFile.Script is TatJavaScriptScript then
    LFileExtension := IDEEngine.FileExtJavaScriptUnit;
  Result := TPath.Combine(LFolder, AFile.UnitName + LFileExtension);
end;

function TMainView.FindExistingFile(AFile: TIDEProjectFile): string;
begin
  var LFilePath := Self.GetUnitFilePath(AFile);
  if FileExists(LFilePath) then
    Exit(LFilePath);
  if AFile.IsForm then
  begin
    LFilePath := ChangeFileExt(LFilePath, IDEEngine.FileExtForm);
    if FileExists(LFilePath) then
      Exit(LFilePath);
  end;
  Result := '';
end;

function TMainView.SaveProject: Boolean;
begin
  Result := False;
  if IDEScripter.Running then
    Exit;

  if IDEEngine.BasePath.IsEmpty then
  begin
    dlgSave.FileName := IDEEngine.ProjectName + IDEEngine.ProjectExt;
    if not dlgSave.Execute then
      Exit;

    // Verifica todos os nomes antes de gravar a primeira unidade do projeto.
    for var I := 0 to Pred(IDEEngine.Files.Count) do
    begin
      var LExistingFile := Self.FindExistingFile(IDEEngine.Files[I]);
      if not LExistingFile.IsEmpty then
      begin
        MessageDlg('O arquivo "' + LExistingFile + '" já existe. Escolha outra pasta para salvar', mtWarning, [mbOK], 0);
        Exit;
      end;
    end;
  end;

  Result := IDEEngine.DlgSaveAll;
  if Result then
    FHasNewFiles := False;
end;

procedure TMainView.IDEEngineSaveDialog(Sender: TObject; IDEFileType: TIDEFileType; var AFileName: string;
  AFile: TIDEProjectFile; var ResultOk, Handled: Boolean);
begin
  // DlgSaveAll pede primeiro os nomes das unidades e, por último, o do projeto.
  Handled := True;
  ResultOk := True;
  if IDEFileType = iftProject then
  begin
    AFileName := dlgSave.FileName;
    Exit;
  end;

  AFileName := Self.GetUnitFilePath(AFile);
  // Em projetos já salvos, o diálogo nativo resolve conflitos de nomes de novas unidades.
  Handled := Self.FindExistingFile(AFile).IsEmpty;
end;

procedure TMainView.acNewProjectExecute(Sender: TObject);
begin
  var LLanguage := IDEEngine.DlgSelectLanguage('projeto');
  if not Self.CanCloseProject then
    Exit;

  IDEEngine.NewProject;
  FHasNewFiles := False;
  IDEEngine.CreateMainUnits(LLanguage);
  Self.SelectFirstForm;
end;

procedure TMainView.acOpenExecute(Sender: TObject);
begin
  if not dlgOpen.Execute or not Self.CanCloseProject then
    Exit;

  if not IDEEngine.OpenProject(dlgOpen.FileName) then
    Exit;

  FHasNewFiles := False;
  Self.SelectFirstForm;
end;

procedure TMainView.acSaveExecute(Sender: TObject);
begin
  Self.SaveProject;
end;

procedure TMainView.acNewUnitExecute(Sender: TObject);
begin
  IDEEngine.NewUnit(IDEEngine.DlgSelectLanguage('unit'));
  FHasNewFiles := True;
end;

procedure TMainView.acNewFormExecute(Sender: TObject);
begin
  IDEEngine.NewFormUnit(IDEEngine.DlgSelectLanguage('formulário'));
  FHasNewFiles := True;
end;

procedure TMainView.acRunExecute(Sender: TObject);
begin
  IDEEngine.RunProject;
end;

procedure TMainView.acStepOverExecute(Sender: TObject);
begin
  IDEEngine.DebugStepOver;
end;

procedure TMainView.acTraceIntoExecute(Sender: TObject);
begin
  IDEEngine.DebugTraceInto;
end;

procedure TMainView.acStopExecute(Sender: TObject);
begin
  IDEEngine.DebugReset;
end;

procedure TMainView.acBreakpointExecute(Sender: TObject);
begin
  IDEEngine.DebugToggleBreak;
end;

procedure TMainView.acAddWatchExecute(Sender: TObject);
begin
  IDEEngine.DlgAddWatch;
end;

procedure TMainView.actionListUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  var LIsRunning := IDEScripter.Running;
  var LHasActiveFile := Assigned(IDEEngine.ActiveFile);
  var LCanRun := Assigned(IDEEngine.MainUnit) and (not LIsRunning or IDEScripter.Paused);

  acNewProject.Enabled := not LIsRunning;
  acOpen.Enabled := not LIsRunning;
  acSave.Enabled := LHasActiveFile and not LIsRunning;
  acNewUnit.Enabled := not LIsRunning;
  acNewForm.Enabled := not LIsRunning;
  acRun.Enabled := LCanRun;
  acStepOver.Enabled := LCanRun;
  acTraceInto.Enabled := LCanRun;
  acStop.Enabled := LIsRunning;
  acBreakpoint.Enabled := LHasActiveFile and ckCode.Checked;
  acAddWatch.Enabled := LHasActiveFile and ckWatchList.Checked;
  Handled := True;

  lbProject.Caption := IDEEngine.ProjectName;
  if LIsRunning and IDEScripter.Paused then
    lbStatus.Caption := 'Paused'
  else if LIsRunning then
    lbStatus.Caption := 'In execution'
  else if Self.HasChanges then
    lbStatus.Caption := 'Unsaved changes'
  else
    lbStatus.Caption := 'In edition';
end;

procedure TMainView.btnConfigPaletteClick(Sender: TObject);
begin
  pMenuConfigPalette.Popup(Mouse.CursorPos.X, Mouse.CursorPos.Y);
end;

procedure TMainView.CollapsePalette(ACollapse: Boolean);
begin
  IDEPalette.Categories.BeginUpdate;
  try
    for var I := 0 to Pred(IDEPalette.Categories.Count) do
      IDEPalette.Categories[I].Collapsed := ACollapse;
  finally
    IDEPalette.Categories.EndUpdate;
  end;

  FCollapsePalette := ACollapse;
end;

procedure TMainView.CollapseAll1Click(Sender: TObject);
begin
  Self.CollapsePalette(True);
end;

procedure TMainView.ExpandAll1Click(Sender: TObject);
begin
  Self.CollapsePalette(False);
end;

procedure TMainView.Unregister2Click(Sender: TObject);
begin
  IDEEngine.UnregisterTab('Win32');
  IDEPalette.Populate;
  Self.CollapsePalette(FCollapsePalette);
end;

procedure TMainView.Register2Click(Sender: TObject);
begin
  IDEEngine.RegisterWin32Tab;
  IDEPalette.Populate;
  Self.CollapsePalette(FCollapsePalette);
end;

end.
