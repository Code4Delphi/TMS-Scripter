unit Main.View;

interface

uses
  System.SysUtils,
  System.Classes,
  Data.DB,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  Vcl.ComCtrls,
  Vcl.Grids,
  Vcl.DBGrids,
  Vcl.ScripterInit,
  Vcl.Dialogs,
  FireDAC.Stan.Intf,
  FireDAC.Stan.Option,
  FireDAC.Stan.Param,
  FireDAC.Stan.Error,
  FireDAC.DatS,
  FireDAC.Phys.Intf,
  FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet,
  FireDAC.Comp.Client,
  atScripter,
  ap_DB,
  ScrMemo,
  ScrMps,
  atScript,
  ap_System;

type
  TMainView = class(TForm)
    pnSales: TPanel;
    lbSales: TLabel;
    gridSales: TDBGrid;
    splitterSales: TSplitter;
    pnScripts: TPanel;
    pageControlScripts: TPageControl;
    tabCurrentSale: TTabSheet;
    mmCurrentSale: TScrMemo;
    pnActions: TPanel;
    btnRunScript: TButton;
    DS_Sales: TDataSource;
    MTB_Sales: TFDMemTable;
    MTB_SalesCustomer: TStringField;
    MTB_SalesQuantity: TIntegerField;
    MTB_SalesPrice: TCurrencyField;
    MTB_SalesTotal: TCurrencyField;
    atScripter1: TatScripter;
    ScrPascalMemoStyler1: TScrPascalMemoStyler;
    procedure FormCreate(Sender: TObject);
    procedure btnRunScriptClick(Sender: TObject);
    procedure ScripterError(Sender: TObject; var Msg: string; Row, Col: Integer; var ShowException: Boolean);
  end;

var
  MainView: TMainView;

implementation

{$R *.dfm}

procedure TMainView.FormCreate(Sender: TObject);
begin
  MTB_Sales.CreateDataSet;
  MTB_Sales.AppendRecord(['Cesar Teste', 10, 20, 200]);
  MTB_Sales.AppendRecord(['Alice Johnson', 3, 49.90, 149.70]);
  MTB_Sales.AppendRecord(['Daniel Smith', 5, 12.50, 62.50]);
  MTB_Sales.AppendRecord(['Emma Davis', 2, 89.90, 179.80]);
  MTB_Sales.AppendRecord(['Lucas Brown', 8, 15.75, 126]);
  MTB_Sales.AppendRecord(['Olivia Wilson', 4, 32.40, 129.60]);
  MTB_Sales.AppendRecord(['Noah Miller', 6, 27.25, 163.50]);
  MTB_Sales.First;

  atScripter1.AddLibrary(TatDBLibrary);
  atScripter1.AddComponent(MTB_Sales);
end;

procedure TMainView.btnRunScriptClick(Sender: TObject);
begin
  atScripter1.SourceCode := mmCurrentSale.Lines;
  atScripter1.Execute;
end;

procedure TMainView.ScripterError(Sender: TObject; var Msg: string; Row, Col: Integer;
  var ShowException: Boolean);
begin
  if Row > 0 then
    Msg := Format('Line %d, column %d: %s', [Row, Col, Msg]);
end;

end.
