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
    edtIdUser: TEdit;
    btnExecutar: TButton;
    gBoxScript: TGroupBox;
    mmScript: TIDEMemo;
    gBoxResultado: TGroupBox;
    mmResultado: TMemo;
    IDEScripter1: TIDEScripter;
    PascalStyler: TScrPascalMemoStyler;
    lbDesconto: TLabel;
    edtPermissionName: TEdit;
    procedure FormCreate(Sender: TObject);
    procedure btnExecutarClick(Sender: TObject);
  private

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

procedure TMainView.btnExecutarClick(Sender: TObject);
begin
  mmResultado.Clear;

  var LIdUser := StrToIntDef(edtIdUser.Text, 0);
  var LPermissionName := edtPermissionName.Text;

  IDEScripter1.SourceCode := mmScript.Lines;
  IDEScripter1.Compile;
  var LResultado := IDEScripter1.ExecuteSubroutineAsVariant('MyFunction', [LIdUser, LPermissionName]);
  mmResultado.Text := VarToStr(LResultado);
end;

end.
