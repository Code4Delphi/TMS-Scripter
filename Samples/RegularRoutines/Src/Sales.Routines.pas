unit Sales.Routines;

interface

uses
  System.SysUtils,
  System.Classes;

function CalcularDesconto(AValorCompra, APercentual: Double): Double;
procedure RegistrarMensagem(ADestino: TStrings; const AMensagem: string);

implementation

function CalcularDesconto(AValorCompra, APercentual: Double): Double;
begin
  if AValorCompra < 0 then
    raise Exception.Create('O valor da compra nao pode ser negativo.');

  if (APercentual < 0) or (APercentual > 100) then
    raise Exception.Create('O percentual deve estar entre 0 e 100.');

  Result := AValorCompra * APercentual / 100;
end;

procedure RegistrarMensagem(ADestino: TStrings; const AMensagem: string);
begin
  ADestino.Add(AMensagem);
end;

end.
