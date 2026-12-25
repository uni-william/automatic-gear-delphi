object FormInventarios: TFormInventarios
  Left = 0
  Top = 0
  Caption = 'Invent'#225'rios'
  ClientHeight = 749
  ClientWidth = 1089
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  FormStyle = fsMDIChild
  Visible = True
  WindowState = wsMaximized
  OnActivate = FormActivate
  OnClose = FormClose
  OnDestroy = FormDestroy
  OnShow = FormShow
  TextHeight = 15
  object pcPrincipal: TPageControl
    Left = 0
    Top = 0
    Width = 1089
    Height = 749
    ActivePage = tsListagem
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    Style = tsFlatButtons
    TabOrder = 0
    object tsListagem: TTabSheet
      Caption = 'Listagem'
      object gridInventarios: TcxGrid
        Left = 0
        Top = 122
        Width = 1081
        Height = 592
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object gridInventariosDBTableView1: TcxGridDBTableView
          OnDblClick = gridInventariosDBTableView1DblClick
          DataController.DataSource = DSInventarios
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object gridInventariosDBTableView1id: TcxGridDBColumn
            Caption = 'ID Invent'#225'rio'
            DataBinding.FieldName = 'id'
          end
          object gridInventariosDBTableView1data_inventario: TcxGridDBColumn
            Caption = 'Data Invent'#225'rio'
            DataBinding.FieldName = 'data_inventario'
            Width = 116
          end
        end
        object gridInventariosLevel1: TcxGridLevel
          GridView = gridInventariosDBTableView1
        end
      end
      object Panel2: TPanel
        Left = 0
        Top = 0
        Width = 1081
        Height = 57
        Align = alTop
        BevelInner = bvLowered
        TabOrder = 1
        object btConsultar: TBitBtn
          Left = 2
          Top = 2
          Width = 93
          Height = 53
          Align = alLeft
          Caption = '&Consultar'
          Default = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ImageIndex = 3
          Images = DMPrincipal.ImageList
          ParentFont = False
          TabOrder = 0
          OnClick = btConsultarClick
        end
        object btnNovo: TBitBtn
          Left = 95
          Top = 2
          Width = 93
          Height = 53
          Align = alLeft
          Caption = '&Novo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ImageIndex = 7
          Images = DMPrincipal.ImageList
          ParentFont = False
          TabOrder = 1
          OnClick = btnNovoClick
        end
        object BitBtn1: TBitBtn
          Left = 986
          Top = 2
          Width = 93
          Height = 53
          Align = alRight
          Caption = '&Fechar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          Kind = bkClose
          NumGlyphs = 2
          ParentFont = False
          TabOrder = 2
        end
      end
      object Panel3: TPanel
        Left = 0
        Top = 57
        Width = 1081
        Height = 65
        Align = alTop
        BevelInner = bvLowered
        TabOrder = 2
        object Label1: TLabel
          Left = 24
          Top = 15
          Width = 47
          Height = 21
          Caption = 'In'#237'cio:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label3: TLabel
          Left = 224
          Top = 15
          Width = 32
          Height = 21
          Caption = 'Fim:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label8: TLabel
          Left = 8
          Top = 44
          Width = 444
          Height = 17
          Caption = 
            'Ap'#243's consultar d'#234' um duplo clique para visualizar os detalhes do' +
            ' invent'#225'rio'
        end
        object dtInicio: TcxDateEdit
          Left = 78
          Top = 14
          Properties.SaveTime = False
          Properties.ShowTime = False
          TabOrder = 0
          Width = 109
        end
        object dtFim: TcxDateEdit
          Left = 270
          Top = 14
          Properties.SaveTime = False
          Properties.ShowTime = False
          TabOrder = 1
          Width = 109
        end
      end
    end
    object tsDetalhes: TTabSheet
      Caption = 'Detalhes do Invent'#225'rio'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ImageIndex = 1
      ParentFont = False
      object Panel5: TPanel
        Left = 0
        Top = 0
        Width = 1081
        Height = 58
        Align = alTop
        BorderStyle = bsSingle
        TabOrder = 0
        object BitBtn2: TBitBtn
          Left = 978
          Top = 1
          Width = 98
          Height = 52
          Align = alRight
          Caption = '&Fechar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          Kind = bkClose
          NumGlyphs = 2
          ParentFont = False
          TabOrder = 0
        end
        object BitBtn4: TBitBtn
          Left = 1
          Top = 1
          Width = 98
          Height = 52
          Align = alLeft
          Caption = '&Voltar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ImageIndex = 5
          Images = DMPrincipal.ImageList
          ParentFont = False
          TabOrder = 1
          OnClick = btVoltarClick
        end
        object BitBtn5: TBitBtn
          Left = 99
          Top = 1
          Width = 93
          Height = 52
          Align = alLeft
          Caption = '&Novo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ImageIndex = 7
          Images = DMPrincipal.ImageList
          ParentFont = False
          TabOrder = 2
          OnClick = btnNovoClick
        end
      end
      object Panel4: TPanel
        Left = 0
        Top = 58
        Width = 1081
        Height = 656
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        object lblId: TLabel
          Left = 139
          Top = 40
          Width = 334
          Height = 15
          AutoSize = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Panel6: TPanel
          Left = 1
          Top = 1
          Width = 1079
          Height = 54
          Align = alTop
          TabOrder = 0
          object Label4: TLabel
            Left = 511
            Top = 14
            Width = 106
            Height = 21
            Caption = 'Data Invent'#225'rio'
          end
          object Label2: TLabel
            Left = 32
            Top = 16
            Width = 89
            Height = 21
            Caption = 'ID Invent'#225'rio'
          end
          object cxDBDateEdit1: TcxDBDateEdit
            Left = 648
            Top = 10
            DataBinding.DataField = 'data_inventario'
            DataBinding.DataSource = DSInventarioDetalhe
            TabOrder = 0
            Width = 121
          end
          object cxDBLabel1: TcxDBLabel
            Left = 138
            Top = 14
            DataBinding.DataField = 'id'
            DataBinding.DataSource = DSInventarioDetalhe
            TabOrder = 1
            Height = 21
            Width = 358
          end
        end
        object grideProdutos: TcxGrid
          Left = 1
          Top = 55
          Width = 1079
          Height = 600
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          object cxGridDBTableView1: TcxGridDBTableView
            DataController.DataSource = DSInventarioDetalhe
            OptionsData.CancelOnExit = False
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsView.GroupByBox = False
            object cxGridDBTableView1codigo_produto: TcxGridDBColumn
              Caption = 'C'#243'digo interno do produto'
              DataBinding.FieldName = 'codigo_produto'
            end
            object cxGridDBTableView1produto: TcxGridDBColumn
              Caption = 'Descri'#231#227'o do produto'
              DataBinding.FieldName = 'produto'
              Width = 400
            end
            object cxGridDBTableView1fornecedor: TcxGridDBColumn
              Caption = 'Fornecedor'
              DataBinding.FieldName = 'fornecedor'
              Width = 400
            end
            object cxGridDBTableView1marca: TcxGridDBColumn
              Caption = 'Marca'
              DataBinding.FieldName = 'marca'
              Width = 400
            end
            object cxGridDBTableView1qtd: TcxGridDBColumn
              Caption = 'Quantidade'
              DataBinding.FieldName = 'qtd'
            end
          end
          object cxGridLevel1: TcxGridLevel
            GridView = cxGridDBTableView1
          end
        end
      end
    end
    object tsMovo: TTabSheet
      Caption = 'Novo Invent'#225'rio'
      ImageIndex = 2
      object Panel1: TPanel
        Left = 0
        Top = 0
        Width = 1081
        Height = 58
        Align = alTop
        BorderStyle = bsSingle
        TabOrder = 0
        object BitBtn3: TBitBtn
          Left = 978
          Top = 1
          Width = 98
          Height = 52
          Align = alRight
          Caption = '&Fechar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          Kind = bkClose
          NumGlyphs = 2
          ParentFont = False
          TabOrder = 0
        end
        object btSalvar: TBitBtn
          Left = 1
          Top = 1
          Width = 151
          Height = 52
          Align = alLeft
          Caption = 'F&inalizar invent'#225'rio'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ImageIndex = 1
          Images = DMPrincipal.ImageList
          ParentFont = False
          TabOrder = 1
          OnClick = btSalvarClick
        end
        object btNovo: TBitBtn
          Left = 152
          Top = 1
          Width = 98
          Height = 52
          Align = alLeft
          Caption = '&Novo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ImageIndex = 7
          Images = DMPrincipal.ImageList
          ParentFont = False
          TabOrder = 2
          OnClick = btNovoClick
        end
        object btVoltar: TBitBtn
          Left = 250
          Top = 1
          Width = 98
          Height = 52
          Align = alLeft
          Caption = '&Voltar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ImageIndex = 3
          Images = DMPrincipal.ImageList
          ParentFont = False
          TabOrder = 3
          OnClick = btVoltarClick
        end
      end
      object Panel7: TPanel
        Left = 0
        Top = 58
        Width = 1081
        Height = 103
        Align = alTop
        TabOrder = 1
        object Label5: TLabel
          Left = 21
          Top = 17
          Width = 74
          Height = 17
          Caption = 'Fornecedor:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label6: TLabel
          Left = 454
          Top = 17
          Width = 41
          Height = 17
          Caption = 'Marca:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label7: TLabel
          Left = 32
          Top = 65
          Width = 63
          Height = 17
          Caption = 'Descri'#231#227'o:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object cbPesqForn: TcxLookupComboBox
          Left = 104
          Top = 14
          Properties.KeyFieldNames = 'id'
          Properties.ListColumns = <
            item
              FieldName = 'nome'
            end>
          Properties.ListSource = DSPesqForn
          Properties.ReadOnly = False
          TabOrder = 0
          Width = 337
        end
        object cbPesqMarca: TcxLookupComboBox
          Left = 504
          Top = 14
          Properties.KeyFieldNames = 'id'
          Properties.ListColumns = <
            item
              FieldName = 'descricao'
            end>
          Properties.ListSource = DSPesMarcas
          Properties.ReadOnly = False
          TabOrder = 1
          Width = 337
        end
        object edtPesqDescricao: TEdit
          Left = 104
          Top = 64
          Width = 737
          Height = 25
          CharCase = ecUpperCase
          TabOrder = 2
        end
        object btnConsultarProdutosInventario: TBitBtn
          Left = 889
          Top = 26
          Width = 93
          Height = 39
          Caption = '&Consultar'
          Default = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ImageIndex = 3
          Images = DMPrincipal.ImageList
          ParentFont = False
          TabOrder = 3
          OnClick = btnConsultarProdutosInventarioClick
        end
      end
      object Panel8: TPanel
        Left = 0
        Top = 161
        Width = 1081
        Height = 23
        Align = alTop
        Caption = 'Selecione o produto para adicionar ao invent'#225'rio'
        Color = clDarkgreen
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 2
      end
      object gridTemp: TcxGrid
        Left = 0
        Top = 324
        Width = 1081
        Height = 224
        Align = alTop
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 3
        object grideTemp: TcxGridDBTableView
          OnCustomDrawCell = grideTempCustomDrawCell
          DataController.DataSource = dstempProdutos
          OptionsData.CancelOnExit = False
          OptionsData.Inserting = False
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object grideTempproduto_id: TcxGridDBColumn
            Caption = 'C'#243'digo produto'
            DataBinding.FieldName = 'produto_id'
            PropertiesClassName = 'TcxLabelProperties'
            Options.Editing = False
          end
          object grideTempdescricao: TcxGridDBColumn
            Caption = 'Descri'#231#227'o'
            DataBinding.FieldName = 'descricao'
            PropertiesClassName = 'TcxLabelProperties'
            Options.Editing = False
            Width = 400
          end
          object grideTempfornecedor: TcxGridDBColumn
            Caption = 'Fornecedor'
            DataBinding.FieldName = 'fornecedor'
            PropertiesClassName = 'TcxLabelProperties'
            Options.Editing = False
            Width = 400
          end
          object grideTempmarca: TcxGridDBColumn
            Caption = 'Marca'
            DataBinding.FieldName = 'marca'
            PropertiesClassName = 'TcxLabelProperties'
            Options.Editing = False
            Width = 400
          end
          object grideTempqtd: TcxGridDBColumn
            Caption = 'Quantidade'
            DataBinding.FieldName = 'qtd'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Properties.MaxValue = 999.00000000000000000
            Width = 80
          end
        end
        object gridTempLevel1: TcxGridLevel
          GridView = grideTemp
        end
      end
      object Panel9: TPanel
        Left = 0
        Top = 299
        Width = 1081
        Height = 25
        Align = alTop
        Caption = 'Produtos selecionados no invet'#225'rio'
        Color = clSienna
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhitesmoke
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 4
      end
      object gridProdutos: TcxGrid
        Left = 0
        Top = 184
        Width = 1081
        Height = 115
        Align = alTop
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 5
        object cxGridDBTableView2: TcxGridDBTableView
          OnDblClick = cxGridDBTableView2DblClick
          DataController.DataSource = DSProdutos
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object cxGridDBTableView2id: TcxGridDBColumn
            Caption = 'C'#243'digo interno produto'
            DataBinding.FieldName = 'id'
          end
          object cxGridDBTableView2descricao: TcxGridDBColumn
            Caption = 'Descri'#231#227'o'
            DataBinding.FieldName = 'descricao'
            Width = 400
          end
          object cxGridDBTableView2forncedor: TcxGridDBColumn
            Caption = 'Fornecedor'
            DataBinding.FieldName = 'fornecedor'
            Width = 400
          end
          object cxGridDBTableView2marca: TcxGridDBColumn
            Caption = 'Marca'
            DataBinding.FieldName = 'marca'
            Width = 400
          end
          object cxGridDBTableView2qtd_estoque: TcxGridDBColumn
            Caption = 'Estoque'
            DataBinding.FieldName = 'qtd_estoque'
            Width = 90
          end
          object cxGridDBTableView2qtd_estoque_minimo: TcxGridDBColumn
            Caption = 'Estoque m'#237'nimo'
            DataBinding.FieldName = 'qtd_estoque_minimo'
            Width = 90
          end
        end
        object cxGridLevel2: TcxGridLevel
          GridView = cxGridDBTableView2
        end
      end
    end
  end
  object QInventarios: TFDQuery
    BeforeOpen = QInventariosBeforeOpen
    AfterOpen = QInventariosAfterOpen
    Connection = DMPrincipal.ConPostgres
    SQL.Strings = (
      'select id, data_inventario'
      'from inventarios'
      'where (data_inventario >= :pdataIni or :pdataIni is null)'
      '  and (data_inventario <= :pdataFim or :pdataFim is null)')
    Left = 644
    Top = 365
    ParamData = <
      item
        Name = 'PDATAINI'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PDATAFIM'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end>
    object QInventariosid: TGuidField
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Size = 38
    end
    object QInventariosdata_inventario: TDateField
      FieldName = 'data_inventario'
      Origin = 'data_inventario'
    end
  end
  object DSInventarios: TDataSource
    DataSet = QInventarios
    Left = 716
    Top = 366
  end
  object QInventarioDetalhe: TFDQuery
    BeforeOpen = QInventarioDetalheBeforeOpen
    Connection = DMPrincipal.ConPostgres
    SQL.Strings = (
      'select i.id, i.data_inventario, p.id codigo_produto,'
      
        '       p.descricao produto, f.nome fornecedor, m.descricao marca' +
        ', id.qtd'
      'from inventarios i'
      'inner join inventarios_detalhes id on i.id = id.inventario_id'
      'inner join produtos p on id.produto_id = p.id'
      'inner join fornecedores f on p.fornecedor_id = f.id'
      'inner join marcas m on p.marca_id = m.id'
      'where i.id =:pid')
    Left = 500
    Top = 509
    ParamData = <
      item
        Name = 'PID'
        DataType = ftGuid
        ParamType = ptInput
        Value = Null
      end>
    object QInventarioDetalheid: TGuidField
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Size = 38
    end
    object QInventarioDetalhedata_inventario: TDateField
      FieldName = 'data_inventario'
      Origin = 'data_inventario'
    end
    object QInventarioDetalhecodigo_produto: TGuidField
      AutoGenerateValue = arDefault
      FieldName = 'codigo_produto'
      Origin = 'codigo_produto'
      Size = 38
    end
    object QInventarioDetalheproduto: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'produto'
      Origin = 'produto'
      Size = 255
    end
    object QInventarioDetalhefornecedor: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'fornecedor'
      Origin = 'fornecedor'
      Size = 255
    end
    object QInventarioDetalhemarca: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'marca'
      Origin = 'marca'
      Size = 120
    end
    object QInventarioDetalheqtd: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtd'
      Origin = 'qtd'
    end
  end
  object DSInventarioDetalhe: TDataSource
    DataSet = QInventarioDetalhe
    Left = 652
    Top = 502
  end
  object tempProdutos: TFDMemTable
    Active = True
    FieldDefs = <
      item
        Name = 'produto_id'
        DataType = ftGuid
        Size = 38
      end
      item
        Name = 'descricao'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'fornecedor'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'marca'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'qtd'
        DataType = ftInteger
      end
      item
        Name = 'valor'
        DataType = ftFloat
      end
      item
        Name = 'valorTotal'
        DataType = ftFloat
      end>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 292
    Top = 469
    object tempProdutosproduto_id: TGuidField
      FieldName = 'produto_id'
      Size = 38
    end
    object tempProdutosdescricao: TStringField
      FieldName = 'descricao'
    end
    object tempProdutosfornecedor: TStringField
      FieldName = 'fornecedor'
    end
    object tempProdutosmarca: TStringField
      FieldName = 'marca'
    end
    object tempProdutosqtd: TIntegerField
      FieldName = 'qtd'
    end
  end
  object dstempProdutos: TDataSource
    DataSet = tempProdutos
    Left = 300
    Top = 534
  end
  object QProdutos: TFDQuery
    BeforeOpen = QProdutosBeforeOpen
    Connection = DMPrincipal.ConPostgres
    SQL.Strings = (
      
        'select p.id, p.descricao, p.fornecedor_id, f.nome as fornecedor,' +
        ' p.marca_id, m.descricao as marca, p.preco_compra, p.markup,'
      
        '      (p.preco_compra + p.preco_compra * p.markup/100) as preco_' +
        'venda,'
      '      p.qtd_estoque,'
      '      p.qtd_estoque_minimo,'
      '      p.ativo'
      'from produtos p'
      'inner join fornecedores f on p.fornecedor_id = f.id'
      'inner join marcas m on p.marca_id = m.id'
      'where (p.fornecedor_id =:pfornid or :pfornid is null)'
      '  and (p.marca_id =:pmarcaid or :pmarcaid is null)'
      '  and (p.descricao like :pdescricao or :pdescricao is null)    '
      '  and (p.ativo = true)'
      '  and (p.id =:pid or :pid is null)'
      'order by p.descricao')
    Left = 588
    Top = 261
    ParamData = <
      item
        Name = 'PFORNID'
        DataType = ftGuid
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PMARCAID'
        DataType = ftGuid
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PDESCRICAO'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PID'
        DataType = ftGuid
        ParamType = ptInput
        Value = Null
      end>
    object QProdutosid: TGuidField
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Size = 38
    end
    object QProdutosdescricao: TWideStringField
      FieldName = 'descricao'
      Origin = 'descricao'
      Size = 255
    end
    object QProdutosfornecedor_id: TGuidField
      FieldName = 'fornecedor_id'
      Origin = 'fornecedor_id'
      Size = 38
    end
    object QProdutosmarca_id: TGuidField
      FieldName = 'marca_id'
      Origin = 'marca_id'
      Size = 38
    end
    object QProdutosmarca: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'marca'
      Origin = 'marca'
      Size = 120
    end
    object QProdutospreco_compra: TBCDField
      FieldName = 'preco_compra'
      Origin = 'preco_compra'
      Precision = 12
      Size = 2
    end
    object QProdutosmarkup: TBCDField
      FieldName = 'markup'
      Origin = 'markup'
      Precision = 12
      Size = 2
    end
    object QProdutospreco_venda: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'preco_venda'
      Origin = 'preco_venda'
      ReadOnly = True
      Precision = 64
      Size = 64
    end
    object QProdutosqtd_estoque: TIntegerField
      FieldName = 'qtd_estoque'
      Origin = 'qtd_estoque'
    end
    object QProdutosqtd_estoque_minimo: TIntegerField
      FieldName = 'qtd_estoque_minimo'
      Origin = 'qtd_estoque_minimo'
    end
    object QProdutosativo: TBooleanField
      FieldName = 'ativo'
      Origin = 'ativo'
    end
    object QProdutosfornecedor: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'fornecedor'
      Origin = 'fornecedor'
      Size = 255
    end
  end
  object DSProdutos: TDataSource
    DataSet = QProdutos
    Left = 644
    Top = 262
  end
  object QPesqForn: TFDQuery
    Connection = DMPrincipal.ConPostgres
    SQL.Strings = (
      'select id, nome'
      'from fornecedores'
      'where ativo = true'
      'order by nome')
    Left = 252
    Top = 93
    object QPesqFornid: TGuidField
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Size = 38
    end
    object QPesqFornnome: TWideStringField
      DisplayLabel = 'Nome'
      FieldName = 'nome'
      Origin = 'nome'
      Size = 255
    end
  end
  object DSPesqForn: TDataSource
    DataSet = QPesqForn
    Left = 300
    Top = 94
  end
  object QPesqMarcas: TFDQuery
    Connection = DMPrincipal.ConPostgres
    SQL.Strings = (
      'select id, descricao'
      'from marcas'
      'order by descricao')
    Left = 556
    Top = 93
    object QPesqMarcasid: TGuidField
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Size = 38
    end
    object QPesqMarcasdescricao: TWideStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'descricao'
      Origin = 'descricao'
      Size = 120
    end
  end
  object DSPesMarcas: TDataSource
    DataSet = QPesqMarcas
    Left = 604
    Top = 94
  end
  object insertInventarioSQL: TFDCommand
    Connection = DMPrincipal.ConPostgres
    CommandText.Strings = (
      'insert into inventarios'
      '(id, data_inventario, user_id)'
      'values'
      '(:pid, :pdata_inventario, :puser_id)')
    ParamData = <
      item
        Name = 'PID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PDATA_INVENTARIO'
        DataType = ftGuid
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PUSER_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 308
    Top = 390
  end
  object insertItensSQL: TFDCommand
    Connection = DMPrincipal.ConPostgres
    CommandText.Strings = (
      'insert into inventarios_detalhes'
      '(inventario_id, produto_id, qtd)'
      'values'
      '(:pinventario_id, :pproduto_id, :pqtd)')
    ParamData = <
      item
        Name = 'PINVENTARIO_ID'
        DataType = ftGuid
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PPRODUTO_ID'
        DataType = ftGuid
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PQTD'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 428
    Top = 390
  end
  object updateQtdProdutosSQL: TFDCommand
    Connection = DMPrincipal.ConPostgres
    CommandText.Strings = (
      'update produtos'
      'set qtd_estoque =:pqtd_estoque'
      'where id =:pid')
    ParamData = <
      item
        Name = 'PQTD_ESTOQUE'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PID'
        DataType = ftGuid
        ParamType = ptInput
        Value = Null
      end>
    Left = 804
    Top = 454
  end
end
