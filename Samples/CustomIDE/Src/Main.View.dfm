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
    TabOrder = 0
    Color = clWhite
    ParentBackground = False
    object lbMarca: TLabel
      Left = 14
      Top = 0
      Width = 141
      Height = 39
      AutoSize = False
      Caption = 'Code4Delphi'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = $00A35D18
      Font.Height = -19
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      Layout = tlCenter
      ParentFont = False
    end
    object lbProjeto: TLabel
      Left = 160
      Top = 0
      Width = 610
      Height = 39
      AutoSize = False
      Caption = 'Projeto'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = $005A3C25
      Font.Height = -14
      Font.Name = 'Segoe UI'
      Font.Style = []
      Layout = tlCenter
      ParentFont = False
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
    Height = 44
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 1
    ShowHint = True
    ParentShowHint = False
    Color = $00F6F2EE
    ParentBackground = False
    object btnNovoProjeto: TButton
      Left = 12
      Top = 6
      Width = 98
      Height = 32
      Action = acNovoProjeto
      TabOrder = 0
    end
    object btnAbrir: TButton
      Left = 114
      Top = 6
      Width = 60
      Height = 32
      Action = acAbrir
      TabOrder = 1
    end
    object btnSalvar: TButton
      Left = 178
      Top = 6
      Width = 66
      Height = 32
      Action = acSalvar
      TabOrder = 2
    end
    object btnNovaUnit: TButton
      Left = 257
      Top = 6
      Width = 82
      Height = 32
      Action = acNovaUnit
      TabOrder = 3
    end
    object btnNovoForm: TButton
      Left = 343
      Top = 6
      Width = 121
      Height = 32
      Action = acNovoForm
      TabOrder = 4
    end
    object btnExecutar: TButton
      Left = 477
      Top = 6
      Width = 97
      Height = 32
      Action = acExecutar
      TabOrder = 5
    end
    object btnPasso: TButton
      Left = 578
      Top = 6
      Width = 80
      Height = 32
      Action = acPasso
      TabOrder = 6
    end
    object btnEntrar: TButton
      Left = 662
      Top = 6
      Width = 80
      Height = 32
      Action = acEntrar
      TabOrder = 7
    end
    object btnParar: TButton
      Left = 746
      Top = 6
      Width = 62
      Height = 32
      Action = acParar
      TabOrder = 8
    end
    object btnBreakpoint: TButton
      Left = 821
      Top = 6
      Width = 92
      Height = 32
      Action = acBreakpoint
      TabOrder = 9
    end
    object btnObservar: TButton
      Left = 917
      Top = 6
      Width = 83
      Height = 32
      Action = acObservar
      TabOrder = 10
    end
  end
  object pnRodape: TPanel
    Left = 0
    Top = 675
    Width = 1240
    Height = 47
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 4
    Color = $00F6F2EE
    ParentBackground = False
    object lbExibir: TLabel
      Left = 16
      Top = 0
      Width = 72
      Height = 47
      AutoSize = False
      Caption = 'Exibir'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = $0066452A
      Font.Height = -14
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      Layout = tlCenter
      ParentFont = False
    end
    object ckCodigo: TCheckBox
      Left = 100
      Top = 11
      Width = 98
      Height = 25
      Caption = 'C'#243'digo'
      Checked = True
      State = cbChecked
      TabOrder = 0
      OnClick = VisibilidadeClick
    end
    object ckDesigner: TCheckBox
      Left = 198
      Top = 11
      Width = 106
      Height = 25
      Caption = 'Designer'
      Checked = True
      State = cbChecked
      TabOrder = 1
      OnClick = VisibilidadeClick
    end
    object ckInspetor: TCheckBox
      Left = 304
      Top = 11
      Width = 106
      Height = 25
      Caption = 'Inspetor'
      Checked = True
      State = cbChecked
      TabOrder = 2
      OnClick = VisibilidadeClick
    end
    object ckSeletor: TCheckBox
      Left = 410
      Top = 11
      Width = 97
      Height = 25
      Caption = 'Seletor'
      Checked = True
      State = cbChecked
      TabOrder = 3
      OnClick = VisibilidadeClick
    end
    object ckPaleta: TCheckBox
      Left = 507
      Top = 11
      Width = 92
      Height = 25
      Caption = 'Paleta'
      Checked = True
      State = cbChecked
      TabOrder = 4
      OnClick = VisibilidadeClick
    end
    object ckObservacoes: TCheckBox
      Left = 599
      Top = 11
      Width = 147
      Height = 25
      Caption = 'Observa'#231#245'es'
      Checked = True
      State = cbChecked
      TabOrder = 5
      OnClick = VisibilidadeClick
    end
    object ckArquivos: TCheckBox
      Left = 746
      Top = 11
      Width = 152
      Height = 25
      Caption = 'Abas de arquivos'
      Checked = True
      State = cbChecked
      TabOrder = 6
      OnClick = VisibilidadeClick
    end
  end
  object pnObservacoes: TPanel
    Left = 0
    Top = 554
    Width = 1240
    Height = 121
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 3
    object pnTituloObservacoes: TPanel
      Left = 0
      Top = 0
      Width = 1240
      Height = 26
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 0
      Alignment = taLeftJustify
      Caption = '  Observa'#231#245'es'
      Color = $00F6F2EE
      ParentBackground = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = $0066452A
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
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
    Top = 83
    Width = 1240
    Height = 471
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 2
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
          Align = alClient
          TabOrder = 0
        end
      end
    end
    object pnInspetor: TPanel
      Left = 0
      Top = 34
      Width = 225
      Height = 437
      Align = alLeft
      BevelOuter = bvNone
      TabOrder = 1
      object pnTituloInspetor: TPanel
        Left = 0
        Top = 0
        Width = 225
        Height = 26
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 0
        Alignment = taLeftJustify
        Caption = '  Inspetor'
        Color = $00F6F2EE
        ParentBackground = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = $0066452A
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object tabInspetor: TTabControl
        Left = 0
        Top = 26
        Width = 225
        Height = 411
        Align = alClient
        TabOrder = 1
        Tabs.Strings = (
          'Propriedades'
          'Eventos')
        TabIndex = 0
        OnChange = tabInspetorChange
        object IDEInspetor: TIDEInspector
          Left = 4
          Top = 28
          Width = 217
          Height = 379
          Align = alClient
          BorderStyle = bsNone
          TabOrder = 0
          OnUpdate = IDEInspetorUpdate
        end
      end
    end
    object pnPaleta: TPanel
      Left = 1060
      Top = 34
      Width = 180
      Height = 437
      Align = alRight
      BevelOuter = bvNone
      TabOrder = 3
      object pnTituloPaleta: TPanel
        Left = 0
        Top = 0
        Width = 180
        Height = 26
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 0
        Alignment = taLeftJustify
        Caption = '  Paleta'
        Color = $00F6F2EE
        ParentBackground = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = $0066452A
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object IDEPaleta: TIDEPaletteButtons
        Left = 0
        Top = 26
        Width = 180
        Height = 411
        Align = alClient
        ButtonFlow = cbfVertical
        ButtonHeight = 26
        ButtonWidth = 26
        ButtonOptions = [boFullSize, boShowCaptions, boBoldCaptions, boUsePlusMinus]
        Categories = <>
        TabOrder = 1
      end
    end
    object pnCentro: TPanel
      Left = 225
      Top = 34
      Width = 835
      Height = 437
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 2
      OnResize = pnCentroResize
      object pnCodigo: TPanel
        Left = 0
        Top = 0
        Width = 417
        Height = 437
        Align = alLeft
        BevelOuter = bvNone
        TabOrder = 0
        OnEnter = AreaEnter
        object pnTituloCodigo: TPanel
          Left = 0
          Top = 0
          Width = 417
          Height = 26
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 0
          Alignment = taLeftJustify
          Caption = '  C'#243'digo'
          Color = $00F6F2EE
          ParentBackground = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = $0066452A
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object IDECodigo: TIDEMemo
          Left = 0
          Top = 26
          Width = 417
          Height = 411
          Align = alClient
          Cursor = crIBeam
          BorderStyle = bsSingle
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -14
          Font.Name = 'Consolas'
          Font.Style = []
          Gutter.Font.Charset = DEFAULT_CHARSET
          Gutter.Font.Color = clWindowText
          Gutter.Font.Height = -13
          Gutter.Font.Name = 'Consolas'
          Gutter.Font.Style = []
          TabOrder = 1
        end
      end
      object splCodigo: TSplitter
        Left = 417
        Top = 0
        Width = 6
        Height = 437
        Align = alLeft
        AutoSnap = False
        Color = $00D9CEC4
        MinSize = 150
        ParentColor = False
        ResizeStyle = rsUpdate
        OnMoved = splCodigoMoved
      end
      object pnDesigner: TPanel
        Left = 423
        Top = 0
        Width = 412
        Height = 437
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 1
        OnEnter = AreaEnter
        object pnTituloDesigner: TPanel
          Left = 0
          Top = 0
          Width = 412
          Height = 26
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 0
          Alignment = taLeftJustify
          Caption = '  Designer'
          Color = $00F6F2EE
          ParentBackground = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = $0066452A
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object IDEDesigner: TIDEFormDesignControl
          Left = 0
          Top = 26
          Width = 412
          Height = 411
          Align = alClient
          Color = clAppWorkSpace
        end
      end
    end
  end
  object IDEScripter: TIDEScripter
    Left = 340
    Top = 382
  end
  object IDEEngine: TIDEEngine
    Scripter = IDEScripter
    Options.AutoHideTabControl = False
    ComponentCombo = IDESeletor
    DesignControl = IDEDesigner
    Inspector = IDEInspetor
    Memo = IDECodigo
    PaletteButtons = IDEPaleta
    TabControl = tabArquivos
    WatchList = IDEObservacoes
    OnActiveFileChanged = IDEEngineActiveFileChanged
    OnSaveDialog = IDEEngineSaveDialog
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
