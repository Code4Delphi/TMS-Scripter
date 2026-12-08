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
    tabScript01: TTabSheet;
    mmScript01: TScrMemo;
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
    tabScript02: TTabSheet;
    mmScript02: TScrMemo;
    tabScript03: TTabSheet;
    mmScript03: TScrMemo;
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
  MTB_Sales.AppendRecord(['Olivia Wilson', 4, 32.40, 129.60]);
  MTB_Sales.First;

  //Disponibiliza aos scripts as classes, metodos e propriedades de banco de dados, como TDataSet e TField esta declarada em ap_DB
  atScripter1.AddLibrary(TatDBLibrary);
  atScripter1.AddComponent(MTB_Sales);
end;

procedure TMainView.btnRunScriptClick(Sender: TObject);
begin
  var LCurrentMemo := mmScript01;
  if tabScript02.Showing then
    LCurrentMemo := mmScript02
  else if tabScript03.Showing then
    LCurrentMemo := mmScript03;

  atScripter1.SourceCode := LCurrentMemo.Lines;
  atScripter1.Execute;
end;

procedure TMainView.ScripterError(Sender: TObject; var Msg: string; Row, Col: Integer; var ShowException: Boolean);
begin
  if Row > 0 then
    Msg := Format('Line %d %sColumn %d %sMessage: %s', [Row, sLineBreak, Col, sLineBreak, Msg]);
end;

end.
