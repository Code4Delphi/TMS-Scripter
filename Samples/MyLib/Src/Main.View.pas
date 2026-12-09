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
    gBoxResult: TGroupBox;
    mmResult: TMemo;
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
  mmResult.Clear;

  var LIdUser := StrToIntDef(edtIdUser.Text, 0);
  var LPermissionName := edtPermissionName.Text;

  IDEScripter1.Scripts.Clear;
  IDEScripter1.CurrentScript := IDEScripter1.AddScript(IDEScripter1.DefaultLanguage);
  IDEScripter1.SourceCode := mmScript.Lines;
  IDEScripter1.Compile;
  var LResult := IDEScripter1.ExecuteSubroutineAsVariant('MyFunction', [LIdUser, LPermissionName]);
  mmResult.Text := VarToStr(LResult);
end;

procedure TMainView.btnJavaScriptClick(Sender: TObject);
begin
  mmResult.Clear;
  IDEScripter1.DefaultLanguage := slJavaScript;
  mmScript.SyntaxStyles := JavaScriptStyler;
  gBoxScript.Caption := ' Script JavaScript ';

  mmScript.Lines.Text :=
    '''
    function MyFunction(AIdUser, APermissionName) {
      var LResult = "";

      if (GetPermission(AIdUser, APermissionName))
        LResult = "Permission YES";
      else
        return "Permission NO";

      var LMaxDiscount = MaxDiscount(AIdUser);
      return LResult + "\r\nMax Discount: " + FloatToStr(LMaxDiscount);
    }
    ''';
end;

end.
