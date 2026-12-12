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
  Position = poScreenCenter
  WindowState = wsMaximized
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  TextHeight = 17
  object pnTopo: TPanel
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
    object lbMarca: TLabel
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
    object lbProjeto: TLabel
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
    object lbEstado: TLabel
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
  object pnComandos: TPanel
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
    object btnNovoProjeto: TButton
      AlignWithMargins = True
      Left = 2
      Top = 2
      Width = 98
      Height = 29
      Cursor = crHandPoint
      Margins.Left = 0
      Margins.Top = 0
      Margins.Bottom = 0
      Action = acNovoProjeto
      Align = alLeft
      Caption = 'New project'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      ExplicitLeft = 12
      ExplicitTop = 6
      ExplicitHeight = 32
    end
    object btnAbrir: TButton
      AlignWithMargins = True
      Left = 103
      Top = 2
      Width = 60
      Height = 29
      Cursor = crHandPoint
      Margins.Left = 0
      Margins.Top = 0
      Margins.Bottom = 0
      Action = acAbrir
      Align = alLeft
      Caption = 'Open'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      ExplicitLeft = 114
      ExplicitTop = 6
      ExplicitHeight = 32
    end
    object btnSalvar: TButton
      AlignWithMargins = True
      Left = 166
      Top = 2
      Width = 66
      Height = 29
      Cursor = crHandPoint
      Margins.Left = 0
      Margins.Top = 0
      Margins.Bottom = 0
      Action = acSalvar
      Align = alLeft
      Caption = 'Save'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      ExplicitLeft = 178
      ExplicitTop = 6
      ExplicitHeight = 32
    end
    object btnNovaUnit: TButton
      AlignWithMargins = True
      Left = 235
      Top = 2
      Width = 82
      Height = 29
      Cursor = crHandPoint
      Margins.Left = 0
      Margins.Top = 0
      Margins.Bottom = 0
      Action = acNovaUnit
      Align = alLeft
      Caption = 'New unit'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      ExplicitLeft = 257
      ExplicitTop = 6
      ExplicitHeight = 32
    end
    object btnNovoForm: TButton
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
      Action = acNovoForm
      Align = alLeft
      Caption = 'New form'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      ExplicitLeft = 343
      ExplicitTop = 6
      ExplicitHeight = 32
    end
    object btnExecutar: TButton
      AlignWithMargins = True
      Left = 451
      Top = 2
      Width = 97
      Height = 29
      Cursor = crHandPoint
      Margins.Left = 0
      Margins.Top = 0
      Margins.Bottom = 0
      Action = acExecutar
      Align = alLeft
      Caption = 'Run F9'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      ExplicitLeft = 477
      ExplicitTop = 6
      ExplicitHeight = 32
    end
    object btnPasso: TButton
      AlignWithMargins = True
      Left = 551
      Top = 2
      Width = 101
      Height = 29
      Cursor = crHandPoint
      Margins.Left = 0
      Margins.Top = 0
      Margins.Bottom = 0
      Action = acPasso
      Align = alLeft
      Caption = 'Step over F8'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 6
      ExplicitLeft = 580
      ExplicitTop = 6
      ExplicitHeight = 32
    end
    object btnEntrar: TButton
      AlignWithMargins = True
      Left = 655
      Top = 2
      Width = 80
      Height = 29
      Cursor = crHandPoint
      Margins.Left = 0
      Margins.Top = 0
      Margins.Bottom = 0
      Action = acEntrar
      Align = alLeft
      Caption = 'Trace Into F7'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 7
      ExplicitLeft = 687
      ExplicitTop = 6
      ExplicitHeight = 32
    end
    object btnParar: TButton
      AlignWithMargins = True
      Left = 738
      Top = 2
      Width = 62
      Height = 29
      Cursor = crHandPoint
      Margins.Left = 0
      Margins.Top = 0
      Margins.Bottom = 0
      Action = acParar
      Align = alLeft
      Caption = 'Stop'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 8
      ExplicitLeft = 773
      ExplicitTop = 6
      ExplicitHeight = 32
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
      ExplicitLeft = 845
      ExplicitTop = 6
      ExplicitHeight = 32
    end
    object btnObservar: TButton
      AlignWithMargins = True
      Left = 898
      Top = 2
      Width = 83
      Height = 29
      Cursor = crHandPoint
      Margins.Left = 0
      Margins.Top = 0
      Margins.Bottom = 0
      Action = acObservar
      Align = alLeft
      Caption = 'Add watch'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 10
      ExplicitLeft = 941
      ExplicitTop = 6
      ExplicitHeight = 32
    end
  end
  object pnRodape: TPanel
    Left = 0
    Top = 687
    Width = 1240
    Height = 35
    Align = alBottom
    BevelOuter = bvNone
    Color = 16184046
    ParentBackground = False
    TabOrder = 4
    ExplicitTop = 693
    object lbExibir: TLabel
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
    object ckCodigo: TCheckBox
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
      OnClick = VisibilidadeClick
      ExplicitHeight = 47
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
      OnClick = VisibilidadeClick
      ExplicitLeft = 162
      ExplicitHeight = 47
    end
    object ckInspetor: TCheckBox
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
      OnClick = VisibilidadeClick
      ExplicitHeight = 47
    end
    object ckSeletor: TCheckBox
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
      OnClick = VisibilidadeClick
      ExplicitLeft = 382
      ExplicitHeight = 47
    end
    object ckPaleta: TCheckBox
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
      OnClick = VisibilidadeClick
      ExplicitHeight = 47
    end
    object ckObservacoes: TCheckBox
      Left = 546
      Top = 0
      Width = 95
      Height = 35
      Cursor = crHandPoint
      Align = alLeft
      Caption = 'Watch list'
      Checked = True
      State = cbChecked
      TabOrder = 5
      OnClick = VisibilidadeClick
      ExplicitHeight = 47
    end
    object ckArquivos: TCheckBox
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
      OnClick = VisibilidadeClick
      ExplicitLeft = 652
      ExplicitHeight = 47
    end
  end
  object pnObservacoes: TPanel
    Left = 0
    Top = 566
    Width = 1240
    Height = 121
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 3
    ExplicitTop = 554
    object pnTituloObservacoes: TPanel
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
    object IDEObservacoes: TIDEWatchListView
      Left = 0
      Top = 26
      Width = 1240
      Height = 95
      Align = alClient
      TabOrder = 1
    end
  end
  object pnTrabalho: TPanel
    Left = 0
    Top = 72
    Width = 1240
    Height = 494
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 2
    ExplicitTop = 83
    ExplicitHeight = 471
    object pnNavegacao: TPanel
      Left = 0
      Top = 0
      Width = 1240
      Height = 34
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 0
      object pnSeletor: TPanel
        Left = 0
        Top = 0
        Width = 225
        Height = 34
        Align = alLeft
        BevelOuter = bvNone
        TabOrder = 0
        object IDESeletor: TIDEComponentComboBox
          Left = 5
          Top = 4
          Width = 215
          Height = 25
          Sorted = True
          TabOrder = 0
        end
      end
      object pnArquivos: TPanel
        Left = 225
        Top = 0
        Width = 1015
        Height = 34
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 1
        object tabArquivos: TTabControl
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
    object pnInspetor: TPanel
      Left = 0
      Top = 34
      Width = 225
      Height = 460
      Align = alLeft
      BevelOuter = bvNone
      TabOrder = 1
      ExplicitHeight = 437
      object pnTituloInspetor: TPanel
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
      object tabInspetor: TTabControl
        Left = 0
        Top = 26
        Width = 225
        Height = 434
        Align = alClient
        TabOrder = 1
        Tabs.Strings = (
          'Propriedades'
          'Eventos')
        TabIndex = 0
        OnChange = tabInspetorChange
        ExplicitHeight = 411
        object IDEInspetor: TIDEInspector
          Left = 4
          Top = 28
          Width = 217
          Height = 402
          Align = alClient
          BorderStyle = bsNone
          Color = clBtnFace
          TabOrder = 0
          OnUpdate = IDEInspetorUpdate
          ExplicitHeight = 379
        end
      end
    end
    object pnPaleta: TPanel
      Left = 1060
      Top = 34
      Width = 180
      Height = 460
      Align = alRight
      BevelOuter = bvNone
      TabOrder = 3
      ExplicitHeight = 437
      object pnTituloPaleta: TPanel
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
      end
      object IDEPaleta: TIDEPaletteButtons
        Left = 0
        Top = 26
        Width = 180
        Height = 434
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
            Color = 16771818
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
            Color = 16771839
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
            Color = 16053492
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
            Color = 15395839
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
        ExplicitTop = 141
        ExplicitHeight = 422
      end
    end
    object pnCentro: TPanel
      Left = 225
      Top = 34
      Width = 835
      Height = 460
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 2
      OnResize = pnCentroResize
      ExplicitHeight = 437
      object splCodigo: TSplitter
        Left = 417
        Top = 0
        Width = 6
        Height = 460
        AutoSnap = False
        Color = 14274244
        MinSize = 150
        ParentColor = False
        ResizeStyle = rsUpdate
        OnMoved = splCodigoMoved
        ExplicitHeight = 437
      end
      object pnCodigo: TPanel
        Left = 0
        Top = 0
        Width = 417
        Height = 460
        Align = alLeft
        BevelOuter = bvNone
        TabOrder = 0
        OnEnter = AreaEnter
        ExplicitHeight = 437
        object pnTituloCodigo: TPanel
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
        object IDECodigo: TIDEMemo
          Left = 0
          Top = 26
          Width = 417
          Height = 434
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
          MarkerList.ImageTransparentColor = -1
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
          ExplicitTop = 32
          ExplicitHeight = 411
        end
      end
      object pnDesigner: TPanel
        Left = 423
        Top = 0
        Width = 412
        Height = 460
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 1
        OnEnter = AreaEnter
        ExplicitHeight = 437
        object pnTituloDesigner: TPanel
          Left = 0
          Top = 0
          Width = 412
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
          Width = 412
          Height = 434
          Align = alClient
          Color = clAppWorkSpace
          ParentColor = False
          ExplicitHeight = 411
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
    Inspector = IDEInspetor
    ComponentCombo = IDESeletor
    Scripter = IDEScripter
    PaletteButtons = IDEPaleta
    WatchList = IDEObservacoes
    Memo = IDECodigo
    TabControl = tabArquivos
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
  object dlgSalvar: TSaveDialog
    DefaultExt = 'ssproj'
    Filter = 'Projeto do TMS Scripter (*.ssproj)|*.ssproj'
    Options = [ofOverwritePrompt, ofHideReadOnly, ofNoChangeDir, ofPathMustExist, ofEnableSizing]
    Title = 'Salvar projeto'
    Left = 616
    Top = 382
  end
  object dlgAbrir: TOpenDialog
    DefaultExt = 'ssproj'
    Filter = 'Projeto do TMS Scripter (*.ssproj)|*.ssproj'
    Options = [ofHideReadOnly, ofNoChangeDir, ofFileMustExist, ofEnableSizing]
    Title = 'Abrir projeto'
    Left = 696
    Top = 382
  end
  object acoes: TActionList
    OnUpdate = acoesUpdate
    Left = 528
    Top = 382
    object acNovoProjeto: TAction
      Caption = 'Novo projeto'
      Hint = 'Criar um projeto em branco'
      OnExecute = acNovoProjetoExecute
    end
    object acAbrir: TAction
      Caption = 'Abrir'
      Hint = 'Abrir projeto (Ctrl+O)'
      ShortCut = 16463
      OnExecute = acAbrirExecute
    end
    object acSalvar: TAction
      Caption = 'Salvar'
      Hint = 'Salvar projeto e arquivos (Ctrl+S)'
      ShortCut = 16467
      OnExecute = acSalvarExecute
    end
    object acNovaUnit: TAction
      Caption = 'Nova unit'
      Hint = 'Adicionar unidade de c'#243'digo'
      OnExecute = acNovaUnitExecute
    end
    object acNovoForm: TAction
      Caption = 'Novo formul'#225'rio'
      Hint = 'Adicionar formul'#225'rio'
      OnExecute = acNovoFormExecute
    end
    object acExecutar: TAction
      Caption = 'Executar  F9'
      Hint = 'Executar ou continuar (F9)'
      ShortCut = 120
      OnExecute = acExecutarExecute
    end
    object acPasso: TAction
      Caption = 'Passo  F8'
      Hint = 'Avan'#231'ar sem entrar na rotina (F8)'
      ShortCut = 119
      OnExecute = acPassoExecute
    end
    object acEntrar: TAction
      Caption = 'Entrar  F7'
      Hint = 'Entrar na rotina (F7)'
      ShortCut = 118
      OnExecute = acEntrarExecute
    end
    object acParar: TAction
      Caption = 'Parar'
      Hint = 'Interromper (Ctrl+F2)'
      ShortCut = 16497
      OnExecute = acPararExecute
    end
    object acBreakpoint: TAction
      Caption = 'Breakpoint'
      Hint = 'Alternar ponto de parada (F5)'
      ShortCut = 116
      OnExecute = acBreakpointExecute
    end
    object acObservar: TAction
      Caption = 'Observar'
      Hint = 'Adicionar observa'#231#227'o (Ctrl+F5)'
      ShortCut = 16500
      OnExecute = acObservarExecute
    end
  end
end
