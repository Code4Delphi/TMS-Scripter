// Change the title, columns or sort direction, then click Run.
begin
  SetReportMode('Report');
  SetTitle('Orders by Customer');

  AddColumn('customer_name', 'Customer');
  AddColumn('date', 'Date');
  AddColumn('quantity', 'Quantity');
  AddColumn('total', 'Net Amount');

  GroupBy('customer_name');
  OrderBy('date', 'DESC');
  AddSummary('quantity', 'SUM', 'Both');
  AddSummary('total', 'SUM', 'Both');
  GenerateReport;
end.
