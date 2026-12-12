{$FORM TfrmWelcome, BoasVindas.sfm}

uses
  Classes,
  Graphics,
  Controls,
  Forms,
  Dialogs,
  StdCtrls;

procedure btnPlayClick(Sender: TObject);
var
  LName: string;
begin
  LName := Trim(edtName.Text);
  ShowMessage('Hi, ' + LName + '! Welcome');
end;

begin
end.
