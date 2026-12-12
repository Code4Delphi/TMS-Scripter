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
  ap_ComCtrls, ScrMemo, Vcl.CategoryButtons, InspectorControls;

type
  TMainView = class(TForm)
    pnTopo: TPanel;
    lbMarca: TLabel;
    lbProjeto: TLabel;
    lbEstado: TLabel;
    pnComandos: TPanel;
    btnNovoProjeto: TButton;
    btnAbrir: TButton;
    btnSalvar: TButton;
    btnNovaUnit: TButton;
    btnNovoForm: TButton;
    btnExecutar: TButton;
    btnPasso: TButton;
    btnEntrar: TButton;
    btnParar: TButton;
    btnBreakpoint: TButton;
    btnObservar: TButton;
    pnRodape: TPanel;
    lbExibir: TLabel;
    ckCodigo: TCheckBox;
    ckDesigner: TCheckBox;
    ckInspetor: TCheckBox;
    ckSeletor: TCheckBox;
    ckPaleta: TCheckBox;
    ckObservacoes: TCheckBox;
    ckArquivos: TCheckBox;
    pnObservacoes: TPanel;
    pnTituloObservacoes: TPanel;
    IDEObservacoes: TIDEWatchListView;
    pnTrabalho: TPanel;
    pnNavegacao: TPanel;
    pnSeletor: TPanel;
    IDESeletor: TIDEComponentComboBox;
    pnArquivos: TPanel;
    tabArquivos: TTabControl;
    pnInspetor: TPanel;
    pnTituloInspetor: TPanel;
    tabInspetor: TTabControl;
    IDEInspetor: TIDEInspector;
    pnPaleta: TPanel;
    pnTituloPaleta: TPanel;
    IDEPaleta: TIDEPaletteButtons;
    pnCentro: TPanel;
    pnCodigo: TPanel;
    pnTituloCodigo: TPanel;
    IDECodigo: TIDEMemo;
    splCodigo: TSplitter;
    pnDesigner: TPanel;
    pnTituloDesigner: TPanel;
    IDEDesigner: TIDEFormDesignControl;
    IDEScripter: TIDEScripter;
    IDEEngine: TIDEEngine;
    dlgSalvar: TSaveDialog;
    dlgAbrir: TOpenDialog;
    acoes: TActionList;
    acNovoProjeto: TAction;
    acAbrir: TAction;
    acSalvar: TAction;
    acNovaUnit: TAction;
    acNovoForm: TAction;
    acExecutar: TAction;
    acPasso: TAction;
    acEntrar: TAction;
    acParar: TAction;
    acBreakpoint: TAction;
    acObservar: TAction;
    Button2: TButton;
    Splitter1: TSplitter;
    Splitter2: TSplitter;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure VisibilidadeClick(Sender: TObject);
    procedure splCodigoMoved(Sender: TObject);
    procedure pnCentroResize(Sender: TObject);
    procedure AreaEnter(Sender: TObject);
    procedure tabInspetorChange(Sender: TObject);
    procedure IDEInspetorUpdate(Sender: TObject);
    procedure IDEEngineActiveFileChanged(Sender: TObject);
    procedure IDEEngineSaveDialog(Sender: TObject; IDEFileType: TIDEFileType;
      var AFileName: string; AFile: TIDEProjectFile; var ResultOk, Handled: Boolean);
    procedure acoesUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acNovoProjetoExecute(Sender: TObject);
    procedure acAbrirExecute(Sender: TObject);
    procedure acSalvarExecute(Sender: TObject);
    procedure acNovaUnitExecute(Sender: TObject);
    procedure acNovoFormExecute(Sender: TObject);
    procedure acExecutarExecute(Sender: TObject);
    procedure acPassoExecute(Sender: TObject);
    procedure acEntrarExecute(Sender: TObject);
    procedure acPararExecute(Sender: TObject);
    procedure acBreakpointExecute(Sender: TObject);
    procedure acObservarExecute(Sender: TObject);
    procedure Button2Click(Sender: TObject);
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
  IDEObservacoes.Column[0].Caption := 'Expression';
  IDEObservacoes.Column[1].Caption := 'Value';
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

procedure TMainView.Button2Click(Sender: TObject);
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
  Self.ExibirArea(pnCodigo, IDECodigo, ckCodigo.Checked);
  Self.ExibirArea(pnDesigner, IDEDesigner, ckDesigner.Checked and LTemFormulario);
  Self.ExibirArea(pnInspetor, IDEInspetor, ckInspetor.Checked);
  Self.ExibirArea(pnSeletor, IDESeletor, ckSeletor.Checked);
  Self.ExibirArea(pnPaleta, IDEPaleta, ckPaleta.Checked);
  Self.ExibirArea(pnObservacoes, IDEObservacoes, ckObservacoes.Checked);
  Self.ExibirArea(pnArquivos, tabArquivos, ckArquivos.Checked);
  pnNavegacao.Visible := pnSeletor.Visible or pnArquivos.Visible;
  splCodigo.Visible := pnCodigo.Visible and pnDesigner.Visible;
  Self.AjustarDivisor;
end;

procedure TMainView.VisibilidadeClick(Sender: TObject);
begin
  Self.AtualizarAreas;
  if (Sender = ckObservacoes) and ckObservacoes.Checked then
    IDEObservacoes.UpdateList;
end;

procedure TMainView.AjustarDivisor;
begin
  if not pnCodigo.Visible then
    Exit;
  if not splCodigo.Visible then
    pnCodigo.Width := pnCentro.ClientWidth
  else
  begin
    var LLargura := pnCentro.ClientWidth - splCodigo.Width;
    if LLargura >= 2 * splCodigo.MinSize then
      pnCodigo.Width := EnsureRange(Integer(Round(LLargura * FProporcaoCodigo)),
        splCodigo.MinSize, LLargura - splCodigo.MinSize);
    splCodigo.Left := pnCodigo.Width;
  end;
end;

procedure TMainView.pnCentroResize(Sender: TObject);
begin
  if FProporcaoCodigo > 0 then
    Self.AjustarDivisor;
end;

procedure TMainView.splCodigoMoved(Sender: TObject);
begin
  var LLargura := pnCentro.ClientWidth - splCodigo.Width;
  if LLargura > 0 then
    FProporcaoCodigo := pnCodigo.Width / LLargura;
end;

procedure TMainView.AreaEnter(Sender: TObject);
begin
  if not Assigned(IDEEngine.ActiveFile) then
    Exit;
  if Sender = pnCodigo then
    IDEEngine.ActiveFile.ViewMode := vmUnit
  else
    IDEEngine.ActiveFile.ViewMode := vmForm;
end;

procedure TMainView.tabInspetorChange(Sender: TObject);
begin
  IDEInspetor.Mode := TCompInspMode(tabInspetor.TabIndex);
end;

procedure TMainView.IDEInspetorUpdate(Sender: TObject);
begin
  if tabInspetor.TabIndex <> Ord(IDEInspetor.Mode) then
    tabInspetor.TabIndex := Ord(IDEInspetor.Mode);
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
    LPasta := ExtractFilePath(dlgSalvar.FileName);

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
    dlgSalvar.FileName := IDEEngine.ProjectName + IDEEngine.ProjectExt;
    if not dlgSalvar.Execute then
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
    AFileName := dlgSalvar.FileName;
    Exit;
  end;

  AFileName := Self.CaminhoUnit(AFile);
  // Em projetos já salvos, o diálogo nativo resolve conflitos de nomes de novas unidades.
  Handled := Self.ArquivoExistente(AFile).IsEmpty;
end;

procedure TMainView.acNovoProjetoExecute(Sender: TObject);
begin
  var LLinguagem := IDEEngine.DlgSelectLanguage('projeto');
  if not Self.PodeFecharProjeto then
    Exit;
  IDEEngine.NewProject;
  FNovosArquivos := False;
  IDEEngine.CreateMainUnits(LLinguagem);
  Self.SelecionarFormulario;
end;

procedure TMainView.acAbrirExecute(Sender: TObject);
begin
  if not dlgAbrir.Execute or not Self.PodeFecharProjeto then
    Exit;
  if not IDEEngine.OpenProject(dlgAbrir.FileName) then
    Exit;
  FNovosArquivos := False;
  Self.SelecionarFormulario;
end;

procedure TMainView.acSalvarExecute(Sender: TObject);
begin
  Self.SalvarProjeto;
end;

procedure TMainView.acNovaUnitExecute(Sender: TObject);
begin
  IDEEngine.NewUnit(IDEEngine.DlgSelectLanguage('unit'));
  FNovosArquivos := True;
end;

procedure TMainView.acNovoFormExecute(Sender: TObject);
begin
  IDEEngine.NewFormUnit(IDEEngine.DlgSelectLanguage('formulário'));
  FNovosArquivos := True;
end;

procedure TMainView.acExecutarExecute(Sender: TObject);
begin
  IDEEngine.RunProject;
end;

procedure TMainView.acPassoExecute(Sender: TObject);
begin
  IDEEngine.DebugStepOver;
end;

procedure TMainView.acEntrarExecute(Sender: TObject);
begin
  IDEEngine.DebugTraceInto;
end;

procedure TMainView.acPararExecute(Sender: TObject);
begin
  IDEEngine.DebugReset;
end;

procedure TMainView.acBreakpointExecute(Sender: TObject);
begin
  IDEEngine.DebugToggleBreak;
end;

procedure TMainView.acObservarExecute(Sender: TObject);
begin
  IDEEngine.DlgAddWatch;
end;

procedure TMainView.acoesUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  var LExecutando := IDEScripter.Running;
  var LTemArquivo := Assigned(IDEEngine.ActiveFile);
  var LPodeExecutar := Assigned(IDEEngine.MainUnit) and (not LExecutando or IDEScripter.Paused);

  acNovoProjeto.Enabled := not LExecutando;
  acAbrir.Enabled := not LExecutando;
  acSalvar.Enabled := LTemArquivo and not LExecutando;
  acNovaUnit.Enabled := not LExecutando;
  acNovoForm.Enabled := not LExecutando;
  acExecutar.Enabled := LPodeExecutar;
  acPasso.Enabled := LPodeExecutar;
  acEntrar.Enabled := LPodeExecutar;
  acParar.Enabled := LExecutando;
  acBreakpoint.Enabled := LTemArquivo and ckCodigo.Checked;
  acObservar.Enabled := LTemArquivo and ckObservacoes.Checked;
  Handled := True;

  lbProjeto.Caption := IDEEngine.ProjectName;
  if LExecutando and IDEScripter.Paused then
    lbEstado.Caption := 'Pausado'
  else if LExecutando then
    lbEstado.Caption := 'Em execução'
  else if Self.TemAlteracoes then
    lbEstado.Caption := 'Alterações não salvas'
  else
    lbEstado.Caption := 'Em edição';
end;

end.
