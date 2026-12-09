unit Sales.Routines;

interface

uses
  System.SysUtils;

function CalcularDesconto(AValorVenda, APercentual: Double): Double;
function CalcularFrete(APesoKg, AValorPorKg: Double): Double;
function CalcularComissao(AValorVenda, APercentual: Double): Double;

implementation

function CalcularDesconto(AValorVenda, APercentual: Double): Double;
begin
  if AValorVenda < 0 then
    raise Exception.Create('O valor da venda nao pode ser negativo.');

  if (APercentual < 0) or (APercentual > 100) then
    raise Exception.Create('O percentual de desconto deve estar entre 0 e 100.');

  Result := AValorVenda * APercentual / 100;
end;

function CalcularFrete(APesoKg, AValorPorKg: Double): Double;
begin
  if APesoKg < 0 then
    raise Exception.Create('O peso nao pode ser negativo.');

  if AValorPorKg < 0 then
    raise Exception.Create('O valor por kg nao pode ser negativo.');

  Result := APesoKg * AValorPorKg;
end;

function CalcularComissao(AValorVenda, APercentual: Double): Double;
begin
  if AValorVenda < 0 then
    raise Exception.Create('A base da comissao nao pode ser negativa.');

  if (APercentual < 0) or (APercentual > 100) then
    raise Exception.Create('O percentual de comissao deve estar entre 0 e 100.');

  Result := AValorVenda * APercentual / 100;
end;

end.
