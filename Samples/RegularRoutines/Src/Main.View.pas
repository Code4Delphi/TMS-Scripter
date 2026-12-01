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
  ScrMps,
  Sales.Routines;

type
  TMainView = class(TForm)
    pnVenda: TPanel;
    lbValorCompra: TLabel;
    edtValorCompra: TEdit;
    lbPercentual: TLabel;
    edtPercentual: TEdit;
    btnExecutar: TButton;
    gBoxScript: TGroupBox;
    mmScript: TIDEMemo;
    gBoxResultado: TGroupBox;
    mmResultado: TMemo;
    IDEScripter1: TIDEScripter;
    PascalStyler: TScrPascalMemoStyler;
    procedure FormCreate(Sender: TObject);
    procedure btnExecutarClick(Sender: TObject);
    procedure LimparResultadoChange(Sender: TObject);
    procedure ScripterError(Sender: TObject; var Msg: string; Row, Col: Integer;
      var ShowException: Boolean);
  private
    procedure RegistrarRotinas;
    procedure CalcularDescontoProc(AMachine: TatVirtualMachine);
    procedure RegistrarMensagemProc(AMachine: TatVirtualMachine);
  end;

var
  MainView: TMainView;

implementation

{$R *.dfm}

procedure TMainView.FormCreate(Sender: TObject);
begin
  Self.RegistrarRotinas;
end;

procedure TMainView.RegistrarRotinas;
begin
  // Funcao: dois parametros e retorno numerico.
  IDEScripter1.DefineMethod('CalcularDesconto', 2, tkFloat, nil, Self.CalcularDescontoProc);

  // Procedimento: um parametro e nenhum retorno.
  IDEScripter1.DefineMethod('RegistrarMensagem', 1, tkNone, nil, Self.RegistrarMensagemProc);
end;

procedure TMainView.CalcularDescontoProc(AMachine: TatVirtualMachine);
begin
  var LValorCompra := AMachine.GetInputArgAsFloat(0);
  var LPercentual := AMachine.GetInputArgAsFloat(1);
  var LDesconto := Sales.Routines.CalcularDesconto(LValorCompra, LPercentual);
  AMachine.ReturnOutputArg(LDesconto);
end;

procedure TMainView.RegistrarMensagemProc(AMachine: TatVirtualMachine);
begin
  var LMensagem := AMachine.GetInputArgAsString(0);
  Sales.Routines.RegistrarMensagem(mmResultado.Lines, LMensagem);
end;

procedure TMainView.btnExecutarClick(Sender: TObject);
begin
  mmResultado.Clear;

  var LValorCompra := StrToFloatDef(edtValorCompra.Text, 0) ;
  if LValorCompra <= 0 then
    raise Exception.Create('O valor da compra deve ser maior que zero.');

  var LPercentual := StrToFloatDef(edtPercentual.Text, 0) ;
  if LPercentual <= 0 then
    raise Exception.Create('Informe um percentual valido.');

  IDEScripter1.SourceCode := mmScript.Lines;
  IDEScripter1.Compile;
  IDEScripter1.ExecuteSubroutine('ProcessarCompra', [LValorCompra, LPercentual]);
end;

procedure TMainView.LimparResultadoChange(Sender: TObject);
begin
  mmResultado.Clear;
end;

procedure TMainView.ScripterError(Sender: TObject; var Msg: string; Row, Col: Integer;
  var ShowException: Boolean);
begin
  if Row > 0 then
    Msg := Format('Linha %d, coluna %d: %s', [Row, Col, Msg]);
end;

end.
