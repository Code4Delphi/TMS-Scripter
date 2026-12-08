unit Main.View;

interface

uses
  System.SysUtils,
  System.Classes,
  System.Variants,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.StdCtrls,
  Vcl.ComCtrls,
  Vcl.ScripterInit,
  atScripter,
  ScrMemo,
  ScrMps,
  ScrMbs,
  ScrMjs, ScrMws, atScript;

type
  TMainView = class(TForm)
    gBoxValues: TGroupBox;
    lbValue1: TLabel;
    edtValue1: TEdit;
    lbValue2: TLabel;
    edtValue2: TEdit;
    btnExecute: TButton;
    lbResult: TLabel;
    edtResult: TEdit;
    pageControlScripts: TPageControl;
    tabJavascript: TTabSheet;
    tabPascal: TTabSheet;
    tabBasic: TTabSheet;
    mmJavascript: TScrMemo;
    mmPascal: TScrMemo;
    mmBasic: TScrMemo;
    atScripter1: TatScripter;
    ScrJavaScriptMemoStyler1: TScrJavaScriptMemoStyler;
    ScrPascalMemoStyler1: TScrPascalMemoStyler;
    ScrBasicMemoStyler1: TScrBasicMemoStyler;
    procedure btnExecuteClick(Sender: TObject);
    procedure InputsChange(Sender: TObject);
  private
    procedure ExecuteScript(AMemo: TScrMemo; ALanguage: TScriptLanguage);
  end;

var
  MainView: TMainView;

implementation

{$R *.dfm}

procedure TMainView.btnExecuteClick(Sender: TObject);
begin
  case pageControlScripts.ActivePageIndex of
    0: Self.ExecuteScript(mmPascal, slPascal);
    1: Self.ExecuteScript(mmJavascript, slJavaScript);
    2: Self.ExecuteScript(mmBasic, slBasic);
  end;
end;

procedure TMainView.ExecuteScript(AMemo: TScrMemo; ALanguage: TScriptLanguage);
begin
  edtResult.Clear;
  var LValue1 := Trim(edtValue1.Text).ToInteger;
  var LValue2 := Trim(edtValue2.Text).ToInteger;

  atScripter1.Scripts.Clear;
  atScripter1.CurrentScript := atScripter1.AddScript(ALanguage);
  atScripter1.SourceCode := AMemo.Lines;
  atScripter1.Compile;

  var LResult := atScripter1.ExecuteSubroutineAsVariant('SumValues', [LValue1, LValue2]);
  edtResult.Text := VarToStr(LResult);
end;

procedure TMainView.InputsChange(Sender: TObject);
begin
  edtResult.Clear;
end;

end.
