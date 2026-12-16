// Write rows directly instead of calling GenerateReport.
begin
  AddCell('Order ID');
  AddCell('Customer');
  AddCell('Discount');
  AddCell('Net Amount');
  EndRow;

  Orders.First;
  while not Orders.Eof do
  begin
    if Orders.FieldByName('discount').AsCurrency > 0 then
    begin
      AddCell(Orders.FieldByName('id').AsInteger);
      AddCell(Orders.FieldByName('customer_name').AsString);
      AddCell(Orders.FieldByName('discount').AsCurrency);
      AddCell(Orders.FieldByName('total').AsCurrency);
      EndRow;
    end;
    Orders.Next;
  end;
end.
