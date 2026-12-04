program ScripterJavaScript;

uses
  Vcl.Forms,
  Main.View in 'Src\Main.View.pas' {MainView};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'TMS Scripter - JavaScript';
  Application.CreateForm(TMainView, MainView);
  Application.Run;
end.
