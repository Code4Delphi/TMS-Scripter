# Custom CSV reports with TMS Scripter

Create reports at runtime in a Delphi VCL application. FireDAC reads 300 sample orders from SQLite. A Pascal script chooses the columns, grouping, sort order and summaries, or writes the rows directly.

## Run the demo

1. Open `ScripterReportsCustom.dproj` in Delphi 12 with TMS Scripter and FireDAC installed. Select **Debug / Win32** and run.
2. Click **Run** to preview `OrdersByCustomer.psc`. Change the report title or change the date sort direction from `DESC` to `ASC` and click **Run** again.
3. Click **Export CSV** to choose where to save the preview, or **Open in Excel** to save a new copy in the Windows temporary folder (`%TEMP%`) and open it in Microsoft Excel. After editing the script, click **Run** again to refresh the preview.
4. Use **Save As** to keep your own copy of a script. **New** starts a table with the order ID column. **Open** loads another `.psc` file.

The project uses the default TMS Setup installation. Set the MSBuild property `TMSScripterDir` if your installation is elsewhere. Keep `Bin\Win32`, `Scripts` and `Data` in their original locations. The application resolves both folders from the executable path. It edits the actual files in `Scripts`, so a rebuild keeps your changes.

## Try the examples

| Script | What to look for |
| --- | --- |
| [AllOrders.psc](Scripts/AllOrders.psc) | One header and 300 data rows with all eight fields. Use this format for Excel filters and formulas. |
| [OrdersByCustomer.psc](Scripts/OrdersByCustomer.psc) | Customer groups, newest orders first, quantity and net amount subtotals. |
| [OrdersByMonth.psc](Scripts/OrdersByMonth.psc) | Calculated month and gross amount. Orders are grouped by year and month and sorted by gross amount. |
| [OrdersSummary.psc](Scripts/OrdersSummary.psc) | Five operations with separate group and overall summaries. |
| [CustomReport.psc](Scripts/CustomReport.psc) | Direct dataset access. Only the 184 orders with a discount are exported. |

## Build a report

```pascal
begin
  SetReportMode('Report');
  SetTitle('Customer Sales');
  AddColumn('customer_name', 'Customer');
  AddColumn('total', 'Net Amount');
  GroupBy('customer_name');
  OrderBy('total', 'DESC');
  AddSummary('total', 'SUM', 'Both');
  GenerateReport;
end.
```

Change `'Report'` to `'Table'` to keep the selected columns and sort order and omit the title, group rows and summaries. Use the table for spreadsheet calculations. Summing a structured report column can count details and subtotals twice.

| Command | Behavior |
| --- | --- |
| `SetReportMode(mode)` | Choose `Report` (default) or `Table`. |
| `SetTitle(text)` | Set the report title. An empty string hides it. |
| `AddColumn(field, caption)` | Append a field to the output in the order specified. |
| `AddCalculatedColumn(name, caption)` | Register a Pascal function by name before using it as a column. |
| `GroupBy(name)` | Start a group when the value changes. Repeat for nested groups. |
| `OrderBy(name, direction)` | Use `ASC` or `DESC`. Groups take precedence, then the requested sort keys, then order ID. |
| `AddSummary(name, operation, scope)` | Use `SUM`, `AVG`, `COUNT`, `MIN` or `MAX`. Select `Group`, `GrandTotal` or `Both` for each calculation. |
| `GenerateReport` | Request automatic output after the main script finishes. |
| `AddCell(value)` and `EndRow` | Write a custom row one cell at a time. Use these instead of `GenerateReport` for manual output. |

### Calculated columns

Declare the function before the main block. Read the current order without moving the cursor. Return a number for a numeric column so it can be sorted and totaled before formatting.

```pascal
function GrossAmount;
begin
  Result := Orders.FieldByName('unit_price').AsCurrency *
            Orders.FieldByName('quantity').AsInteger;
end;
```

Register it with `AddCalculatedColumn('GrossAmount', 'Gross Amount')`. The application evaluates the function once per order. Use its name in `GroupBy`, `OrderBy` and `AddSummary`. For example, `AddSummary('GrossAmount', 'AVG', 'Both')` averages orders in each group and all orders in the report independently.

### Direct access to orders

The read-only `Orders` dataset exposes `id`, `id_customer`, `customer_name`, `date`, `unit_price`, `quantity`, `discount` and `total`. The discount is a monetary amount applied once per order. The net amount is `unit_price * quantity - discount`.

Use `Orders.First`, `Orders.Eof`, `Orders.FieldByName` and `Orders.Next` to choose which rows to write. Both output paths handle quoting and separators. Only run scripts you trust.

## Check the CSV

Files use UTF-8 with a BOM, semicolons, decimal commas and dates in `dd/MM/yyyy` for Excel with Brazilian regional settings. If Excel uses a different separator, import the file with **Data > From Text/CSV** and select the semicolon delimiter.

The sample contains 30 customers and 24 months. The monthly report shows gross sales of **1,382,130.30**, discounts of **103,551.95** and net sales of **1,278,578.35**. The CSV displays the net total as `1278578,35`.

## Source guide

- [Main.View](Src/Main.View.pas) handles the form, script files, FireDAC connection, preview and export. `ConfigureScripter` registers the report commands and the `Orders` dataset. `RunScript` runs the editor contents and returns the CSV.
- [Report.Engine](Src/Report.Engine.pas) sorts typed values in memory, groups rows, computes summaries and formats CSV cells.
