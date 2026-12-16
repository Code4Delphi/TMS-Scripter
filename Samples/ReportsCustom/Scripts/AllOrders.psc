// A plain table for filtering and sorting in Excel.
begin
  SetReportMode('Table');
  AddColumn('id', 'Order ID');
  AddColumn('id_customer', 'Customer ID');
  AddColumn('customer_name', 'Customer');
  AddColumn('date', 'Date');
  AddColumn('unit_price', 'Unit Price');
  AddColumn('quantity', 'Quantity');
  AddColumn('discount', 'Discount');
  AddColumn('total', 'Total');
  OrderBy('id', 'ASC');
  GenerateReport;
end.
