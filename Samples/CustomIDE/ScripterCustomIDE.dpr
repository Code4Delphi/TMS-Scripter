program ScripterCustomIDE;

uses
  Vcl.Forms,
  Main.View in 'Src\Main.View.pas' {MainView};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'Code4Delphi - TMS Scripter';
  Application.CreateForm(TMainView, MainView);
  Application.Run;
end.
