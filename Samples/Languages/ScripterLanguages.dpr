program ScripterLanguages;

uses
  Vcl.Forms,
  Main.View in 'Src\Main.View.pas' {MainView};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'TMS Scripter - Linguagens / Languages';
  Application.CreateForm(TMainView, MainView);
  Application.Run;
end.
