unit Main.View;

interface

uses
  System.SysUtils,
  System.Classes,
  System.Variants,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.StdCtrls,
  Vcl.ScripterInit,
  atScript,
  atScripter,
  ScrMemo,
  ScrMjs,
  ScrMws;

type
  TMainView = class(TForm)
    gBoxEntrada: TGroupBox;
    lbNumero: TLabel;
    edtNumero: TEdit;
    btnExecutar: TButton;
    lbConstante: TLabel;
    gBoxResultados: TGroupBox;
    lbRetorno: TLabel;
    edtRetorno: TEdit;
    lbGlobal: TLabel;
    edtGlobal: TEdit;
    lbComponente: TLabel;
    edtResultadoScript: TEdit;
    gBoxScript: TGroupBox;
    mmScript: TScrMemo;
    atScripter1: TatScripter;
    ScrJavaScriptMemoStyler1: TScrJavaScriptMemoStyler;
    procedure FormCreate(Sender: TObject);
    procedure btnExecutarClick(Sender: TObject);
    procedure atScripter1CompileError(Sender: TObject; var msg: string; row, col: Integer; var ShowException: Boolean);
  private
    procedure GetTotalGlobal(AMachine: TatVirtualMachine);
    procedure SetTotalGlobal(AMachine: TatVirtualMachine);
  end;

const
  MULTIPLICADOR = 2;

var
  MainView: TMainView;
  TotalGlobal: Integer;

implementation

{$R *.dfm}

procedure TMainView.FormCreate(Sender: TObject);
begin
  atScripter1.AddConstant('MULTIPLICADOR', MULTIPLICADOR);
  atScripter1.DefineProp('TotalGlobal', tkInteger, Self.GetTotalGlobal, Self.SetTotalGlobal);
  atScripter1.AddComponent(edtResultadoScript);

  TotalGlobal := 0;
  edtGlobal.Text := TotalGlobal.ToString;
  lbConstante.Caption := Format('Constante do Delphi: MULTIPLICADOR = %d', [MULTIPLICADOR]);
end;

procedure TMainView.GetTotalGlobal(AMachine: TatVirtualMachine);
begin
  AMachine.ReturnOutputArg(TotalGlobal);
end;

procedure TMainView.SetTotalGlobal(AMachine: TatVirtualMachine);
begin
  TotalGlobal := AMachine.GetInputArgAsInteger(0);
end;

procedure TMainView.btnExecutarClick(Sender: TObject);
begin
  edtRetorno.Clear;
  edtResultadoScript.Clear;

  atScripter1.Scripts.Clear;
  atScripter1.CurrentScript := atScripter1.AddScript(slJavaScript);
  atScripter1.SourceCode := mmScript.Lines;
  atScripter1.Compile;

  var LRetorno := atScripter1.ExecuteSubroutineAsVariant('ExecutarExemplo', [edtNumero.Text]);
  edtRetorno.Text := VarToStr(LRetorno);
  edtGlobal.Text := TotalGlobal.ToString;
end;

procedure TMainView.atScripter1CompileError(Sender: TObject; var msg: string; row, col: Integer; var ShowException: Boolean);
begin
  if Row > 0 then
    Msg := Format('Linha %d, coluna %d: %s', [Row, Col, Msg]);
end;

end.
