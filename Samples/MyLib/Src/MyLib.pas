unit MyLib;

interface

uses
  atScript;

type
  TMyLibrary = class(TatScripterLibrary)
  private
    procedure GetPermission(AMachine: TatVirtualMachine);

    procedure MaxDiscountProc(AMachine: TatVirtualMachine);
    function MaxDiscount(AIdUser: Integer): Double;
  protected
    procedure Init; override;
  public
    class function LibraryName: string; override;
  end;

implementation

class function TMyLibrary.LibraryName: string;
begin
  Result := 'MyLib';
end;

procedure TMyLibrary.Init;
begin
  // AddLibrary chama Init e disponibiliza as funcoes no mesmo Scripter.
  Scripter.DefineMethod('GetPermission', 2, tkVariant, nil, Self.GetPermission);
  Scripter.DefineMethod('MaxDiscount', 1, tkFloat, nil, Self.MaxDiscountProc);
end;

procedure TMyLibrary.GetPermission(AMachine: TatVirtualMachine);
begin
  var LIdUser := AMachine.GetInputArgAsInteger(0);
  var LPermissionName := AMachine.GetInputArgAsString(1);

  var LResult := (LIdUser = 1) and (LPermissionName = 'add');
  AMachine.ReturnOutputArg(LResult);
end;

procedure TMyLibrary.MaxDiscountProc(AMachine: TatVirtualMachine);
begin
  var LIdUser:= AMachine.GetInputArgAsInteger(0);
  AMachine.ReturnOutputArg(Self.MaxDiscount(LIdUser));
end;

function TMyLibrary.MaxDiscount(AIdUser: Integer): Double;
begin
  Result := AIdUser + 10;
end;

end.
