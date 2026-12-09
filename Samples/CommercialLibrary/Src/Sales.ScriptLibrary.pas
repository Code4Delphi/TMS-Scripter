unit Sales.ScriptLibrary;

interface

uses
  atScript,
  Sales.Routines;

type
  TCommercialLibrary = class(TatScripterLibrary)
  private
    procedure CalcularDescontoProc(AMachine: TatVirtualMachine);
    procedure CalcularFreteProc(AMachine: TatVirtualMachine);
    procedure CalcularComissaoProc(AMachine: TatVirtualMachine);
  protected
    procedure Init; override;
  public
    class function LibraryName: string; override;
  end;

implementation

class function TCommercialLibrary.LibraryName: string;
begin
  Result := 'Comercial';
end;

procedure TCommercialLibrary.Init;
begin
  // AddLibrary chama Init e disponibiliza as tres funcoes no mesmo Scripter.
  Scripter.DefineMethod('CalcularDesconto', 2, tkFloat, nil, Self.CalcularDescontoProc);
  Scripter.DefineMethod('CalcularFrete', 2, tkFloat, nil, Self.CalcularFreteProc);
  Scripter.DefineMethod('CalcularComissao', 2, tkFloat, nil, Self.CalcularComissaoProc);
end;

procedure TCommercialLibrary.CalcularDescontoProc(AMachine: TatVirtualMachine);
begin
  var LValorVenda := AMachine.GetInputArgAsFloat(0);
  var LPercentual := AMachine.GetInputArgAsFloat(1);
  AMachine.ReturnOutputArg(Sales.Routines.CalcularDesconto(LValorVenda, LPercentual));
end;

procedure TCommercialLibrary.CalcularFreteProc(AMachine: TatVirtualMachine);
begin
  var LPesoKg := AMachine.GetInputArgAsFloat(0);
  var LValorPorKg := AMachine.GetInputArgAsFloat(1);
  AMachine.ReturnOutputArg(Sales.Routines.CalcularFrete(LPesoKg, LValorPorKg));
end;

procedure TCommercialLibrary.CalcularComissaoProc(AMachine: TatVirtualMachine);
begin
  var LValorVenda := AMachine.GetInputArgAsFloat(0);
  var LPercentual := AMachine.GetInputArgAsFloat(1);
  AMachine.ReturnOutputArg(Sales.Routines.CalcularComissao(LValorVenda, LPercentual));
end;

end.
