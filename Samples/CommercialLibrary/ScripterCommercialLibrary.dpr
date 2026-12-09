program ScripterCommercialLibrary;

uses
  Vcl.Forms,
  Main.View in 'Src\Main.View.pas' {MainView},
  Sales.ScriptLibrary in 'Src\Sales.ScriptLibrary.pas',
  Sales.Routines in 'Src\Sales.Routines.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'TMS Scripter - Biblioteca comercial com AddLibrary';
  Application.CreateForm(TMainView, MainView);
  Application.Run;
end.
