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
  ScrMjs,
  MyLib, ScrMws;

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
    btnJavaScript: TButton;
    JavaScriptStyler: TScrJavaScriptMemoStyler;
    procedure FormCreate(Sender: TObject);
    procedure btnExecutarClick(Sender: TObject);
    procedure btnJavaScriptClick(Sender: TObject);
  private

  end;

var
  MainView: TMainView;

implementation

{$R *.dfm}

procedure TMainView.FormCreate(Sender: TObject);
begin
  // Uma unica chamada registra as funcoes da biblioteca MyLib.
  IDEScripter1.AddLibrary(TMyLibrary);
end;

procedure TMainView.btnExecutarClick(Sender: TObject);
begin
  mmResultado.Clear;

  var LIdUser := StrToIntDef(edtIdUser.Text, 0);
  var LPermissionName := edtPermissionName.Text;

  IDEScripter1.Scripts.Clear;
  IDEScripter1.CurrentScript := IDEScripter1.AddScript(IDEScripter1.DefaultLanguage);
  IDEScripter1.SourceCode := mmScript.Lines;
  IDEScripter1.Compile;
  var LResultado := IDEScripter1.ExecuteSubroutineAsVariant('MyFunction', [LIdUser, LPermissionName]);
  mmResultado.Text := VarToStr(LResultado);
end;

procedure TMainView.btnJavaScriptClick(Sender: TObject);
begin
  mmResultado.Clear;
  IDEScripter1.DefaultLanguage := slJavaScript;
  mmScript.SyntaxStyles := JavaScriptStyler;
  gBoxScript.Caption := ' Script JavaScript ';

  mmScript.Lines.Text :=
    'function MyFunction(AIdUser, APermissionName) {' + sLineBreak +
    '  var LResult = "";' + sLineBreak + sLineBreak +
    '  if (GetPermission(AIdUser, APermissionName))' + sLineBreak +
    '    LResult = "Permission YES";' + sLineBreak +
    '  else' + sLineBreak +
    '    return "Permission NO";' + sLineBreak + sLineBreak +
    '  var LMaxDiscount = MaxDiscount(AIdUser);' + sLineBreak +
    '  return LResult + "\r\nMax Discount: " + FloatToStr(LMaxDiscount);' + sLineBreak +
    '}';
end;

end.
