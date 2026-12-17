object MainView: TMainView
  Left = 0
  Top = 0
  Caption = 'TMS Scripter - Custom Payment Description'
  ClientHeight = 651
  ClientWidth = 1300
  Color = clBtnFace
  Constraints.MinHeight = 440
  Constraints.MinWidth = 1080
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Segoe UI'
  Font.Style = []
  KeyPreview = True
  Position = poScreenCenter
  OnCreate = FormCreate
  TextHeight = 17
  object splitterPayment: TSplitter
    Left = 545
    Top = 0
    Width = 6
    Height = 651
    MinSize = 360
    ExplicitLeft = 569
    ExplicitHeight = 560
  end
  object pnPayment: TPanel
    Left = 0
    Top = 0
    Width = 545
    Height = 651
    Align = alLeft
    BevelOuter = bvNone
    Padding.Left = 12
    Padding.Top = 12
    Padding.Right = 12
    Padding.Bottom = 12
    TabOrder = 0
    ExplicitHeight = 591
    object lbPayment: TLabel
      Left = 12
      Top = 12
      Width = 521
      Height = 25
      Align = alTop
      AutoSize = False
      Caption = 'Payment'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      ExplicitWidth = 545
    end
    object gridPayment: TDBGrid
      Left = 12
      Top = 37
      Width = 521
      Height = 602
      Align = alClient
      DataSource = DS_Payment
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      ReadOnly = True
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = 'Segoe UI'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'id_customer'
          Title.Caption = 'Customer ID'
          Width = 86
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'name_customer'
          Title.Caption = 'Customer Name'
          Width = 130
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'sale_number'
          Title.Caption = 'Sale Number'
          Width = 86
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'date'
          Title.Caption = 'Date'
          Width = 90
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'value'
          Title.Caption = 'Value'
          Width = 80
          Visible = True
        end>
    end
  end
  object pnScripts: TPanel
    Left = 551
    Top = 0
    Width = 749
    Height = 651
    Align = alClient
    BevelOuter = bvNone
    Padding.Left = 12
    Padding.Top = 12
    Padding.Right = 12
    Padding.Bottom = 12
    TabOrder = 1
    ExplicitHeight = 591
    object pageControlScripts: TPageControl
      Left = 12
      Top = 12
      Width = 725
      Height = 458
      ActivePage = tabCurrentPayment
      Align = alClient
      TabOrder = 0
      ExplicitHeight = 398
      object tabCurrentPayment: TTabSheet
        Caption = 'Description'
        object mmCurrentPayment: TScrMemo
          Left = 0
          Top = 0
          Width = 717
          Height = 426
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
            'var'
            '  LName: string;'
            '  LValue: Double;'
            '  LDate: string;'
            '  LSaleId: Integer;'
            '  LDescription: string;'
            'begin'
            '  LName := MTB_Payment.FieldByName('#39'name_customer'#39').AsString;'
            '  LValue := MTB_Payment.FieldByName('#39'value'#39').AsFloat;'
            '  LDate := MTB_Payment.FieldByName('#39'date'#39').DisplayText;'
            '  LSaleId := MTB_Payment.FieldByName('#39'sale_number'#39').AsInteger;'
            ''
            '  if cBoxLanguage.ItemIndex = 1 then'
            
              '    LDescription := '#39'%s pagou o valor de %.2f em %s referente '#224' ' +
              'venda %d'#39
            '  else'
            
              '    LDescription := '#39'%s paid the amount of %.2f on %s relating t' +
              'o sale %d'#39';'
            ''
            
              '  Result := Format(LDescription, [LName, LValue, LDate, LSaleId]' +
              ');'
            'end.')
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
          SyntaxStyles = ScrPascalMemoStyler1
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
          ExplicitTop = -2
          ExplicitHeight = 366
        end
      end
    end
    object pnActions: TPanel
      Left = 12
      Top = 470
      Width = 725
      Height = 46
      Align = alBottom
      BevelOuter = bvNone
      TabOrder = 1
      ExplicitTop = 410
      object Label2: TLabel
        Left = 4
        Top = 17
        Width = 57
        Height = 17
        Caption = 'Language'
      end
      object btnRunScript: TButton
        Left = 217
        Top = 10
        Width = 140
        Height = 34
        Caption = 'Run Script'
        TabOrder = 0
        OnClick = btnRunScriptClick
      end
      object cBoxLanguage: TComboBox
        Left = 66
        Top = 15
        Width = 145
        Height = 25
        Style = csDropDownList
        ItemIndex = 1
        TabOrder = 1
        Text = 'Portugu'#234's'
        Items.Strings = (
          'English'
          'Portugu'#234's')
      end
    end
    object Panel1: TPanel
      Left = 12
      Top = 516
      Width = 725
      Height = 123
      Align = alBottom
      BevelOuter = bvNone
      TabOrder = 2
      ExplicitTop = 456
      object Label1: TLabel
        Left = 0
        Top = 0
        Width = 725
        Height = 17
        Align = alTop
        Caption = 'Description'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        Layout = tlCenter
        ExplicitWidth = 71
      end
      object mmDescription: TMemo
        Left = 0
        Top = 17
        Width = 725
        Height = 106
        Align = alClient
        TabOrder = 0
      end
    end
  end
  object DS_Payment: TDataSource
    DataSet = MTB_Payment
    Left = 64
    Top = 320
  end
  object MTB_Payment: TFDMemTable
    FieldDefs = <>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 160
    Top = 320
    object MTB_PaymentIdCustomer: TIntegerField
      FieldName = 'id_customer'
    end
    object MTB_PaymentNameCustomer: TStringField
      FieldName = 'name_customer'
      Size = 60
    end
    object MTB_PaymentSaleNumber: TIntegerField
      FieldName = 'sale_number'
    end
    object MTB_PaymentDate: TDateField
      FieldName = 'date'
      DisplayFormat = 'dd/mm/yyyy'
    end
    object MTB_PaymentValue: TCurrencyField
      FieldName = 'value'
      DisplayFormat = '#,##0.00'
    end
  end
  object atScripter1: TatScripter
    DefaultLanguage = slPascal
    SaveCompiledCode = False
    ShortBooleanEval = True
    LibOptions.SearchPath.Strings = (
      '$(CURDIR)'
      '$(APPDIR)')
    LibOptions.UseScriptFiles = False
    CallExecHookEvent = False
    Left = 856
    Top = 64
  end
  object ScrPascalMemoStyler1: TScrPascalMemoStyler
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
    AllStyles = <
      item
        KeyWords.Strings = (
          'UNIT'
          'INTERFACE'
          'IMPLEMENTATION'
          'USES'
          'CONST'
          'PROGRAM'
          'PRIVATE'
          'PUBLIC'
          'PUBLISHED'
          'PROTECTED'
          'PROPERTY'
          'FUNCTION'
          'FINALISE'
          'INITIALISE'
          'VAR'
          'BEGIN'
          'WITH'
          'END'
          'FOR'
          'TO'
          'DO'
          'NOT'
          'IF'
          'THEN'
          'ELSE'
          'TYPE'
          'WHILE'
          'REPEAT'
          'UNTIL'
          'BREAK'
          'CONTINUE'
          'VIRTUAL'
          'OVERRIDE'
          'DEFAULT'
          'CLASS'
          'STORED'
          'INHERITED'
          'PROCEDURE'
          'CONSTRUCTOR'
          'DESTRUCTOR'
          'FINALLY'
          'RAISE'
          'STRING'
          'TRY'
          'EXCEPT'
          'STDCALL'
          'CDECL'
          'PASCAL'
          'NIL'
          'CASE'
          'REINTRODUCE'
          'PACKED'
          'RECORD'
          'MESSAGE'
          'IN'
          'IS'
          'SHL'
          'SHR'
          'MOD'
          'DIV'
          'XOR'
          'OR'
          'AND'
          'OF'
          'SET'
          'DOWNTO'
          'EXPORTS'
          'LIBRARY'
          'AS'
          'ASM'
          'DYNAMIC'
          'OBJECT'
          'THREADVAR'
          'FILE'
          'ABSTRACT'
          'OVERLOAD'
          'ASSEMBLER'
          'ABSOLUTE'
          'AUTOMATED'
          'EXTERNAL'
          'REGISTER'
          'DISPINTERFACE'
          'RESOURCESTRING'
          'NEAR'
          'FAR'
          'LABEL'
          'OUT'
          'SAFECALL'
          'DISPID'
          'ARRAY'
          'INLINE'
          'FORWARD'
          'PLATFORM'
          'DEPRECATED'
          'INITIALIZATION'
          'FINALIZATION')
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGreen
        Font.Height = -11
        Font.Name = 'Courier New'
        Font.Style = [fsBold]
        BGColor = clNone
        StyleType = stKeyword
        BracketStart = #0
        BracketEnd = #0
        Info = 'Pascal Standard Default'
      end
      item
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -11
        Font.Name = 'Courier New'
        Font.Style = []
        BGColor = clNone
        StyleType = stBracket
        BracketStart = #39
        BracketEnd = #39
        Info = 'Simple Quote'
      end
      item
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -11
        Font.Name = 'Courier New'
        Font.Style = []
        BGColor = clNone
        StyleType = stBracket
        BracketStart = '"'
        BracketEnd = '"'
        Info = 'Double Quote'
      end
      item
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clRed
        Font.Height = -11
        Font.Name = 'Courier New'
        Font.Style = []
        BGColor = clNone
        StyleType = stSymbol
        BracketStart = #0
        BracketEnd = #0
        Symbols = ' ,;:.(){}[]=+-*/^%<>#'#13#10
        Info = 'Symbols Delimiters'
      end
      item
        CommentLeft = '(*'
        CommentRight = '*)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGray
        Font.Height = -11
        Font.Name = 'Courier New'
        Font.Style = [fsItalic]
        BGColor = clNone
        StyleType = stComment
        BracketStart = #0
        BracketEnd = #0
        Info = 'Multi line comment'
      end>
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
    Left = 964
    Top = 65
  end
end
