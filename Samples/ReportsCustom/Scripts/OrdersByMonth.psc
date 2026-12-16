// The report calls each function once per order.
function OrderMonth;
begin
  Result := FormatDateTime('yyyy-mm', Orders.FieldByName('date').AsDateTime);
end;

function GrossAmount;
begin
  Result := Orders.FieldByName('unit_price').AsCurrency *
            Orders.FieldByName('quantity').AsInteger;
end;

begin
  SetReportMode('Report');
  SetTitle('Monthly Sales');

  AddCalculatedColumn('OrderMonth', 'Month');
  AddColumn('customer_name', 'Customer');
  AddCalculatedColumn('GrossAmount', 'Gross Amount');
  AddColumn('discount', 'Discount');
  AddColumn('total', 'Net Amount');

  GroupBy('OrderMonth');
  OrderBy('GrossAmount', 'DESC');
  AddSummary('GrossAmount', 'SUM', 'Both');
  AddSummary('discount', 'SUM', 'Both');
  AddSummary('total', 'SUM', 'Both');
  GenerateReport;
end.
