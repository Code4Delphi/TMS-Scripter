// Each summary has its own scope.
begin
  SetReportMode('Report');
  SetTitle('Order Statistics');

  AddColumn('customer_name', 'Customer');
  AddColumn('id', 'Order ID');
  AddColumn('total', 'Net Amount');
  GroupBy('customer_name');
  OrderBy('total', 'DESC');

  AddSummary('id', 'COUNT', 'Both');
  AddSummary('total', 'MIN', 'Group');
  AddSummary('total', 'MAX', 'Group');
  AddSummary('total', 'AVG', 'Both');
  AddSummary('total', 'SUM', 'GrandTotal');
  GenerateReport;
end.
