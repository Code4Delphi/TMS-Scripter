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
  InspectorControls;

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
  private
    FProporcaoCodigo: Double;
    FNovosArquivos: Boolean;
    procedure AbrirDemonstracao;
    procedure SelecionarFormulario;
    procedure ExibirArea(APainel: TPanel; AControle: TControl; AExibir: Boolean);
    procedure AtualizarAreas;
    procedure AjustarDivisor;
    function TemAlteracoes: Boolean;
    function CaminhoUnit(AFile: TIDEProjectFile): string;
    function ArquivoExistente(AFile: TIDEProjectFile): string;
    function SalvarProjeto: Boolean;
    function PodeFecharProjeto: Boolean;
  public
    procedure BeforeDestruction; override;
  end;

var
  MainView: TMainView;

implementation

{$R *.dfm}

procedure TMainView.FormCreate(Sender: TObject);
begin
  FProporcaoCodigo := 0.5;
  IDEWatchList.Column[0].Caption := 'Expression';
  IDEWatchList.Column[1].Caption := 'Value';
  Self.AtualizarAreas;
end;

procedure TMainView.AbrirDemonstracao;
begin
  var LPasta :=  '../../Scripts'; //TPath.Combine(ExtractFilePath(ParamStr(0)), 'Scripts');
  IDEEngine.NewProject;
  IDEEngine.CreateMainUnits(slPascal);
  IDEEngine.ProjectName := 'DemoBoasVindas';
  IDEEngine.ActiveFile := nil;

  var LFormulario := IDEEngine.Files[1];
  LFormulario.UnitName := 'BoasVindas';
  LFormulario.LoadFormFromString(TFile.ReadAllText(TPath.Combine(LPasta, 'BoasVindas.sfm')));
  LFormulario.Script.SourceCode.Text := TFile.ReadAllText(TPath.Combine(LPasta, 'BoasVindas.psc'));
  IDEEngine.MainUnit.UnitName := 'Principal';
  IDEEngine.MainUnit.Script.SourceCode.Text := TFile.ReadAllText(TPath.Combine(LPasta, 'Principal.psc'));
  IDEEngine.ActiveFile := LFormulario;
end;

procedure TMainView.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if IDEScripter.Running then
    IDEEngine.DebugReset;
  CanClose := not IDEScripter.Running and Self.PodeFecharProjeto;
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
  Self.AbrirDemonstracao;
end;

procedure TMainView.ExibirArea(APainel: TPanel; AControle: TControl; AExibir: Boolean);
begin
  APainel.Visible := AExibir;
  APainel.Enabled := AExibir;
  AControle.Visible := AExibir;
  AControle.Enabled := AExibir;
end;

procedure TMainView.AtualizarAreas;
begin
  var LTemFormulario := Assigned(IDEEngine.ActiveFile) and IDEEngine.ActiveFile.IsForm;
  Self.ExibirArea(pnCode, IDECode, ckCode.Checked);
  Self.ExibirArea(pnDesigner, IDEDesigner, ckDesigner.Checked and LTemFormulario);
  Self.ExibirArea(pnObjectInspector, IDEObjectInspector, ckObjectInspector.Checked);
  Self.ExibirArea(pnSelector, IDESelector, ckSelector.Checked);
  Self.ExibirArea(pnPalette, IDEPalette, ckPalette.Checked);
  Self.ExibirArea(pnWatchList, IDEWatchList, ckWatchList.Checked);
  Self.ExibirArea(pnFileTabs, tabFiles, ckFileTabs.Checked);
  pnNavigation.Visible := pnSelector.Visible or pnFileTabs.Visible;
  splCode.Visible := pnCode.Visible and pnDesigner.Visible;
  Self.AjustarDivisor;
end;

procedure TMainView.VisibilityClick(Sender: TObject);
begin
  Self.AtualizarAreas;
  if (Sender = ckWatchList) and ckWatchList.Checked then
    IDEWatchList.UpdateList;
end;

procedure TMainView.AjustarDivisor;
begin
  if not pnCode.Visible then
    Exit;
  if not splCode.Visible then
    pnCode.Width := pnCenter.ClientWidth
  else
  begin
    var LLargura := pnCenter.ClientWidth - splCode.Width;
    if LLargura >= 2 * splCode.MinSize then
      pnCode.Width := EnsureRange(Integer(Round(LLargura * FProporcaoCodigo)),
        splCode.MinSize, LLargura - splCode.MinSize);
    splCode.Left := pnCode.Width;
  end;
end;

procedure TMainView.pnCenterResize(Sender: TObject);
begin
  if FProporcaoCodigo > 0 then
    Self.AjustarDivisor;
end;

procedure TMainView.splCodeMoved(Sender: TObject);
begin
  var LLargura := pnCenter.ClientWidth - splCode.Width;
  if LLargura > 0 then
    FProporcaoCodigo := pnCode.Width / LLargura;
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
    Self.AtualizarAreas;
end;

procedure TMainView.SelecionarFormulario;
begin
  for var I := 0 to Pred(IDEEngine.Files.Count) do
    if IDEEngine.Files[I].IsForm then
    begin
      IDEEngine.ActiveFile := IDEEngine.Files[I];
      Exit;
    end;
  IDEEngine.ActiveFile := IDEEngine.MainUnit;
end;

function TMainView.TemAlteracoes: Boolean;
begin
  for var I := 0 to Pred(IDEEngine.Files.Count) do
    if IDEEngine.Files[I].Modified then
      Exit(True);
  Result := FNovosArquivos;
end;

function TMainView.PodeFecharProjeto: Boolean;
begin
  if not Self.TemAlteracoes then
    Exit(True);

  case MessageDlg('Salvar as alterações do projeto antes de continuar?', mtConfirmation,
    [mbYes, mbNo, mbCancel], 0) of
    mrYes: Result := Self.SalvarProjeto;
    mrNo: Result := True;
  else
    Result := False;
  end;
end;

function TMainView.CaminhoUnit(AFile: TIDEProjectFile): string;
begin
  var LPasta := IDEEngine.BasePath;
  if LPasta.IsEmpty then
    LPasta := ExtractFilePath(dlgSave.FileName);

  var LExtensao := IDEEngine.FileExtPascalUnit;
  if AFile.Script is TatBasicScript then
    LExtensao := IDEEngine.FileExtBasicUnit
  else if AFile.Script is TatJavaScriptScript then
    LExtensao := IDEEngine.FileExtJavaScriptUnit;
  Result := TPath.Combine(LPasta, AFile.UnitName + LExtensao);
end;

function TMainView.ArquivoExistente(AFile: TIDEProjectFile): string;
begin
  var LCaminho := Self.CaminhoUnit(AFile);
  if FileExists(LCaminho) then
    Exit(LCaminho);
  if AFile.IsForm then
  begin
    LCaminho := ChangeFileExt(LCaminho, IDEEngine.FileExtForm);
    if FileExists(LCaminho) then
      Exit(LCaminho);
  end;
  Result := '';
end;

function TMainView.SalvarProjeto: Boolean;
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
      var LExistente := Self.ArquivoExistente(IDEEngine.Files[I]);
      if not LExistente.IsEmpty then
      begin
        MessageDlg('O arquivo "' + LExistente + '" já existe. Escolha outra pasta para salvar o projeto.',
          mtWarning, [mbOK], 0);
        Exit;
      end;
    end;
  end;

  Result := IDEEngine.DlgSaveAll;
  if Result then
    FNovosArquivos := False;
end;

procedure TMainView.IDEEngineSaveDialog(Sender: TObject; IDEFileType: TIDEFileType;
  var AFileName: string; AFile: TIDEProjectFile; var ResultOk, Handled: Boolean);
begin
  // DlgSaveAll pede primeiro os nomes das unidades e, por último, o do projeto.
  Handled := True;
  ResultOk := True;
  if IDEFileType = iftProject then
  begin
    AFileName := dlgSave.FileName;
    Exit;
  end;

  AFileName := Self.CaminhoUnit(AFile);
  // Em projetos já salvos, o diálogo nativo resolve conflitos de nomes de novas unidades.
  Handled := Self.ArquivoExistente(AFile).IsEmpty;
end;

procedure TMainView.acNewProjectExecute(Sender: TObject);
begin
  var LLinguagem := IDEEngine.DlgSelectLanguage('projeto');
  if not Self.PodeFecharProjeto then
    Exit;
  IDEEngine.NewProject;
  FNovosArquivos := False;
  IDEEngine.CreateMainUnits(LLinguagem);
  Self.SelecionarFormulario;
end;

procedure TMainView.acOpenExecute(Sender: TObject);
begin
  if not dlgOpen.Execute or not Self.PodeFecharProjeto then
    Exit;
  if not IDEEngine.OpenProject(dlgOpen.FileName) then
    Exit;
  FNovosArquivos := False;
  Self.SelecionarFormulario;
end;

procedure TMainView.acSaveExecute(Sender: TObject);
begin
  Self.SalvarProjeto;
end;

procedure TMainView.acNewUnitExecute(Sender: TObject);
begin
  IDEEngine.NewUnit(IDEEngine.DlgSelectLanguage('unit'));
  FNovosArquivos := True;
end;

procedure TMainView.acNewFormExecute(Sender: TObject);
begin
  IDEEngine.NewFormUnit(IDEEngine.DlgSelectLanguage('formulário'));
  FNovosArquivos := True;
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
  var LExecutando := IDEScripter.Running;
  var LTemArquivo := Assigned(IDEEngine.ActiveFile);
  var LPodeExecutar := Assigned(IDEEngine.MainUnit) and (not LExecutando or IDEScripter.Paused);

  acNewProject.Enabled := not LExecutando;
  acOpen.Enabled := not LExecutando;
  acSave.Enabled := LTemArquivo and not LExecutando;
  acNewUnit.Enabled := not LExecutando;
  acNewForm.Enabled := not LExecutando;
  acRun.Enabled := LPodeExecutar;
  acStepOver.Enabled := LPodeExecutar;
  acTraceInto.Enabled := LPodeExecutar;
  acStop.Enabled := LExecutando;
  acBreakpoint.Enabled := LTemArquivo and ckCode.Checked;
  acAddWatch.Enabled := LTemArquivo and ckWatchList.Checked;
  Handled := True;

  lbProject.Caption := IDEEngine.ProjectName;
  if LExecutando and IDEScripter.Paused then
    lbStatus.Caption := 'Pausado'
  else if LExecutando then
    lbStatus.Caption := 'Em execução'
  else if Self.TemAlteracoes then
    lbStatus.Caption := 'Alterações não salvas'
  else
    lbStatus.Caption := 'Em edição';
end;

end.
