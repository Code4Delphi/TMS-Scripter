// Venda promocional: 10% de desconto em compras a partir de R$ 300.
function CalcularDesconto(AValorCompra);
begin
  Result := 0;
  if AValorCompra >= 300 then
    Result := AValorCompra * 0.10;
end;
