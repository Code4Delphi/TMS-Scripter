unit Scripter.FastReport;

interface

uses
  atScript,
  frxClass,
  frxDBSet;

type
  TfrxClassLibrary = class(TatScripterLibrary)
  private
    procedure LoadFromFile(AMachine: TatVirtualMachine);
    procedure PrepareReport(AMachine: TatVirtualMachine);
    procedure ShowReport(AMachine: TatVirtualMachine);
  protected
    procedure Init; override;
  public
    class function LibraryName: string; override;
  end;

  TfrxDBSetLibrary = class(TatScripterLibrary)
  protected
    procedure Init; override;
  public
    class function LibraryName: string; override;
  end;

implementation

class function TfrxClassLibrary.LibraryName: string;
begin
  Result := 'frxClass';
end;

procedure TfrxClassLibrary.Init;
begin
  var LReport := Scripter.DefineClass(TfrxReport);
  LReport.DefineMethod('LoadFromFile', 2, tkVariant, nil, Self.LoadFromFile, False, 1,
    'FileName: string; ExceptionIfNotFound: Boolean = False');
  LReport.DefineMethod('PrepareReport', 1, tkVariant, nil, Self.PrepareReport, False, 1,
    'ClearLastReport: Boolean = True');
  LReport.DefineMethod('ShowReport', 1, tkNone, nil, Self.ShowReport, False, 1,
    'ClearLastReport: Boolean = True');
end;

procedure TfrxClassLibrary.LoadFromFile(AMachine: TatVirtualMachine);
begin
  var LReport := AMachine.CurrentObject as TfrxReport;
  var LRaiseIfMissing := (AMachine.InputArgCount > 1) and AMachine.GetInputArgAsBoolean(1);
  AMachine.ReturnOutputArg(LReport.LoadFromFile(AMachine.GetInputArgAsString(0), LRaiseIfMissing));
end;

procedure TfrxClassLibrary.PrepareReport(AMachine: TatVirtualMachine);
begin
  var LReport := AMachine.CurrentObject as TfrxReport;
  var LClear := (AMachine.InputArgCount = 0) or AMachine.GetInputArgAsBoolean(0);
  AMachine.ReturnOutputArg(LReport.PrepareReport(LClear));
end;

procedure TfrxClassLibrary.ShowReport(AMachine: TatVirtualMachine);
begin
  var LReport := AMachine.CurrentObject as TfrxReport;
  var LClear := (AMachine.InputArgCount = 0) or AMachine.GetInputArgAsBoolean(0);
  LReport.ShowReport(LClear);
end;

class function TfrxDBSetLibrary.LibraryName: string;
begin
  Result := 'frxDBSet';
end;

procedure TfrxDBSetLibrary.Init;
begin
  Scripter.DefineClass(TfrxDBDataset);
end;

initialization
  // O Designer acrescenta esses nomes ao uses do script ao inserir os componentes.
  RegisterScripterLibrary(TfrxClassLibrary, True);
  RegisterScripterLibrary(TfrxDBSetLibrary, True);

end.
