unit Main.View;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, IDEDialog, atScript, atScripter, IDEMain;

type
  TMainView = class(TForm)
    Panel1: TPanel;
    edtShowIDE: TButton;
    IDEScripter1: TIDEScripter;
    IDEEngine1: TIDEEngine;
    IDEDialog1: TIDEDialog;
    procedure edtShowIDEClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  MainView: TMainView;

implementation

{$R *.dfm}

procedure TMainView.edtShowIDEClick(Sender: TObject);
begin
//  IDEScripter1.AddComponent(Edit1);
//  IDEScripter1.AddComponent(Edit2);
//  IDEScripter1.AddComponent(Edit3);

  IDEDialog1.Execute;
end;

end.
