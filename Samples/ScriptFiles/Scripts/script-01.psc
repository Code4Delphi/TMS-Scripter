// Venda padrao: 5% de desconto em compras a partir de R$ 500.
function CalcularDesconto(AValorCompra);
begin
  Result := 0;
  if AValorCompra >= 500 then
    Result := AValorCompra * 0.05;
end;
