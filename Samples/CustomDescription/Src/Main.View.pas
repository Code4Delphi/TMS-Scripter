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
    pnPayment: TPanel;
    lbPayment: TLabel;
    gridPayment: TDBGrid;
    splitterPayment: TSplitter;
    pnScripts: TPanel;
    pageControlScripts: TPageControl;
    tabCurrentPayment: TTabSheet;
    mmCurrentPayment: TScrMemo;
    pnActions: TPanel;
    btnRunScript: TButton;
    DS_Payment: TDataSource;
    MTB_Payment: TFDMemTable;
    MTB_PaymentIdCustomer: TIntegerField;
    MTB_PaymentNameCustomer: TStringField;
    MTB_PaymentSaleNumber: TIntegerField;
    MTB_PaymentDate: TDateField;
    MTB_PaymentValue: TCurrencyField;
    atScripter1: TatScripter;
    ScrPascalMemoStyler1: TScrPascalMemoStyler;
    Panel1: TPanel;
    Label1: TLabel;
    mmDescription: TMemo;
    cBoxLanguage: TComboBox;
    Label2: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure btnRunScriptClick(Sender: TObject);
  end;

var
  MainView: TMainView;

implementation

{$R *.dfm}

procedure TMainView.FormCreate(Sender: TObject);
begin
  MTB_Payment.CreateDataSet;
  MTB_Payment.AppendRecord([1, 'Cesar Teste', 1908, EncodeDate(2026, 12, 1), 324.05]);
  MTB_Payment.AppendRecord([2, 'Alice Johnson', 1909, EncodeDate(2026, 12, 2), 149.70]);
  MTB_Payment.AppendRecord([3, 'Daniel Smith', 1910, EncodeDate(2026, 12, 3), 62.50]);
  MTB_Payment.AppendRecord([4, 'Emma Davis', 1911, EncodeDate(2026, 12, 4), 179.80]);
  MTB_Payment.AppendRecord([5, 'Lucas Brown', 1912, EncodeDate(2026, 12, 5), 126.00]);
  MTB_Payment.AppendRecord([6, 'Olivia Wilson', 1913, EncodeDate(2026, 12, 6), 129.60]);
  MTB_Payment.AppendRecord([7, 'Noah Miller', 1914, EncodeDate(2026, 12, 7), 163.50]);
  MTB_Payment.AppendRecord([8, 'Sophia Clark', 1915, EncodeDate(2026, 12, 8), 245.90]);
  MTB_Payment.First;

  atScripter1.AddLibrary(TatDBLibrary);
  atScripter1.AddComponent(MTB_Payment);
  atScripter1.AddComponent(cBoxLanguage);
end;

procedure TMainView.btnRunScriptClick(Sender: TObject);
begin
  atScripter1.SourceCode := mmCurrentPayment.Lines;
  mmDescription.Text := atScripter1.ExecuteAsVariant;
end;

end.
