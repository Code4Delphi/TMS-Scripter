program ScripterGlobals;

uses
  Vcl.Forms,
  Main.View in 'Src\Main.View.pas' {MainView};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'TMS Scripter - Constantes e variaveis globais';
  Application.CreateForm(TMainView, MainView);
  Application.Run;
end.
