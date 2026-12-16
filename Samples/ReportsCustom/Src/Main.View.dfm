object MainView: TMainView
  Left = 0
  Top = 0
  Caption = 'TMS Scripter - Custom Reports'
  ClientHeight = 721
  ClientWidth = 1302
  Color = clBtnFace
  Constraints.MinHeight = 420
  Constraints.MinWidth = 910
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Segoe UI'
  Font.Style = []
  KeyPreview = True
  Position = poScreenCenter
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  TextHeight = 19
  object pnActions: TPanel
    Left = 0
    Top = 0
    Width = 1302
    Height = 50
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    ExplicitWidth = 1100
    DesignSize = (
      1302
      50)
    object lbFile: TLabel
      Left = 386
      Top = 18
      Width = 496
      Height = 22
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'Untitled.psc'
      EllipsisPosition = epEndEllipsis
      ShowAccelChar = False
      ExplicitWidth = 294
    end
    object btnNew: TButton
      Left = 12
      Top = 12
      Width = 76
      Height = 34
      Caption = 'New'
      TabOrder = 0
      OnClick = btnNewClick
    end
    object btnOpen: TButton
      Left = 96
      Top = 12
      Width = 82
      Height = 34
      Caption = 'Open...'
      TabOrder = 1
      OnClick = btnOpenClick
    end
    object btnSave: TButton
      Left = 186
      Top = 12
      Width = 76
      Height = 34
      Caption = 'Save'
      TabOrder = 2
      OnClick = btnSaveClick
    end
    object btnSaveAs: TButton
      Left = 270
      Top = 12
      Width = 98
      Height = 34
      Caption = 'Save As...'
      TabOrder = 3
      OnClick = btnSaveClick
    end
    object btnRun: TButton
      Left = 894
      Top = 12
      Width = 104
      Height = 34
      Anchors = [akTop, akRight]
      Caption = 'Run'
      Enabled = False
      TabOrder = 4
      OnClick = btnRunClick
      ExplicitLeft = 692
    end
    object btnExport: TButton
      Left = 1006
      Top = 12
      Width = 138
      Height = 34
      Anchors = [akTop, akRight]
      Caption = 'Export CSV...'
      Enabled = False
      TabOrder = 5
      OnClick = btnExportClick
      ExplicitLeft = 804
    end
    object btnOpenInExcel: TButton
      Left = 1152
      Top = 12
      Width = 138
      Height = 34
      Anchors = [akTop, akRight]
      Caption = 'Open in Excel'
      Enabled = False
      TabOrder = 6
      OnClick = btnOpenInExcelClick
      ExplicitLeft = 950
    end
  end
  object pnContent: TPanel
    Left = 0
    Top = 50
    Width = 1302
    Height = 648
    Align = alClient
    BevelOuter = bvNone
    Padding.Left = 12
    Padding.Right = 12
    TabOrder = 1
    ExplicitTop = 58
    ExplicitWidth = 1100
    ExplicitHeight = 508
    object splitterPreview: TSplitter
      Left = 705
      Top = 0
      Width = 10
      Height = 648
      AutoSnap = False
      MinSize = 260
      ExplicitLeft = 532
      ExplicitHeight = 508
    end
    object gBoxScript: TGroupBox
      Left = 12
      Top = 0
      Width = 693
      Height = 648
      Align = alLeft
      Caption = ' Pascal Script '
      Padding.Left = 6
      Padding.Top = 4
      Padding.Right = 6
      Padding.Bottom = 6
      TabOrder = 0
      object mmScript: TScrMemo
        Left = 8
        Top = 25
        Width = 677
        Height = 615
        Cursor = crIBeam
        ActiveLineSettings.ShowActiveLine = False
        ActiveLineSettings.ShowActiveLineIndicator = False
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
        ClipboardFormats = [cfText]
        CodeFolding.Enabled = False
        CodeFolding.LineColor = clGray
        Ctl3D = False
        DelErase = True
        EnhancedHomeKey = False
        Gutter.Font.Charset = DEFAULT_CHARSET
        Gutter.Font.Color = clWindowText
        Gutter.Font.Height = -14
        Gutter.Font.Name = 'Consolas'
        Gutter.Font.Style = []
        Gutter.GutterColorTo = clBtnFace
        Gutter.LineNumberTextColor = clWindowText
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -15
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
        ShowRightMargin = False
        SmartTabs = False
        SyntaxStyles = PascalStyler
        TabOrder = 0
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
        OnChange = mmScriptChange
        ExplicitLeft = 7
        ExplicitTop = 27
      end
    end
    object gBoxPreview: TGroupBox
      Left = 715
      Top = 0
      Width = 575
      Height = 648
      Align = alClient
      Caption = ' CSV Preview '
      Padding.Left = 6
      Padding.Top = 4
      Padding.Right = 6
      Padding.Bottom = 6
      TabOrder = 1
      ExplicitLeft = 542
      ExplicitWidth = 546
      ExplicitHeight = 508
      object memoPreview: TMemo
        Left = 8
        Top = 25
        Width = 559
        Height = 615
        Align = alClient
        BorderStyle = bsNone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Consolas'
        Font.Style = []
        ParentFont = False
        ReadOnly = True
        ScrollBars = ssBoth
        TabOrder = 0
        WordWrap = False
        ExplicitWidth = 530
        ExplicitHeight = 475
      end
    end
  end
  object pnStatus: TPanel
    Left = 0
    Top = 698
    Width = 1302
    Height = 23
    Align = alBottom
    BevelOuter = bvNone
    Padding.Left = 12
    Padding.Right = 12
    TabOrder = 2
    ExplicitWidth = 1100
    object lbStatus: TLabel
      Left = 12
      Top = 0
      Width = 1278
      Height = 23
      Align = alClient
      AutoSize = False
      ShowAccelChar = False
      Layout = tlCenter
      WordWrap = True
      ExplicitWidth = 1076
      ExplicitHeight = 46
    end
  end
  object Scripter: TatScripter
    DefaultLanguage = slPascal
    SaveCompiledCode = False
    OnCompileError = ScripterError
    OnRuntimeError = ScripterError
    ShortBooleanEval = True
    LibOptions.SearchPath.Strings = (
      '$(CURDIR)'
      '$(APPDIR)')
    LibOptions.UseScriptFiles = False
    CallExecHookEvent = False
    Left = 145
    Top = 338
  end
  object PascalStyler: TScrPascalMemoStyler
    AutoBlockEnd = True
    BlockStart = 'begin,try,case,class,record,interface,implementation'
    BlockEnd = 'end'
    LineComment = '//'
    MultiCommentLeft = '{'
    MultiCommentRight = '}'
    CommentStyle.TextColor = clNavy
    CommentStyle.BkColor = clNone
    CommentStyle.Style = [fsItalic]
    NumberStyle.TextColor = clFuchsia
    NumberStyle.BkColor = clNone
    NumberStyle.Style = [fsBold]
    HighlightStyle.TextColor = clWhite
    HighlightStyle.BkColor = clRed
    HighlightStyle.Style = [fsBold]
    AllStyles = <>
    AutoCompletion.Strings = (
      'ShowMessage'
      'MessageDlg')
    HintParameter.TextColor = clBlack
    HintParameter.BkColor = clInfoBk
    HintParameter.HintCharStart = '('
    HintParameter.HintCharEnd = ')'
    HintParameter.HintCharDelimiter = ';'
    HintParameter.HintClassDelimiter = '.'
    HintParameter.HintCharWriteDelimiter = ','
    HintParameter.Parameters.Strings = (
      'ShowMessage(const Msg: string);'
      
        'MessageDlg(const Msg: string; DlgType: TMsgDlgType; Buttons: TMs' +
        'gDlgButtons; HelpCtx: Longint): Integer);')
    HexIdentifier = '$'
    Description = 'Pascal'
    Filter = 'Pascal Files (*.pas,*.dpr,*.dpk,*.inc)|*.pas;*.dpr;*.dpk;*.inc'
    DefaultExtension = '.pas'
    StylerName = 'Pascal'
    Extensions = 'pas;dpr;dpk;inc'
    RegionDefinitions = <
      item
        Identifier = 'procedure'
        RegionStart = 'begin'
        RegionEnd = 'end'
        RegionType = rtClosed
        ShowComments = False
      end
      item
        Identifier = 'procedure'
        RegionEnd = 'forward'
        RegionType = rtClosed
        ShowComments = False
      end
      item
        Identifier = 'constructor'
        RegionStart = 'begin'
        RegionEnd = 'end'
        RegionType = rtClosed
        ShowComments = False
      end
      item
        Identifier = 'destructor'
        RegionStart = 'begin'
        RegionEnd = 'end'
        RegionType = rtClosed
        ShowComments = False
      end
      item
        Identifier = 'interface'
        RegionStart = 'interface'
        RegionType = rtOpen
        ShowComments = False
      end
      item
        Identifier = 'unit'
        RegionStart = 'unit'
        RegionType = rtFile
        ShowComments = False
      end
      item
        Identifier = 'implementation'
        RegionStart = 'implementation'
        RegionType = rtOpen
        ShowComments = False
      end
      item
        Identifier = 'case'
        RegionStart = 'case'
        RegionEnd = 'end'
        RegionType = rtIgnore
        ShowComments = False
      end
      item
        Identifier = 'try'
        RegionStart = 'try'
        RegionEnd = 'end'
        RegionType = rtIgnore
        ShowComments = False
      end
      item
        Identifier = 'function'
        RegionStart = 'begin'
        RegionEnd = 'end'
        RegionType = rtClosed
        ShowComments = False
      end
      item
        Identifier = '{$region'
        RegionStart = '{$region'
        RegionEnd = '{$endregion'
        RegionType = rtClosed
        ShowComments = False
      end>
    Left = 245
    Top = 338
  end
  object Connection: TFDConnection
    Params.Strings = (
      'DriverID=SQLite'
      'OpenMode=ReadOnly')
    LoginPrompt = False
    Left = 145
    Top = 422
  end
  object SQLiteDriver: TFDPhysSQLiteDriverLink
    Left = 245
    Top = 422
  end
  object QOrders: TFDQuery
    Connection = Connection
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'select id, id_customer, customer_name, date,'
      '       unit_price, quantity, discount, total'
      'from orders'
      'order by id')
    Left = 345
    Top = 422
  end
  object OpenScript: TOpenDialog
    DefaultExt = 'psc'
    Filter = 'Pascal scripts (*.psc)|*.psc'
    Options = [ofHideReadOnly, ofNoChangeDir, ofFileMustExist, ofEnableSizing]
    Title = 'Open Script'
    Left = 138
    Top = 514
  end
  object SaveScript: TSaveDialog
    DefaultExt = 'psc'
    Filter = 'Pascal scripts (*.psc)|*.psc'
    Options = [ofOverwritePrompt, ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Title = 'Save Script'
    Left = 238
    Top = 514
  end
  object SaveCSV: TSaveDialog
    DefaultExt = 'csv'
    Filter = 'CSV files (*.csv)|*.csv'
    Options = [ofOverwritePrompt, ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Title = 'Export CSV'
    Left = 338
    Top = 514
  end
end
