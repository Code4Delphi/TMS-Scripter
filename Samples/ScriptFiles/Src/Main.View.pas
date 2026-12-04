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
    gBoxScript: TGroupBox;
    mmScript: TIDEMemo;
    IDEScripter1: TIDEScripter;
    PascalStyler: TScrPascalMemoStyler;
    procedure FormCreate(Sender: TObject);
    procedure btnExecutarClick(Sender: TObject);
    procedure mmScriptChange(Sender: TObject);
    procedure edtValorCompraChange(Sender: TObject);
    procedure ScripterError(Sender: TObject; var Msg: string; Row, Col: Integer; var ShowException: Boolean);
    procedure btnCarregarScript1Click(Sender: TObject);
    procedure btnCarregarScript2Click(Sender: TObject);
    procedure btnSalvarScript1Click(Sender: TObject);
    procedure btnSalvarScript2Click(Sender: TObject);
  private
    function NomeArquivo(ANumero: Integer): string;
    procedure CarregarScript1;
    procedure CarregarScript2;
    procedure LimparResultados;
  end;

var
  MainView: TMainView;

implementation

{$R *.dfm}

procedure TMainView.FormCreate(Sender: TObject);
begin
  Self.CarregarScript1;
end;

function TMainView.NomeArquivo(ANumero: Integer): string;
begin
  if not (ANumero in [1, 2]) then
    raise EArgumentException.Create('Selecione o script 1 ou o script 2.');

  Result := TPath.Combine(ExtractFilePath(ParamStr(0)),
    Format('Scripts\script-%.2d.psc', [ANumero]));
end;

procedure TMainView.btnCarregarScript1Click(Sender: TObject);
begin
  Self.CarregarScript1;
end;

procedure TMainView.CarregarScript1;
begin
  var LArquivo := '.\Scripts\script-01.psc'; //TPath.Combine(ExtractFilePath(ParamStr(0)), 'Scripts\script-01.psc');
  mmScript.Lines.LoadFromFile(LArquivo);

  btnSalvarScript1.Enabled := True;
  btnSalvarScript2.Enabled := False;
  btnExecutar.Enabled := True;
  Self.LimparResultados;
end;

procedure TMainView.btnCarregarScript2Click(Sender: TObject);
begin
  Self.CarregarScript2;
end;

procedure TMainView.CarregarScript2;
begin
  var LArquivo := '.\Scripts\script-02.psc';
  mmScript.Lines.LoadFromFile(LArquivo);

  btnSalvarScript1.Enabled := False;
  btnSalvarScript2.Enabled := True;
  btnExecutar.Enabled := True;
  Self.LimparResultados;
end;

procedure TMainView.btnExecutarClick(Sender: TObject);
begin
  Self.LimparResultados;

  var LValorCompra := StrToFloatDef(edtValorCompra.Text, 0) ;
  if LValorCompra <= 0 then
    raise Exception.Create('O valor da compra deve ser maior que zero.');

  IDEScripter1.SourceCode := mmScript.Lines;
  //LOAD DIRECTLY FROM FILE - CARREGAR DIRETAMENTE DO ARQUIVO
  //IDEScripter1.SourceCode.LoadFromFile('.\Scripts\script-01.psc');
  //IDEScripter1.SourceCode.SaveToFile('.\Scripts\script-01.psc');
  IDEScripter1.Compile;
  var LDesconto := IDEScripter1.ExecuteSubroutineAsVariant('CalcularDesconto', [LValorCompra]);

  var LValorFinal := LValorCompra - LDesconto;
  edtDesconto.Text := 'R$ ' + FloatToStr(LDesconto);
  edtValorFinal.Text := 'R$ ' + FloatToStr(LValorFinal);
end;

procedure TMainView.btnSalvarScript1Click(Sender: TObject);
begin
  if mmScript.Lines.Text.Trim.IsEmpty then
    raise Exception.Create('Informe o script para salva-lo');

  var LArquivo := '.\Scripts\script-01.psc';
  ForceDirectories(ExtractFilePath(LArquivo));
  mmScript.Lines.SaveToFile(LArquivo, TEncoding.UTF8);
end;

procedure TMainView.btnSalvarScript2Click(Sender: TObject);
begin
  if mmScript.Lines.Text.Trim.IsEmpty then
    raise Exception.Create('Informe o script para salva-lo');

  var LArquivo := '.\Scripts\script-02.psc';
  ForceDirectories(ExtractFilePath(LArquivo));
  mmScript.Lines.SaveToFile(LArquivo, TEncoding.UTF8);
end;

procedure TMainView.LimparResultados;
begin
  edtDesconto.Clear;
  edtValorFinal.Clear;
end;

procedure TMainView.mmScriptChange(Sender: TObject);
begin
  Self.LimparResultados;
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
