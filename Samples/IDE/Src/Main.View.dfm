object MainView: TMainView
  Left = 0
  Top = 0
  Caption = 'TMS Scripter - Show IDE'
  ClientHeight = 441
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 15
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 624
    Height = 441
    Align = alClient
    TabOrder = 0
    ExplicitLeft = -8
    ExplicitTop = -8
    object edtShowIDE: TButton
      Left = 253
      Top = 201
      Width = 75
      Height = 25
      Caption = 'Show IDE'
      TabOrder = 0
      OnClick = edtShowIDEClick
    end
  end
  object IDEScripter1: TIDEScripter
    DefaultLanguage = slPascal
    SaveCompiledCode = False
    ShortBooleanEval = True
    LibOptions.SearchPath.Strings = (
      '$(CURDIR)'
      '$(APPDIR)')
    LibOptions.UseScriptFiles = False
    CallExecHookEvent = False
    Left = 96
    Top = 248
  end
  object IDEEngine1: TIDEEngine
    Scripter = IDEScripter1
    Options.AutoHideTabControl = True
    FileExtPascalUnit = '.psc'
    FileExtForm = '.sfm'
    FileExtBasicUnit = '.bsc'
    FileExtJavaScriptUnit = '.jsc'
    AutoStyler = True
    ProjectExt = '.ssproj'
    Left = 176
    Top = 248
  end
  object IDEDialog1: TIDEDialog
    Engine = IDEEngine1
    Title = 'TMS Scripter IDE - %s'
    IDECloseAction = icaCloseAll
    ShowInTaskBar = False
    Left = 256
    Top = 248
  end
  object frxReport1: TfrxReport
    Version = '2023.1.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 46368.704986377310000000
    ReportOptions.LastChange = 46368.704986377310000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 352
    Top = 144
    Datasets = <>
    Variables = <>
    Style = <>
  end
end
