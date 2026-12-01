unit Main.View;

interface

uses
  System.SysUtils,
  System.Classes,
  System.IOUtils,
  System.Variants,
  System.Math,
  System.UITypes,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  Vcl.ScripterInit,
  atScript,
  atScripter,
  IDEMain,
  ScrMemo,
  ScrMps;

type
  TMainView = class(TForm)
    pnVenda: TPanel;
    lbValorCompra: TLabel;
    edtValorCompra: TEdit;
    lbDesconto: TLabel;
    edtDesconto: TEdit;
    lbValorFinal: TLabel;
    edtValorFinal: TEdit;
    btnExecutar: TButton;
    pnScripts: TPanel;
    btnCarregarScript1: TButton;
    btnSalvarScript1: TButton;
    btnCarregarScript2: TButton;
    btnSalvarScript2: TButton;
    lbArquivo: TLabel;
    gBoxScript: TGroupBox;
    memoScript: TIDEMemo;
    pnStatus: TPanel;
    lbStatus: TLabel;
    IDEScripter1: TIDEScripter;
    PascalStyler: TScrPascalMemoStyler;
    procedure FormCreate(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure btnCarregarScriptClick(Sender: TObject);
    procedure btnSalvarScriptClick(Sender: TObject);
    procedure btnExecutarClick(Sender: TObject);
    procedure memoScriptChange(Sender: TObject);
    procedure edtValorCompraChange(Sender: TObject);
    procedure ScripterError(Sender: TObject; var Msg: string; Row, Col: Integer;
      var ShowException: Boolean);
  private
    FScriptAtual: Integer;
    FCodigoSalvo: string;
    FCarregando: Boolean;
    FFormatSettings: TFormatSettings;
    function NomeArquivo(ANumero: Integer): string;
    function ConfirmarAlteracoes: Boolean;
    procedure CarregarScript(ANumero: Integer);
    procedure SalvarScript(ANumero: Integer);
    procedure LimparResultados;
    procedure AtualizarArquivo;
    procedure MostrarErro(const AMensagem: string);
  end;

var
  MainView: TMainView;

implementation

{$R *.dfm}

procedure TMainView.FormCreate(Sender: TObject);
begin
  FFormatSettings := TFormatSettings.Create('pt-BR');
  try
    Self.CarregarScript(1);
  except
    on E: Exception do
      Self.MostrarErro(E.Message);
  end;
end;

function TMainView.NomeArquivo(ANumero: Integer): string;
begin
  if not (ANumero in [1, 2]) then
    raise EArgumentException.Create('Selecione o script 1 ou o script 2.');

  Result := TPath.Combine(ExtractFilePath(ParamStr(0)),
    Format('Scripts\script-%.2d.psc', [ANumero]));
end;

procedure TMainView.CarregarScript(ANumero: Integer);
begin
  var LCodigo := TStringList.Create;
  try
    LCodigo.LoadFromFile(Self.NomeArquivo(ANumero), TEncoding.UTF8);
    FCarregando := True;
    try
      memoScript.Lines.Assign(LCodigo);
      FScriptAtual := ANumero;
      FCodigoSalvo := memoScript.Lines.Text;
    finally
      FCarregando := False;
    end;
  finally
    LCodigo.Free;
  end;

  btnSalvarScript1.Enabled := FScriptAtual = 1;
  btnSalvarScript2.Enabled := FScriptAtual = 2;
  btnExecutar.Enabled := True;
  Self.LimparResultados;
  Self.AtualizarArquivo;
  lbStatus.Caption := 'Script carregado. Edite a regra, execute ou salve no arquivo.';
end;

procedure TMainView.SalvarScript(ANumero: Integer);
begin
  if (FScriptAtual = 0) or (ANumero <> FScriptAtual) then
    raise EInvalidOperation.Create('Carregue este script antes de salvá-lo.');

  var LArquivo := Self.NomeArquivo(ANumero);
  ForceDirectories(ExtractFilePath(LArquivo));
  memoScript.Lines.SaveToFile(LArquivo, TEncoding.UTF8);
  FCodigoSalvo := memoScript.Lines.Text;
  Self.AtualizarArquivo;
  lbStatus.Caption := ExtractFileName(LArquivo) + ' salvo em UTF-8.';
end;

function TMainView.ConfirmarAlteracoes: Boolean;
begin
  Result := True;
  if (FScriptAtual = 0) or (memoScript.Lines.Text = FCodigoSalvo) then
    Exit;

  case TaskMessageDlg('Salvar alterações',
    'O script foi alterado. Deseja salvar antes de continuar?',
    mtConfirmation, [mbYes, mbNo, mbCancel], 0, mbCancel,
    ['Salvar', 'Descartar', 'Cancelar']) of
    mrYes: Self.SalvarScript(FScriptAtual);
    mrNo: Result := True;
  else
    Result := False;
  end;
end;

procedure TMainView.btnCarregarScriptClick(Sender: TObject);
begin
  try
    if Self.ConfirmarAlteracoes then
      Self.CarregarScript((Sender as TButton).Tag);
  except
    on E: Exception do
      Self.MostrarErro(E.Message);
  end;
end;

procedure TMainView.btnSalvarScriptClick(Sender: TObject);
begin
  try
    Self.SalvarScript((Sender as TButton).Tag);
  except
    on E: Exception do
      Self.MostrarErro(E.Message);
  end;
end;

procedure TMainView.btnExecutarClick(Sender: TObject);
begin
  Self.LimparResultados;
  try
    var LValorCompra: Currency;
    if not TryStrToCurr(Trim(edtValorCompra.Text), LValorCompra, FFormatSettings) then
      raise EArgumentException.Create('Informe um valor válido, por exemplo: 400,00.');

    LValorCompra := RoundTo(LValorCompra, -2);
    if LValorCompra <= 0 then
      raise EArgumentException.Create('O valor da compra deve ser maior que zero.');

    // Executa o texto atual do editor, inclusive antes de salvar o arquivo.
    IDEScripter1.SourceCode := memoScript.Lines;
    IDEScripter1.Compile;
    var LRetorno := IDEScripter1.ExecuteSubroutineAsVariant('CalcularDesconto', [LValorCompra]);
    if not VarIsNumeric(LRetorno) or (VarType(LRetorno) = varBoolean) then
      raise EArgumentException.Create('CalcularDesconto deve retornar um valor numérico.');

    var LDesconto: Double := LRetorno;
    if IsNan(LDesconto) or IsInfinite(LDesconto) or
      (LDesconto < 0) or (LDesconto > LValorCompra) then
      raise EArgumentException.Create('O desconto deve estar entre zero e o valor da compra.');

    var LValorDesconto: Currency := RoundTo(LDesconto, -2);
    var LValorFinal := LValorCompra - LValorDesconto;
    edtDesconto.Text := 'R$ ' + FormatFloat('#,##0.00', LValorDesconto, FFormatSettings);
    edtValorFinal.Text := 'R$ ' + FormatFloat('#,##0.00', LValorFinal, FFormatSettings);
    lbStatus.Caption := 'Calculado com o script do editor. Salve para manter as alterações no arquivo.';
  except
    on E: Exception do
      Self.MostrarErro(E.Message);
  end;
end;

procedure TMainView.LimparResultados;
begin
  edtDesconto.Clear;
  edtValorFinal.Clear;
end;

procedure TMainView.AtualizarArquivo;
begin
  if FScriptAtual = 0 then
    Exit;

  var LArquivo := Self.NomeArquivo(FScriptAtual);
  lbArquivo.Caption := 'Arquivo: ' + ExtractFileName(LArquivo);
  if memoScript.Lines.Text <> FCodigoSalvo then
    lbArquivo.Caption := lbArquivo.Caption + ' (alterado)';
  lbArquivo.Hint := LArquivo;
end;

procedure TMainView.memoScriptChange(Sender: TObject);
begin
  if FCarregando then
    Exit;

  Self.LimparResultados;
  Self.AtualizarArquivo;
  lbStatus.Caption := 'Script alterado. Execute para testar ou salve no arquivo correspondente.';
end;

procedure TMainView.edtValorCompraChange(Sender: TObject);
begin
  Self.LimparResultados;
  lbStatus.Caption := 'Valor da compra alterado. Execute novamente.';
end;

procedure TMainView.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  try
    CanClose := Self.ConfirmarAlteracoes;
  except
    on E: Exception do
    begin
      CanClose := False;
      Self.MostrarErro(E.Message);
    end;
  end;
end;

procedure TMainView.MostrarErro(const AMensagem: string);
begin
  Self.LimparResultados;
  lbStatus.Caption := 'Erro: ' + AMensagem;
  TaskMessageDlg('TMS Scripter - Erro', AMensagem, mtError, [mbOK], 0);
end;

procedure TMainView.ScripterError(Sender: TObject; var Msg: string; Row, Col: Integer;
  var ShowException: Boolean);
begin
  if Row > 0 then
    Msg := Format('Linha %d, coluna %d: %s', [Row, Col, Msg]);
  ShowException := True;
end;

end.
