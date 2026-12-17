unit Report.Engine;

interface

uses
  System.SysUtils,
  System.Classes,
  System.Math,
  System.Variants,
  System.StrUtils,
  System.Generics.Collections,
  System.Generics.Defaults,
  Data.DB;

type
  TReportRow = TArray<Variant>;
  TCalculate = function(const AName: string): Variant of object;

  TReportEngine = class
  private type
    TColumn = record
      Index: Integer;
      Caption: string;
    end;
    TSortKey = record
      Index: Integer;
      Descending: Boolean;
    end;
    TSummary = record
      Index: Integer;
      Operation, Scope: string;
    end;
  private
    FData: TDataSet;
    FNames, FOutput: TStringList;
    FColumns: TArray<TColumn>;
    FGroups: TArray<Integer>;
    FSort: TArray<TSortKey>;
    FSummaries: TArray<TSummary>;
    FRows: TList<TReportRow>;
    FLine: string;
    FCellCount: Integer;
    FFormat: TFormatSettings;
    FTitle: string;
    FMode: string;
    function FieldIndex(const AName: string): Integer;
    function DisplayColumn(AIndex: Integer): TColumn;
    function CellText(const AValue: Variant): string;
    procedure LoadRows(ACalculate: TCalculate);
    function CompareRows(const ALeft, ARight: TReportRow): Integer;
    function Aggregate(const ASummary: TSummary; AStart, AStop: Integer): Variant;
    procedure WriteSummaries(const AScope: string; AStart, AStop: Integer);
    procedure WriteRows(ALevel, AStart, AStop: Integer);
    procedure FinishLine;
  public
    constructor Create(AData: TDataSet);
    destructor Destroy; override;
    procedure AddColumn(const AName, ACaption: string; ACalculated: Boolean);
    procedure GroupBy(const AName: string);
    procedure OrderBy(const AName, ADirection: string);
    procedure AddSummary(const AName, AOperation, AScope: string);
    procedure AddCell(const AValue: Variant);
    procedure EndRow;
    procedure Generate(ACalculate: TCalculate);
    function OutputText: string;
    property Title: string read FTitle write FTitle;
    property Mode: string read FMode write FMode;
  end;

implementation

constructor TReportEngine.Create(AData: TDataSet);
begin
  inherited Create;
  FData := AData;
  FNames := TStringList.Create;
  FData.GetFieldNames(FNames);
  FRows := TList<TReportRow>.Create(TComparer<TReportRow>.Construct(Self.CompareRows));
  FOutput := TStringList.Create;
  FFormat := TFormatSettings.Create('pt-BR');
  FMode := 'Report';
  FTitle := 'Orders';
end;

destructor TReportEngine.Destroy;
begin
  FRows.Free;
  FNames.Free;
  FOutput.Free;
  inherited;
end;

function TReportEngine.FieldIndex(const AName: string): Integer;
begin
  Result := FNames.IndexOf(AName);

  if Result < 0 then
    raise EArgumentException.CreateFmt('Unknown column "%s".', [AName]);
end;

function TReportEngine.DisplayColumn(AIndex: Integer): TColumn;
begin
  Result.Caption := FNames[AIndex];
  Result.Index := 0;

  for var I := 0 to High(FColumns) do
  begin
    if FColumns[I].Index = AIndex then
    begin
      Result.Caption := FColumns[I].Caption;
      Result.Index := I;
      Exit;
    end;
  end;
end;

procedure TReportEngine.AddColumn(const AName, ACaption: string; ACalculated: Boolean);
begin
  var LColumn: TColumn;
  if ACalculated then
  begin
    if (FNames.IndexOf(AName) >= 0) or Trim(AName).IsEmpty then
      raise EArgumentException.CreateFmt('Invalid or duplicate calculated column "%s".', [AName]);

    FNames.Add(AName);
  end;

  LColumn.Index := Self.FieldIndex(AName);
  LColumn.Caption := ACaption;
  FColumns := FColumns + [LColumn];
end;

procedure TReportEngine.GroupBy(const AName: string);
begin
  FGroups := FGroups + [Self.FieldIndex(AName)];
end;

procedure TReportEngine.OrderBy(const AName, ADirection: string);
begin
  if not MatchText(ADirection, ['ASC', 'DESC']) then
    raise EArgumentException.Create('OrderBy expects ASC or DESC.');

  var LKey: TSortKey;
  LKey.Index := Self.FieldIndex(AName);
  LKey.Descending := SameText(ADirection, 'DESC');
  FSort := FSort + [LKey];
end;

procedure TReportEngine.AddSummary(const AName, AOperation, AScope: string);
begin
  if not MatchText(AOperation, ['SUM', 'AVG', 'COUNT', 'MIN', 'MAX']) then
    raise EArgumentException.CreateFmt('Unknown summary "%s".', [AOperation]);

  if not MatchText(AScope, ['Group', 'GrandTotal', 'Both']) then
    raise EArgumentException.Create('Use Group, GrandTotal or Both.');

  var LSummary: TSummary;
  LSummary.Index := Self.FieldIndex(AName);
  LSummary.Operation := AOperation.ToUpper;
  LSummary.Scope := AScope;
  FSummaries := FSummaries + [LSummary];
end;

function TReportEngine.CellText(const AValue: Variant): string;
begin
  case VarType(AValue) of
    varDate: Result := FormatDateTime('dd"/"mm"/"yyyy', VarToDateTime(AValue));
    varCurrency, varSingle, varDouble: Result := FormatFloat('0.00', AValue, FFormat);
  else
    Result := VarToStr(AValue);
  end;
end;

procedure TReportEngine.AddCell(const AValue: Variant);
begin
  var LText := Self.CellText(AValue);

  if LText.Contains(';') or LText.Contains('"') or LText.Contains(#13) or LText.Contains(#10) then
    LText := '"' + LText.Replace('"', '""') + '"';

  if FCellCount > 0 then
    FLine := FLine + ';';

  FLine := FLine + LText;
  Inc(FCellCount);
end;

procedure TReportEngine.EndRow;
begin
  FOutput.Add(FLine);
  FLine := '';
  FCellCount := 0;
end;

procedure TReportEngine.FinishLine;
begin
  while FCellCount < Length(FColumns) do
    Self.AddCell('');
  Self.EndRow;
end;

function TReportEngine.OutputText: string;
begin
  if FCellCount > 0 then
    raise EArgumentException.Create('Call EndRow to finish the last row.');

  if FOutput.Count = 0 then
    raise EArgumentException.Create('Call GenerateReport or write rows with AddCell and EndRow.');

  Result := FOutput.Text;
end;

procedure TReportEngine.LoadRows(ACalculate: TCalculate);
begin
  FData.First;
  while not FData.Eof do
  begin
    var LRow: TReportRow;
    SetLength(LRow, FNames.Count);

    for var I := 0 to Pred(FData.FieldCount) do
    begin
      var LField := FData.Fields[I];
      case LField.DataType of
        ftBCD, ftFMTBcd, ftCurrency, ftFloat: LRow[I] := LField.AsCurrency;
        ftDate, ftDateTime: LRow[I] := VarFromDateTime(LField.AsDateTime);
      else
        LRow[I] := LField.Value;
      end;
    end;

    // Each calculation runs once, while Orders points to this order.
    for var I := FData.FieldCount to Pred(FNames.Count) do
    try
      LRow[I] := ACalculate(FNames[I]);

      if VarIsNull(LRow[I]) or VarIsEmpty(LRow[I]) then
        raise EArgumentException.Create('The function must return a value.');

      if VarType(LRow[I]) in [varSingle, varDouble] then
      begin
        var LNumber: Double := LRow[I];
        if IsNan(LNumber) or IsInfinite(LNumber) then
          raise EArgumentException.Create('The function must return a finite number.');
      end;

      if FData.Eof or (FData.Fields[0].Value <> LRow[0]) then
        raise EArgumentException.Create('Calculated columns must not move the cursor.');
    except
      on E: Exception do
        raise EArgumentException.CreateFmt('%s, order %s: %s', [FNames[I], VarToStr(LRow[0]), E.Message]);
    end;
    FRows.Add(LRow);
    FData.Next;
  end;
end;

function TReportEngine.CompareRows(const ALeft, ARight: TReportRow): Integer;
begin
  for var LKey in FSort do
  begin
    var I := LKey.Index;

    if ALeft[I] = ARight[I] then
      Continue;
    if (ALeft[I] < ARight[I]) xor LKey.Descending then
      Exit(-1);
    Exit(1);
  end;
  Result := 0;
end;

// The interval excludes AStop. A grand average always uses the original rows.
function TReportEngine.Aggregate(const ASummary: TSummary; AStart, AStop: Integer): Variant;
begin
  if ASummary.Operation = 'COUNT' then
    Exit(AStop - AStart);

  var LIndex := ASummary.Index;
  Result := FRows[AStart][LIndex];
  if MatchStr(ASummary.Operation, ['SUM', 'AVG']) and not VarIsNumeric(Result) then
    raise EArgumentException.CreateFmt('%s requires a numeric column.', [ASummary.Operation]);

  for var I := Succ(AStart) to Pred(AStop) do
  begin
    var LValue := FRows[I][LIndex];

    if MatchStr(ASummary.Operation, ['SUM', 'AVG']) then
      Result := Result + LValue
    else if ((ASummary.Operation = 'MIN') and (LValue < Result)) or
      ((ASummary.Operation = 'MAX') and (LValue > Result))
    then
      Result := LValue;
  end;
  if ASummary.Operation = 'AVG' then
    Result := Result / (AStop - AStart);
end;

procedure TReportEngine.WriteSummaries(const AScope: string; AStart, AStop: Integer);
begin
  for var LSummary in FSummaries do
  begin
    if MatchText(LSummary.Scope, [AScope, 'Both']) then
    begin
      var LColumn := Self.DisplayColumn(LSummary.Index);
      var LLabel := IfThen(AScope = 'Group', 'Subtotal', 'Grand Total');
      Self.AddCell(Format('%s - %s (%s)', [LLabel, LColumn.Caption, LSummary.Operation]));

      while FCellCount < LColumn.Index do
        Self.AddCell('');
      Self.AddCell(Self.Aggregate(LSummary, AStart, AStop));
      Self.FinishLine;
    end;
  end;
end;

procedure TReportEngine.WriteRows(ALevel, AStart, AStop: Integer);
begin
  if ALevel = Length(FGroups) then
  begin
    for var I := AStart to Pred(AStop) do
    begin
      for var LColumn in FColumns do
        Self.AddCell(FRows[I][LColumn.Index]);
      Self.EndRow;
    end;
    Exit;
  end;

  var LKey := FGroups[ALevel];
  var LFirst := AStart;
  while LFirst < AStop do
  begin
    var LNext := Succ(LFirst);

    while (LNext < AStop) and (FRows[LNext][LKey] = FRows[LFirst][LKey]) do
      Inc(LNext);

    Self.AddCell(Self.DisplayColumn(LKey).Caption + ': ' + Self.CellText(FRows[LFirst][LKey]));
    Self.FinishLine;
    Self.WriteRows(Succ(ALevel), LFirst, LNext);
    Self.WriteSummaries('Group', LFirst, LNext);
    LFirst := LNext;
  end;
end;

procedure TReportEngine.Generate(ACalculate: TCalculate);
begin
  if (FCellCount <> 0) or (FOutput.Count <> 0) then
    raise EArgumentException.Create('Use either GenerateReport or manual rows in a single run.');

  if Length(FColumns) = 0 then
    raise EArgumentException.Create('Add at least one column.');

  if not MatchText(FMode, ['Table', 'Report']) then
    raise EArgumentException.Create('SetReportMode expects Table or Report.');

  Self.LoadRows(ACalculate);
  var LReport := SameText(FMode, 'Report');
  if not LReport then
    FGroups := nil;

  for var I := High(FGroups) downto 0 do
  begin
    var LGroup: TSortKey;
    LGroup.Index := FGroups[I];
    LGroup.Descending := False;

    for var LKey in FSort do
      if LKey.Index = LGroup.Index then
        LGroup.Descending := LKey.Descending;

    FSort := [LGroup] + FSort;
  end;
  Self.OrderBy('id', 'ASC');
  FRows.Sort;

  if LReport and not FTitle.IsEmpty then
  begin
    Self.AddCell(FTitle);
    Self.FinishLine;
  end;

  for var LColumn in FColumns do
    Self.AddCell(LColumn.Caption);

  Self.EndRow;
  Self.WriteRows(0, 0, FRows.Count);

  if LReport and (FRows.Count > 0) then
    Self.WriteSummaries('GrandTotal', 0, FRows.Count);
end;

end.
