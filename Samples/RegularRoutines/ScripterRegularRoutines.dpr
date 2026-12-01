program ScripterRegularRoutines;

uses
  Vcl.Forms,
  Main.View in 'Src\Main.View.pas' {MainView},
  Sales.Routines in 'Src\Sales.Routines.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'TMS Scripter - Funcoes e procedimentos regulares';
  Application.CreateForm(TMainView, MainView);
  Application.Run;
end.
