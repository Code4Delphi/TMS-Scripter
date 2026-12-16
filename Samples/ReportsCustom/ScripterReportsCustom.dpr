program ScripterReportsCustom;

uses
  Vcl.Forms,
  Main.View in 'Src\Main.View.pas' {MainView},
  Report.Engine in 'Src\Report.Engine.pas',
  Report.Script in 'Src\Report.Script.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'TMS Scripter - Custom Reports';
  Application.CreateForm(TMainView, MainView);
  Application.Run;
end.
