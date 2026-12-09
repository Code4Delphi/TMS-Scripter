program ScripterMyLib;

uses
  Vcl.Forms,
  Main.View in 'Src\Main.View.pas' {MainView},
  MyLib in 'Src\MyLib.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'TMS Scripter - MyLib com AddLibrary';
  Application.CreateForm(TMainView, MainView);
  Application.Run;
end.
