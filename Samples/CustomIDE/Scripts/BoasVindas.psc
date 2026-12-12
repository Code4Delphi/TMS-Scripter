{$FORM TfrmBoasVindas, BoasVindas.sfm}

uses
  Classes,
  Graphics,
  Controls,
  Forms,
  Dialogs,
  StdCtrls;

procedure btnOlaClick(Sender: TObject);
var
  Nome: string;
begin
  Nome := Trim(edtNome.Text);
  ShowMessage('Olá, ' + Nome +
    '! Boas-vindas à Code4Delphi.');
end;

begin
end.
