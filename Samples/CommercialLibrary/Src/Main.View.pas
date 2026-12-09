unit Main.View;

interface

uses
  System.SysUtils,
  System.Classes,
  System.Variants,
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
  Sales.ScriptLibrary;

type
  TMainView = class(TForm)
    pnVenda: TPanel;
    lbValorVenda: TLabel;
    edtValorVenda: TEdit;
    lbDesconto: TLabel;
    edtDesconto: TEdit;
    lbPeso: TLabel;
    edtPeso: TEdit;
    lbValorPorKg: TLabel;
    edtValorPorKg: TEdit;
    lbComissao: TLabel;
    edtComissao: TEdit;
    lbRegras: TLabel;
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
  private
    function LerNumero(AEdit: TEdit; const ADescricao: string): Double;
  end;

var
  MainView: TMainView;

implementation

{$R *.dfm}

procedure TMainView.FormCreate(Sender: TObject);
begin
  // Uma unica chamada registra as tres funcoes da biblioteca comercial.
  IDEScripter1.AddLibrary(TCommercialLibrary);
end;

function TMainView.LerNumero(AEdit: TEdit; const ADescricao: string): Double;
begin
  if not TryStrToFloat(Trim(AEdit.Text), Result) then
    raise Exception.CreateFmt('Informe um numero valido para %s.', [ADescricao]);
end;

procedure TMainView.btnExecutarClick(Sender: TObject);
begin
  mmResultado.Clear;

  var LValorVenda := Self.LerNumero(edtValorVenda, 'o valor da venda');
  var LDesconto := Self.LerNumero(edtDesconto, 'o desconto');
  var LPeso := Self.LerNumero(edtPeso, 'o peso');
  var LValorPorKg := Self.LerNumero(edtValorPorKg, 'o valor por kg');
  var LComissao := Self.LerNumero(edtComissao, 'a comissao');

  IDEScripter1.SourceCode := mmScript.Lines;
  IDEScripter1.Compile;
  var LResultado := IDEScripter1.ExecuteSubroutineAsVariant('ProcessarVenda',
    [LValorVenda, LDesconto, LPeso, LValorPorKg, LComissao]);
  mmResultado.Text := VarToStr(LResultado);
end;

procedure TMainView.LimparResultadoChange(Sender: TObject);
begin
  mmResultado.Clear;
end;

end.
