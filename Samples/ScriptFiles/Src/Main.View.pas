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
    IDEScripter1: TIDEScripter;
    PascalStyler: TScrPascalMemoStyler;
    procedure FormCreate(Sender: TObject);
    procedure btnCarregarScriptClick(Sender: TObject);
    procedure btnSalvarScriptClick(Sender: TObject);
    procedure btnExecutarClick(Sender: TObject);
    procedure memoScriptChange(Sender: TObject);
    procedure edtValorCompraChange(Sender: TObject);
    procedure ScripterError(Sender: TObject; var Msg: string; Row, Col: Integer; var ShowException: Boolean);
  private
    FScriptAtual: Integer;
    FCodigoSalvo: string;
    FCarregando: Boolean;
    function NomeArquivo(ANumero: Integer): string;
    procedure CarregarScript(ANumero: Integer);
    procedure SalvarScript(ANumero: Integer);
    procedure LimparResultados;
    procedure AtualizarArquivo;
  end;

var
  MainView: TMainView;

implementation

{$R *.dfm}

procedure TMainView.FormCreate(Sender: TObject);
begin
  Self.CarregarScript(1);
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
end;

procedure TMainView.btnCarregarScriptClick(Sender: TObject);
begin
  Self.CarregarScript((Sender as TButton).Tag);
end;

procedure TMainView.btnSalvarScriptClick(Sender: TObject);
begin
  Self.SalvarScript((Sender as TButton).Tag);
end;

procedure TMainView.btnExecutarClick(Sender: TObject);
begin
  Self.LimparResultados;

  var LValorCompra := StrToFloatDef(edtValorCompra.Text, 0) ;
  if LValorCompra <= 0 then
    raise Exception.Create('O valor da compra deve ser maior que zero.');

  IDEScripter1.SourceCode := memoScript.Lines;
  IDEScripter1.Compile;
  var LDesconto := IDEScripter1.ExecuteSubroutineAsVariant('CalcularDesconto', [LValorCompra]);

  var LValorFinal := LValorCompra - LDesconto;
  edtDesconto.Text := 'R$ ' + FloatToStr(LDesconto);
  edtValorFinal.Text := 'R$ ' + FloatToStr(LValorFinal);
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
end;

procedure TMainView.edtValorCompraChange(Sender: TObject);
begin
  Self.LimparResultados;
end;

procedure TMainView.ScripterError(Sender: TObject; var Msg: string; Row, Col: Integer; var ShowException: Boolean);
begin
  if Row > 0 then
    Msg := Format('Linha %d, coluna %d: %s', [Row, Col, Msg]);
end;

end.
