object MainView: TMainView
  Left = 0
  Top = 0
  Caption = 'Code4Delphi - TMS Scripter'
  ClientHeight = 722
  ClientWidth = 1240
  Color = clBtnFace
  Constraints.MinHeight = 570
  Constraints.MinWidth = 1040
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Segoe UI'
  Font.Style = []
  KeyPreview = True
  Menu = MainMenu1
  Position = poScreenCenter
  WindowState = wsMaximized
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  TextHeight = 17
  object SplitterWatchList: TSplitter
    Left = 0
    Top = 560
    Width = 1240
    Height = 6
    Cursor = crVSplit
    Align = alBottom
    ExplicitTop = 563
  end
  object pnHeader: TPanel
    Left = 0
    Top = 0
    Width = 1240
    Height = 39
    Align = alTop
    BevelOuter = bvNone
    Color = clWhite
    ParentBackground = False
    TabOrder = 0
    DesignSize = (
      1240
      39)
    object lbBrand: TLabel
      Left = 14
      Top = 0
      Width = 141
      Height = 39
      AutoSize = False
      Caption = 'Code4Delphi'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 10706200
      Font.Height = -19
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
    end
    object lbProject: TLabel
      Left = 160
      Top = 0
      Width = 610
      Height = 39
      AutoSize = False
      Caption = 'Projeto'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 5913637
      Font.Height = -14
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
    end
    object lbStatus: TLabel
      Left = 1010
      Top = 0
      Width = 214
      Height = 39
      Alignment = taRightJustify
      Anchors = [akTop, akRight]
      AutoSize = False
      Caption = 'Em edi'#231#227'o'
      Layout = tlCenter
    end
  end
  object pnCommands: TPanel
    Left = 0
    Top = 39
    Width = 1240
    Height = 33
    Align = alTop
    BevelOuter = bvNone
    Color = 16184046
    Padding.Left = 2
    Padding.Top = 2
    Padding.Right = 2
    Padding.Bottom = 2
    ParentBackground = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
    ExplicitTop = 37
    object btnNewProject: TButton
      AlignWithMargins = True
      Left = 2
      Top = 2
      Width = 98
      Height = 29
      Cursor = crHandPoint
      Margins.Left = 0
      Margins.Top = 0
      Margins.Bottom = 0
      Action = acNewProject
      Align = alLeft
      Caption = 'New project'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
    object btnOpen: TButton
      AlignWithMargins = True
      Left = 103
      Top = 2
      Width = 60
      Height = 29
      Cursor = crHandPoint
      Margins.Left = 0
      Margins.Top = 0
      Margins.Bottom = 0
      Action = acOpen
      Align = alLeft
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      ExplicitTop = 1
    end
    object btnSave: TButton
      AlignWithMargins = True
      Left = 166
      Top = 2
      Width = 66
      Height = 29
      Cursor = crHandPoint
      Margins.Left = 0
      Margins.Top = 0
      Margins.Bottom = 0
      Action = acSave
      Align = alLeft
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
    end
    object btnNewUnit: TButton
      AlignWithMargins = True
      Left = 235
      Top = 2
      Width = 82
      Height = 29
      Cursor = crHandPoint
      Margins.Left = 0
      Margins.Top = 0
      Margins.Bottom = 0
      Action = acNewUnit
      Align = alLeft
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
    end
    object btnNewForm: TButton
      AlignWithMargins = True
      Left = 320
      Top = 2
      Width = 121
      Height = 29
      Cursor = crHandPoint
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 10
      Margins.Bottom = 0
      Action = acNewForm
      Align = alLeft
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 4
    end
    object btnRun: TButton
      AlignWithMargins = True
      Left = 451
      Top = 2
      Width = 97
      Height = 29
      Cursor = crHandPoint
      Margins.Left = 0
      Margins.Top = 0
      Margins.Bottom = 0
      Action = acRun
      Align = alLeft
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
    end
    object btnStepOver: TButton
      AlignWithMargins = True
      Left = 551
      Top = 2
      Width = 101
      Height = 29
      Cursor = crHandPoint
      Margins.Left = 0
      Margins.Top = 0
      Margins.Bottom = 0
      Action = acStepOver
      Align = alLeft
      Caption = 'Step over F8'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 6
      ExplicitTop = 1
    end
    object btnTraceInto: TButton
      AlignWithMargins = True
      Left = 655
      Top = 2
      Width = 80
      Height = 29
      Cursor = crHandPoint
      Margins.Left = 0
      Margins.Top = 0
      Margins.Bottom = 0
      Action = acTraceInto
      Align = alLeft
      Caption = 'Trace Into F7'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 7
    end
    object btnStop: TButton
      AlignWithMargins = True
      Left = 738
      Top = 2
      Width = 62
      Height = 29
      Cursor = crHandPoint
      Margins.Left = 0
      Margins.Top = 0
      Margins.Bottom = 0
      Action = acStop
      Align = alLeft
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 8
    end
    object btnBreakpoint: TButton
      AlignWithMargins = True
      Left = 803
      Top = 2
      Width = 92
      Height = 29
      Cursor = crHandPoint
      Margins.Left = 0
      Margins.Top = 0
      Margins.Bottom = 0
      Action = acBreakpoint
      Align = alLeft
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 9
    end
    object btnAddWatch: TButton
      AlignWithMargins = True
      Left = 898
      Top = 2
      Width = 83
      Height = 29
      Cursor = crHandPoint
      Margins.Left = 0
      Margins.Top = 0
      Margins.Bottom = 0
      Action = acAddWatch
      Align = alLeft
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 10
    end
    object btnOpenTestProject: TButton
      Left = 1112
      Top = 2
      Width = 126
      Height = 29
      Align = alRight
      Caption = 'Open test project'
      TabOrder = 11
      OnClick = btnOpenTestProjectClick
    end
  end
  object pnFooter: TPanel
    Left = 0
    Top = 687
    Width = 1240
    Height = 35
    Align = alBottom
    BevelOuter = bvNone
    Color = 16184046
    ParentBackground = False
    TabOrder = 4
    object lbDisplay: TLabel
      Left = 0
      Top = 0
      Width = 72
      Height = 35
      Align = alLeft
      AutoSize = False
      Caption = 'Display'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 6702378
      Font.Height = -14
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      Layout = tlCenter
      ExplicitLeft = 16
      ExplicitHeight = 47
    end
    object ckCode: TCheckBox
      Left = 72
      Top = 0
      Width = 69
      Height = 35
      Cursor = crHandPoint
      Align = alLeft
      Caption = 'Code'
      Checked = True
      State = cbChecked
      TabOrder = 0
      OnClick = VisibilityClick
    end
    object ckDesigner: TCheckBox
      Left = 141
      Top = 0
      Width = 90
      Height = 35
      Cursor = crHandPoint
      Align = alLeft
      Caption = 'Designer'
      Checked = True
      State = cbChecked
      TabOrder = 1
      OnClick = VisibilityClick
    end
    object ckObjectInspector: TCheckBox
      Left = 231
      Top = 0
      Width = 139
      Height = 35
      Cursor = crHandPoint
      Align = alLeft
      Caption = ' Object Inspector '
      Checked = True
      State = cbChecked
      TabOrder = 2
      OnClick = VisibilityClick
    end
    object ckSelector: TCheckBox
      Left = 370
      Top = 0
      Width = 90
      Height = 35
      Cursor = crHandPoint
      Align = alLeft
      Caption = 'Selector'
      Checked = True
      State = cbChecked
      TabOrder = 3
      OnClick = VisibilityClick
    end
    object ckPalette: TCheckBox
      Left = 460
      Top = 0
      Width = 86
      Height = 35
      Cursor = crHandPoint
      Align = alLeft
      Caption = ' Palette'
      Checked = True
      State = cbChecked
      TabOrder = 4
      OnClick = VisibilityClick
    end
    object ckWatchList: TCheckBox
      Left = 546
      Top = 0
      Width = 95
      Height = 35
      Cursor = crHandPoint
      Align = alLeft
      Caption = 'Watch list'
      TabOrder = 5
      OnClick = VisibilityClick
    end
    object ckFileTabs: TCheckBox
      Left = 641
      Top = 0
      Width = 90
      Height = 35
      Cursor = crHandPoint
      Align = alLeft
      Caption = 'File tabs'
      Checked = True
      State = cbChecked
      TabOrder = 6
      OnClick = VisibilityClick
    end
  end
  object pnWatchList: TPanel
    Left = 0
    Top = 566
    Width = 1240
    Height = 121
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 3
    object pnWatchListTitle: TPanel
      Left = 0
      Top = 0
      Width = 1240
      Height = 26
      Align = alTop
      Alignment = taLeftJustify
      BevelOuter = bvNone
      Caption = ' Watch List '
      Color = 16184046
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 6702378
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentBackground = False
      ParentFont = False
      TabOrder = 0
    end
    object IDEWatchList: TIDEWatchListView
      Left = 0
      Top = 26
      Width = 1240
      Height = 95
      Align = alClient
      TabOrder = 1
    end
  end
  object pnWorkspace: TPanel
    Left = 0
    Top = 72
    Width = 1240
    Height = 488
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 2
    ExplicitHeight = 494
    object splObjectInspector: TSplitter
      Left = 225
      Top = 34
      Width = 6
      Height = 454
      AutoSnap = False
      Color = 14274244
      MinSize = 150
      ParentColor = False
      ResizeStyle = rsUpdate
      OnMoved = splCodeMoved
      ExplicitLeft = 226
      ExplicitTop = 35
      ExplicitHeight = 460
    end
    object splPalette: TSplitter
      Left = 1054
      Top = 34
      Width = 6
      Height = 454
      Align = alRight
      AutoSnap = False
      Color = 14274244
      MinSize = 150
      ParentColor = False
      ResizeStyle = rsUpdate
      OnMoved = splCodeMoved
      ExplicitLeft = 226
      ExplicitTop = 35
      ExplicitHeight = 460
    end
    object pnNavigation: TPanel
      Left = 0
      Top = 0
      Width = 1240
      Height = 34
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 0
      object pnSelector: TPanel
        Left = 0
        Top = 0
        Width = 225
        Height = 34
        Align = alLeft
        BevelOuter = bvNone
        TabOrder = 0
        object IDESelector: TIDEComponentComboBox
          Left = 5
          Top = 4
          Width = 215
          Height = 25
          Sorted = True
          TabOrder = 0
        end
      end
      object pnFileTabs: TPanel
        Left = 225
        Top = 0
        Width = 1015
        Height = 34
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 1
        object tabFiles: TTabControl
          Left = 0
          Top = 0
          Width = 1015
          Height = 34
          Margins.Right = 10
          Align = alClient
          TabOrder = 0
        end
      end
    end
    object pnObjectInspector: TPanel
      Left = 0
      Top = 34
      Width = 225
      Height = 454
      Align = alLeft
      BevelOuter = bvNone
      TabOrder = 1
      ExplicitHeight = 460
      object pnObjectInspectorTitle: TPanel
        Left = 0
        Top = 0
        Width = 225
        Height = 26
        Align = alTop
        Alignment = taLeftJustify
        BevelOuter = bvNone
        Caption = ' Object Inspector '
        Color = 16184046
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 6702378
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 0
      end
      object tabObjectInspector: TTabControl
        Left = 0
        Top = 26
        Width = 225
        Height = 428
        Align = alClient
        TabOrder = 1
        Tabs.Strings = (
          'Propriedades'
          'Eventos')
        TabIndex = 0
        OnChange = tabObjectInspectorChange
        ExplicitHeight = 434
        object IDEObjectInspector: TIDEInspector
          Left = 4
          Top = 28
          Width = 217
          Height = 396
          Align = alClient
          BorderStyle = bsNone
          Color = clBtnFace
          TabOrder = 0
          OnUpdate = IDEObjectInspectorUpdate
          ExplicitHeight = 402
        end
      end
    end
    object pnPalette: TPanel
      Left = 1060
      Top = 34
      Width = 180
      Height = 454
      Align = alRight
      BevelOuter = bvNone
      TabOrder = 3
      ExplicitHeight = 460
      object pnPaletteTitle: TPanel
        Left = 0
        Top = 0
        Width = 180
        Height = 26
        Align = alTop
        Alignment = taLeftJustify
        BevelOuter = bvNone
        Caption = ' Palette '
        Color = 16184046
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 6702378
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 0
        object btnConfigPalette: TSpeedButton
          Left = 157
          Top = 0
          Width = 23
          Height = 26
          Hint = 'Config'
          Align = alRight
          Glyph.Data = {
            7E040000424D7E040000000000007E0300002800000010000000100000000100
            08000000000000010000D10E0000D10E0000D2000000D200000000600000006A
            000000730000007B0000037B03000084030003840300038F0300007306000373
            0600038F0600068F06000B580B001C730B00117B0B0006840B00068F0B000B8F
            0B0006980B001C601100406A11000B7B11000BA1110011601600237B1600387B
            160016841600318F1600388F16000B9816000BA1160011A116002A731C002384
            1C001C8F1C0011A11C001CA11C0011AB1C00117323000B8F2300238F230016B6
            2300506A2A000B732A001C842A0023842A002AA12A0016B62A00407B31002A84
            3100608431005898310073A1310038AB31001CC03100383838005048380023C0
            38001CCA380023CA380040404000605840000B8F4000488F4000738F40001198
            400031C0400023CA400048484800585048006A5848007358480048B6480058B6
            48002ACA480011315000505050005058500048CA50002AD4500031D450002AE0
            500031E050001640580031E05800163160001C5060002A50600058586000A184
            60006AAB6000A1B6600060C0600040E0600048E0600038EA6000062A6A001638
            6A0038486A000B6A6A00C0986A0058A16A0058CA6A0038EA6A0040EA6A00002A
            7300164073002A50730073737300A18F730011317B0000387B0011387B001148
            7B0050F47B0016488400316A8400586A840084848400848F84001C988400B6A1
            840000488F0003488F0000508F000B588F00317B8F008F8F8F007BE08F000050
            9800035098000B5898001158980084EA980073F498000658A1000060A1001160
            A1001660A1001173A1001C7BA100238FA100B6ABA10098EAA1000060AB000B6A
            AB00116AAB000B73AB004898AB005898AB008FB6AB000073B6000673B6001673
            B600067BB6002A8FB60084B6B600037BC000067BC000167BC0000084C0000384
            C0000684C0000B84C000C0C0C000C0CAC0000384CA00068FCA000B8FCA00168F
            CA001198CA002398CA004098CA0048B6CA0084C0CA00CACACA00D4D4CA000B8F
            D400118FD400168FD4002A8FD4001C98D4003198D4002AA1D4002AABD400ABCA
            D400D4D4D400E0EAD4001698E0002398E0002A98E0001CA1E00023A1E0002AA1
            E00038A1E00048ABE00050B6E00023A1EA0031A1EA002AABEA0031ABEA0038B6
            EA0040B6EA0050B6EA0031ABF40031B6F40038B6F400FF00FF0040B6FF00FFFF
            FF00CFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCF7569CFCFCF
            CFCFCFCFCFCFCFCF8483618AA96A6F7BCFCFCFCFCFCFCFCFB6C17B9FB5829A9E
            CFCFCFCFCFCFCF7099C8C7C1B5B3A89A6962CFCFCFCFCF6EBECEC8C3747D9E9A
            7C71CFCFCFCFCFC4C9C8CBBA4C539A9DA294CFCFCFCFCF268DC8CBBA4C56A8A3
            A3CFCF3F0900183978B7ADAF4457A9A9CFCFCF1A50231D39273E2E7937479BA3
            CFCFCF0D505443392F25110E2ACFCFCFCFCF2823545466651510100619CFCFCF
            CFCF80725F50AF7F17040A1049CFCFCFCFCFCF4A5050AF7F2D25111BCFCFCFCF
            CFCFCFCF5D50A46C303548CFCFCFCFCFCFCFCFCFCF4A6D45341FCFCFCFCFCFCF
            CFCF}
          PopupMenu = pMenuConfigPalette
          OnClick = btnConfigPaletteClick
          ExplicitLeft = 80
          ExplicitHeight = 22
        end
      end
      object IDEPalette: TIDEPaletteButtons
        Left = 0
        Top = 26
        Width = 180
        Height = 428
        Align = alClient
        BevelKind = bkFlat
        BorderStyle = bsNone
        ButtonFlow = cbfVertical
        ButtonHeight = 26
        ButtonWidth = 26
        ButtonOptions = [boFullSize, boShowCaptions, boBoldCaptions, boUsePlusMinus]
        Categories = <
          item
            Caption = 'Standard'
            Color = 16053492
            Collapsed = False
            Items = <
              item
                Caption = 'TMainMenu'
              end
              item
                Caption = 'TPopupMenu'
              end
              item
                Caption = 'TLabel'
              end
              item
                Caption = 'TEdit'
              end
              item
                Caption = 'TMemo'
              end
              item
                Caption = 'TButton'
              end
              item
                Caption = 'TCheckBox'
              end
              item
                Caption = 'TRadioButton'
              end
              item
                Caption = 'TListBox'
              end
              item
                Caption = 'TComboBox'
              end
              item
                Caption = 'TGroupBox'
              end
              item
                Caption = 'TPanel'
              end
              item
                Caption = 'TRadioGroup'
              end>
          end
          item
            Caption = 'Additional'
            Color = 15395839
            Collapsed = False
            Items = <
              item
                Caption = 'TBitBtn'
              end
              item
                Caption = 'TSpeedButton'
              end
              item
                Caption = 'TMaskEdit'
              end
              item
                Caption = 'TImage'
              end
              item
                Caption = 'TShape'
              end
              item
                Caption = 'TBevel'
              end
              item
                Caption = 'TStaticText'
              end
              item
                Caption = 'TSplitter'
              end>
          end
          item
            Caption = 'Win32'
            Color = 16771839
            Collapsed = False
            Items = <
              item
                Caption = 'TTabControl'
              end
              item
                Caption = 'TPageControl'
              end
              item
                Caption = 'TImageList'
              end
              item
                Caption = 'TProgressBar'
              end
              item
                Caption = 'TTreeView'
              end
              item
                Caption = 'TListView'
              end
              item
                Caption = 'TDateTimePicker'
              end>
          end
          item
            Caption = 'Dialogs'
            Color = 16771818
            Collapsed = False
            Items = <
              item
                Caption = 'TOpenDialog'
              end
              item
                Caption = 'TSaveDialog'
              end
              item
                Caption = 'TFontDialog'
              end
              item
                Caption = 'TColorDialog'
              end
              item
                Caption = 'TPrintDialog'
              end
              item
                Caption = 'TPrinterSetupDialog'
              end>
          end>
        RegularButtonColor = clWhite
        SelectedButtonColor = 15132390
        TabOrder = 1
        CategoryColor = clNone
        CategoryColorTo = clNone
        ExplicitTop = 210
        ExplicitHeight = 434
      end
    end
    object pnCenter: TPanel
      Left = 231
      Top = 34
      Width = 823
      Height = 454
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 2
      OnResize = pnCenterResize
      ExplicitHeight = 460
      object splCode: TSplitter
        Left = 417
        Top = 0
        Width = 6
        Height = 454
        AutoSnap = False
        Color = 14274244
        MinSize = 150
        ParentColor = False
        ResizeStyle = rsUpdate
        OnMoved = splCodeMoved
        ExplicitLeft = 423
        ExplicitTop = -6
        ExplicitHeight = 460
      end
      object pnCode: TPanel
        Left = 0
        Top = 0
        Width = 417
        Height = 454
        Align = alLeft
        BevelOuter = bvNone
        TabOrder = 0
        OnEnter = AreaEnter
        ExplicitHeight = 460
        object pnCodeTitle: TPanel
          Left = 0
          Top = 0
          Width = 417
          Height = 26
          Align = alTop
          Alignment = taLeftJustify
          BevelOuter = bvNone
          Caption = ' Code '
          Color = 16184046
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 6702378
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentBackground = False
          ParentFont = False
          TabOrder = 0
        end
        object IDECode: TIDEMemo
          Left = 0
          Top = 26
          Width = 417
          Height = 428
          Cursor = crIBeam
          ActiveLineSettings.ShowActiveLine = False
          ActiveLineSettings.ShowActiveLineIndicator = False
          ActiveLineSettings.ActiveLineColor = 10066380
          ActiveLineSettings.ActiveLineTextColor = clBlack
          Align = alClient
          AutoCompletion.Font.Charset = DEFAULT_CHARSET
          AutoCompletion.Font.Color = clWindowText
          AutoCompletion.Font.Height = -12
          AutoCompletion.Font.Name = 'Segoe UI'
          AutoCompletion.Font.Style = []
          AutoCompletion.StartToken = '(.'
          AutoCorrect.Active = True
          AutoHintParameterPosition = hpBelowCode
          BkColor = clWindow
          BookmarkGlyph.Data = {
            36050000424D3605000000000000360400002800000010000000100000000100
            0800000000000001000000000000000000000001000000000000000000000000
            80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
            A6000020400000206000002080000020A0000020C0000020E000004000000040
            20000040400000406000004080000040A0000040C0000040E000006000000060
            20000060400000606000006080000060A0000060C0000060E000008000000080
            20000080400000806000008080000080A0000080C0000080E00000A0000000A0
            200000A0400000A0600000A0800000A0A00000A0C00000A0E00000C0000000C0
            200000C0400000C0600000C0800000C0A00000C0C00000C0E00000E0000000E0
            200000E0400000E0600000E0800000E0A00000E0C00000E0E000400000004000
            20004000400040006000400080004000A0004000C0004000E000402000004020
            20004020400040206000402080004020A0004020C0004020E000404000004040
            20004040400040406000404080004040A0004040C0004040E000406000004060
            20004060400040606000406080004060A0004060C0004060E000408000004080
            20004080400040806000408080004080A0004080C0004080E00040A0000040A0
            200040A0400040A0600040A0800040A0A00040A0C00040A0E00040C0000040C0
            200040C0400040C0600040C0800040C0A00040C0C00040C0E00040E0000040E0
            200040E0400040E0600040E0800040E0A00040E0C00040E0E000800000008000
            20008000400080006000800080008000A0008000C0008000E000802000008020
            20008020400080206000802080008020A0008020C0008020E000804000008040
            20008040400080406000804080008040A0008040C0008040E000806000008060
            20008060400080606000806080008060A0008060C0008060E000808000008080
            20008080400080806000808080008080A0008080C0008080E00080A0000080A0
            200080A0400080A0600080A0800080A0A00080A0C00080A0E00080C0000080C0
            200080C0400080C0600080C0800080C0A00080C0C00080C0E00080E0000080E0
            200080E0400080E0600080E0800080E0A00080E0C00080E0E000C0000000C000
            2000C0004000C0006000C0008000C000A000C000C000C000E000C0200000C020
            2000C0204000C0206000C0208000C020A000C020C000C020E000C0400000C040
            2000C0404000C0406000C0408000C040A000C040C000C040E000C0600000C060
            2000C0604000C0606000C0608000C060A000C060C000C060E000C0800000C080
            2000C0804000C0806000C0808000C080A000C080C000C080E000C0A00000C0A0
            2000C0A04000C0A06000C0A08000C0A0A000C0A0C000C0A0E000C0C00000C0C0
            2000C0C04000C0C06000C0C08000C0C0A000F0FBFF00A4A0A000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00FDFD25252525
            2525252525252525FDFDFD2E25FFFFFFFFFFFFFFFFFFFF25FDFDFD2525252525
            2525252525252525FDFD9A9AB7B7B7B7B7B7B7B7B7B72525FDFDFD25B7B7B7B7
            B7B7B7B7B7B72525FDFD9A9AB7B7B7B7B7B7B7B7B7B72525FDFDFD25BFB7BFBF
            B7B7B7B7B7B72525FDFD9A9ABFBFBFB7BFBFB7B7B7B72525FDFDFD25BFBFBFBF
            BFB7BFBFB7B72525FDFD9A9ABFBFBFB7BFBFBFB7BFB72525FDFDFD25BFBFBFBF
            BFBFBFBFBFB72525FDFD9A9ABFBFBFBFBFB7BFBFB7B72525FDFDFD25BFBFBFBF
            BFBFBFBFBFB72525FDFD9A9ABFBFBFBFBFBFBFBFBFB725FDFDFDFD2525252525
            25252525252525FDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFD}
          BorderStyle = bsSingle
          BreakpointColor = 16762823
          BreakpointTextColor = clBlack
          ClipboardFormats = [cfText]
          CodeFolding.Enabled = False
          CodeFolding.LineColor = clGray
          Ctl3D = False
          DelErase = True
          EnhancedHomeKey = False
          Gutter.Font.Charset = DEFAULT_CHARSET
          Gutter.Font.Color = clWindowText
          Gutter.Font.Height = -13
          Gutter.Font.Name = 'Consolas'
          Gutter.Font.Style = []
          Gutter.GutterColorTo = clBtnFace
          Gutter.LineNumberTextColor = clWindowText
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -14
          Font.Name = 'Consolas'
          Font.Style = []
          HiddenCaret = False
          Lines.Strings = (
            '')
          MarkerList.UseDefaultMarkerImageIndex = False
          MarkerList.DefaultMarkerImageIndex = -1
          MarkerList.ImageTransparentColor = 33554432
          OleDropTarget = []
          PrintOptions.MarginLeft = 0
          PrintOptions.MarginRight = 0
          PrintOptions.MarginTop = 0
          PrintOptions.MarginBottom = 0
          PrintOptions.PageNr = False
          PrintOptions.PrintLineNumbers = False
          RightMarginColor = 14869218
          ScrollHint = False
          SelColor = clHighlightText
          SelBkColor = clHighlight
          ShowRightMargin = True
          SmartTabs = False
          TabOrder = 1
          TabStop = True
          TrimTrailingSpaces = False
          UILanguage.ScrollHint = 'Row'
          UILanguage.Undo = 'Undo'
          UILanguage.Redo = 'Redo'
          UILanguage.Copy = 'Copy'
          UILanguage.Cut = 'Cut'
          UILanguage.Paste = 'Paste'
          UILanguage.Delete = 'Delete'
          UILanguage.SelectAll = 'Select All'
          UrlStyle.TextColor = clBlue
          UrlStyle.BkColor = clWhite
          UrlStyle.Style = [fsUnderline]
          UseStyler = True
          Version = '3.9.3.0'
          WordWrap = wwNone
          ExplicitHeight = 434
        end
      end
      object pnDesigner: TPanel
        Left = 423
        Top = 0
        Width = 400
        Height = 454
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 1
        OnEnter = AreaEnter
        ExplicitHeight = 460
        object pnDesignerTitle: TPanel
          Left = 0
          Top = 0
          Width = 400
          Height = 26
          Align = alTop
          Alignment = taLeftJustify
          BevelOuter = bvNone
          Caption = '  Designer'
          Color = 16184046
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 6702378
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentBackground = False
          ParentFont = False
          TabOrder = 0
        end
        object IDEDesigner: TIDEFormDesignControl
          Left = 0
          Top = 26
          Width = 400
          Height = 428
          Align = alClient
          Color = clAppWorkSpace
          ParentColor = False
          ExplicitHeight = 434
        end
      end
    end
  end
  object IDEScripter: TIDEScripter
    DefaultLanguage = slPascal
    SaveCompiledCode = False
    ShortBooleanEval = True
    LibOptions.SearchPath.Strings = (
      '$(CURDIR)'
      '$(APPDIR)')
    LibOptions.UseScriptFiles = False
    CallExecHookEvent = False
    Left = 340
    Top = 382
  end
  object IDEEngine: TIDEEngine
    DesignControl = IDEDesigner
    Inspector = IDEObjectInspector
    ComponentCombo = IDESelector
    Scripter = IDEScripter
    PaletteButtons = IDEPalette
    WatchList = IDEWatchList
    Memo = IDECode
    TabControl = tabFiles
    Options.AutoHideTabControl = False
    FileExtPascalUnit = '.psc'
    FileExtForm = '.sfm'
    FileExtBasicUnit = '.bsc'
    FileExtJavaScriptUnit = '.jsc'
    AutoStyler = True
    OnActiveFileChanged = IDEEngineActiveFileChanged
    OnSaveDialog = IDEEngineSaveDialog
    ProjectExt = '.ssproj'
    Left = 424
    Top = 382
  end
  object dlgSave: TSaveDialog
    DefaultExt = 'ssproj'
    Filter = 'Projeto do TMS Scripter (*.ssproj)|*.ssproj'
    Options = [ofOverwritePrompt, ofHideReadOnly, ofNoChangeDir, ofPathMustExist, ofEnableSizing]
    Title = 'Salvar projeto'
    Left = 688
    Top = 379
  end
  object dlgOpen: TOpenDialog
    DefaultExt = 'ssproj'
    Filter = 'Projeto do TMS Scripter (*.ssproj)|*.ssproj'
    Options = [ofHideReadOnly, ofNoChangeDir, ofFileMustExist, ofEnableSizing]
    Title = 'Abrir projeto'
    Left = 768
    Top = 379
  end
  object actionList: TActionList
    OnUpdate = actionListUpdate
    Left = 600
    Top = 379
    object acNewProject: TAction
      Caption = 'New Project'
      Hint = 'Criar um projeto em branco'
      OnExecute = acNewProjectExecute
    end
    object acOpen: TAction
      Caption = 'Open'
      Hint = 'Abrir projeto (Ctrl+O)'
      ShortCut = 16463
      OnExecute = acOpenExecute
    end
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Salvar projeto e arquivos (Ctrl+S)'
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acNewUnit: TAction
      Caption = 'New unit'
      Hint = 'Adicionar unidade de c'#243'digo'
      OnExecute = acNewUnitExecute
    end
    object acNewForm: TAction
      Caption = 'New form'
      Hint = 'Adicionar formul'#225'rio'
      OnExecute = acNewFormExecute
    end
    object acRun: TAction
      Caption = 'Run F9'
      Hint = 'Executar ou continuar (F9)'
      ShortCut = 120
      OnExecute = acRunExecute
    end
    object acStepOver: TAction
      Caption = 'Step over'
      Hint = 'Avan'#231'ar sem entrar na rotina (F8)'
      ShortCut = 119
      OnExecute = acStepOverExecute
    end
    object acTraceInto: TAction
      Caption = 'Trace into'
      Hint = 'Entrar na rotina (F7)'
      ShortCut = 118
      OnExecute = acTraceIntoExecute
    end
    object acStop: TAction
      Caption = 'Stop'
      Hint = 'Interromper (Ctrl+F2)'
      ShortCut = 16497
      OnExecute = acStopExecute
    end
    object acBreakpoint: TAction
      Caption = 'Breakpoint'
      Hint = 'Alternar ponto de parada (F5)'
      ShortCut = 116
      OnExecute = acBreakpointExecute
    end
    object acAddWatch: TAction
      Caption = 'Add watch'
      Hint = 'Adicionar observa'#231#227'o (Ctrl+F5)'
      ShortCut = 16500
      OnExecute = acAddWatchExecute
    end
  end
  object MainMenu1: TMainMenu
    Left = 512
    Top = 381
    object File1: TMenuItem
      Caption = 'File'
      object Newproject1: TMenuItem
        Action = acNewProject
      end
      object Open1: TMenuItem
        Action = acOpen
      end
      object Save1: TMenuItem
        Action = acSave
      end
      object Newunit1: TMenuItem
        Action = acNewUnit
      end
      object NewForm1: TMenuItem
        Action = acNewForm
      end
    end
    object Run1: TMenuItem
      Caption = 'Run'
      object Run2: TMenuItem
        Action = acRun
        Caption = 'Executar'
      end
      object Stop1: TMenuItem
        Action = acStop
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object StepOver1: TMenuItem
        Action = acStepOver
      end
      object raceinto1: TMenuItem
        Action = acTraceInto
      end
      object Stop2: TMenuItem
        Action = acStop
      end
      object Breakpoint1: TMenuItem
        Action = acBreakpoint
      end
      object Addwatch1: TMenuItem
        Action = acAddWatch
      end
    end
  end
  object pMenuConfigPalette: TPopupMenu
    Left = 960
    Top = 152
    object CollapseAll1: TMenuItem
      Caption = 'Collapse All'
      OnClick = CollapseAll1Click
    end
    object ExpandAll1: TMenuItem
      Caption = 'Expand All'
      OnClick = ExpandAll1Click
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object abWin322: TMenuItem
      Caption = 'Tab Win32'
      object Unregister2: TMenuItem
        Caption = 'Unregister'
        OnClick = Unregister2Click
      end
      object Register2: TMenuItem
        Caption = 'Register'
        OnClick = Register2Click
      end
    end
  end
end
