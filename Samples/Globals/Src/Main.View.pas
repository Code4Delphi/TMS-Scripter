unit Main.View;

interface

uses
  System.SysUtils,
  System.Classes,
  Vcl.Controls,
  Vcl.Forms,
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
    lbConstantes: TLabel;
    gBoxScript: TGroupBox;
    mmScript: TIDEMemo;
    IDEScripter1: TIDEScripter;
    PascalStyler: TScrPascalMemoStyler;
    procedure FormCreate(Sender: TObject);
    procedure btnExecutarClick(Sender: TObject);
    procedure LimparResultadosChange(Sender: TObject);
    procedure ScripterError(Sender: TObject; var Msg: string; Row, Col: Integer; var ShowException: Boolean);
  private
    FValorCompra: Double;
    FDesconto: Double;
    procedure RegistrarGlobais;
    procedure LimparResultados;
    procedure GetValorCompra(AMachine: TatVirtualMachine);
    procedure SetValorCompra(AMachine: TatVirtualMachine);
    procedure GetDesconto(AMachine: TatVirtualMachine);
    procedure SetDesconto(AMachine: TatVirtualMachine);
    procedure GetValorFinal(AMachine: TatVirtualMachine);
    procedure SetValorFinal(AMachine: TatVirtualMachine);
  end;

var
  MainView: TMainView;
  ValorFinal: Double;

const
  PERCENTUAL_DESCONTO = 10;
  VALOR_MINIMO_COMPRA = 300.00;

implementation

{$R *.dfm}

procedure TMainView.FormCreate(Sender: TObject);
begin
  Self.RegistrarGlobais;
  lbConstantes.Caption := Format('Constantes do Delphi: %d%% de desconto a partir de $ %s',
    [PERCENTUAL_DESCONTO, FormatFloat('0.00', VALOR_MINIMO_COMPRA)]);
end;

procedure TMainView.RegistrarGlobais;
begin
  IDEScripter1.AddConstant('PERCENTUAL_DESCONTO', PERCENTUAL_DESCONTO);
  IDEScripter1.AddConstant('VALOR_MINIMO_COMPRA', VALOR_MINIMO_COMPRA);

  IDEScripter1.DefineProp('ValorCompra', tkFloat, Self.GetValorCompra, Self.SetValorCompra);
  IDEScripter1.DefineProp('Desconto', tkFloat, Self.GetDesconto, Self.SetDesconto);
  IDEScripter1.DefineProp('ValorFinal', tkFloat, Self.GetValorFinal, Self.SetValorFinal);
end;

procedure TMainView.GetValorCompra(AMachine: TatVirtualMachine);
begin
  AMachine.ReturnOutputArg(FValorCompra);
end;

procedure TMainView.SetValorCompra(AMachine: TatVirtualMachine);
begin
  FValorCompra := AMachine.GetInputArgAsFloat(0);
end;

procedure TMainView.GetDesconto(AMachine: TatVirtualMachine);
begin
  AMachine.ReturnOutputArg(FDesconto);
end;

procedure TMainView.SetDesconto(AMachine: TatVirtualMachine);
begin
  FDesconto := AMachine.GetInputArgAsFloat(0);
end;

procedure TMainView.GetValorFinal(AMachine: TatVirtualMachine);
begin
  AMachine.ReturnOutputArg(ValorFinal);
end;

procedure TMainView.SetValorFinal(AMachine: TatVirtualMachine);
begin
  ValorFinal := AMachine.GetInputArgAsFloat(0);
end;

procedure TMainView.btnExecutarClick(Sender: TObject);
begin
  Self.LimparResultados;


  var LValorCompra := StrToFloatDef(edtValorCompra.Text, 0) ;
  if LValorCompra <= 0 then
    raise Exception.Create('O valor da compra deve ser maior que zero.');

  // O Delphi escreve na variavel global antes de executar o script.
  FValorCompra := LValorCompra;
  FDesconto := 0;
  ValorFinal := 0;

  IDEScripter1.SourceCode := mmScript.Lines;
  IDEScripter1.Execute;

  // O script altera as mesmas variaveis globais lidas pelo Delphi.
  edtValorCompra.Text := FormatFloat('0.00', FValorCompra);
  edtDesconto.Text := '$ ' + FormatFloat('0.00', FDesconto);
  edtValorFinal.Text := '$ ' + FormatFloat('0.00', ValorFinal);
end;

procedure TMainView.LimparResultados;
begin
  edtDesconto.Clear;
  edtValorFinal.Clear;
end;

procedure TMainView.LimparResultadosChange(Sender: TObject);
begin
  Self.LimparResultados;
end;

procedure TMainView.ScripterError(Sender: TObject; var Msg: string; Row, Col: Integer; var ShowException: Boolean);
begin
  if Row > 0 then
    Msg := Format('Linha %d, coluna %d: %s', [Row, Col, Msg]);
end;

end.
