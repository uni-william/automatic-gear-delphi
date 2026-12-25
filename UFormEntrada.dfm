object FormEntrada: TFormEntrada
  Left = 0
  Top = 0
  Caption = 'Entradas de mercadorias'
  ClientHeight = 668
  ClientWidth = 1115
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
    Width = 1115
    Height = 668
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
        Width = 1107
        Height = 511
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
          DataController.DataSource = DSEntradas
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object gridInventariosDBTableView1id: TcxGridDBColumn
            Caption = 'ID entrada'
            DataBinding.FieldName = 'id'
            Width = 264
          end
          object gridInventariosDBTableView1data_entrada: TcxGridDBColumn
            Caption = 'Data da entrada'
            DataBinding.FieldName = 'data_entrada'
            Width = 103
          end
          object gridInventariosDBTableView1valor_total: TcxGridDBColumn
            Caption = 'Valor total'
            DataBinding.FieldName = 'valor_total'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Width = 107
          end
          object gridInventariosDBTableView1fornecedor: TcxGridDBColumn
            Caption = 'Fornecedor'
            DataBinding.FieldName = 'fornecedor'
            Width = 400
          end
        end
        object gridInventariosLevel1: TcxGridLevel
          GridView = gridInventariosDBTableView1
        end
      end
      object Panel2: TPanel
        Left = 0
        Top = 0
        Width = 1107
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
          Left = 1012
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
        Width = 1107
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
      Caption = 'Detalhes'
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
        Width = 1107
        Height = 58
        Align = alTop
        BorderStyle = bsSingle
        TabOrder = 0
        object BitBtn2: TBitBtn
          Left = 1004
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
          OnClick = BitBtn5Click
        end
      end
      object Panel4: TPanel
        Left = 0
        Top = 58
        Width = 1107
        Height = 575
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
          Width = 1105
          Height = 54
          Align = alTop
          TabOrder = 0
          object Label4: TLabel
            Left = 479
            Top = 14
            Width = 106
            Height = 21
            Caption = 'Data Invent'#225'rio'
          end
          object Label2: TLabel
            Left = 32
            Top = 16
            Width = 72
            Height = 21
            Caption = 'ID Entrada'
          end
          object Label9: TLabel
            Left = 767
            Top = 14
            Width = 75
            Height = 21
            Caption = 'Valor Total:'
          end
          object cxDBDateEdit1: TcxDBDateEdit
            Left = 616
            Top = 10
            DataBinding.DataField = 'data_entrada'
            DataBinding.DataSource = DSEntradaDetalhe
            TabOrder = 0
            Width = 121
          end
          object cxDBLabel1: TcxDBLabel
            Left = 114
            Top = 14
            DataBinding.DataField = 'id'
            DataBinding.DataSource = DSEntradaDetalhe
            TabOrder = 1
            Height = 21
            Width = 358
          end
          object cxDBLabel2: TcxDBLabel
            Left = 866
            Top = 14
            DataBinding.DataField = 'valor_total'
            DataBinding.DataSource = DSEntradaDetalhe
            TabOrder = 2
            Height = 21
            Width = 159
          end
        end
        object grideProdutos: TcxGrid
          Left = 1
          Top = 55
          Width = 1105
          Height = 519
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          object cxGridDBTableView1: TcxGridDBTableView
            DataController.DataSource = DSEntradaDetalhe
            OptionsData.CancelOnExit = False
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsView.GroupByBox = False
            object cxGridDBTableView1produto: TcxGridDBColumn
              Caption = 'Descri'#231#227'o'
              DataBinding.FieldName = 'produto'
              PropertiesClassName = 'TcxLabelProperties'
              Width = 400
            end
            object cxGridDBTableView1fornecedor: TcxGridDBColumn
              Caption = 'Fornecedor'
              DataBinding.FieldName = 'fornecedor'
              PropertiesClassName = 'TcxLabelProperties'
              Width = 400
            end
            object cxGridDBTableView1marca: TcxGridDBColumn
              Caption = 'Marca'
              DataBinding.FieldName = 'marca'
              PropertiesClassName = 'TcxLabelProperties'
              Width = 390
            end
            object cxGridDBTableView1qtd: TcxGridDBColumn
              Caption = 'Qtde'
              DataBinding.FieldName = 'qtd'
              PropertiesClassName = 'TcxLabelProperties'
              Width = 53
            end
            object cxGridDBTableView1preco_compra: TcxGridDBColumn
              Caption = 'Pre'#231'o compra'
              DataBinding.FieldName = 'preco_compra'
            end
            object cxGridDBTableView1total_compra: TcxGridDBColumn
              Caption = 'Total compra'
              DataBinding.FieldName = 'total_compra'
              Width = 95
            end
            object cxGridDBTableView1atualizar_preco: TcxGridDBColumn
              Caption = 'Atualizar pre'#231'o'
              DataBinding.FieldName = 'atualizar_preco'
              PropertiesClassName = 'TcxCheckBoxProperties'
              Width = 100
            end
          end
          object cxGridLevel1: TcxGridLevel
            GridView = cxGridDBTableView1
          end
        end
      end
    end
    object tsMovo: TTabSheet
      Caption = 'Nova entrada'
      ImageIndex = 2
      object Panel1: TPanel
        Left = 0
        Top = 0
        Width = 1107
        Height = 58
        Align = alTop
        BorderStyle = bsSingle
        TabOrder = 0
        object BitBtn3: TBitBtn
          Left = 1004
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
          Width = 222
          Height = 52
          Align = alLeft
          Caption = 'F&inalizar entrada de mercadorias'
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
          Left = 223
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
          Left = 321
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
        Top = 105
        Width = 1107
        Height = 103
        Align = alTop
        TabOrder = 1
        object Label7: TLabel
          Left = 36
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
        object Label6: TLabel
          Left = 58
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
        object edtPesqDescricao: TEdit
          Left = 104
          Top = 64
          Width = 737
          Height = 25
          CharCase = ecUpperCase
          TabOrder = 0
        end
        object btnConsultarProdutosEntrada: TBitBtn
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
          TabOrder = 1
          OnClick = btnConsultarProdutosEntradaClick
        end
        object cbPesqMarca: TcxLookupComboBox
          Left = 104
          Top = 14
          Properties.KeyFieldNames = 'id'
          Properties.ListColumns = <
            item
              FieldName = 'descricao'
            end>
          Properties.ListSource = DSPesMarcas
          Properties.ReadOnly = False
          TabOrder = 2
          Width = 337
        end
      end
      object Panel8: TPanel
        Left = 0
        Top = 208
        Width = 1107
        Height = 23
        Align = alTop
        Caption = 'Selecione o produto para adicionar'
        Color = clCadetblue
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
        Top = 371
        Width = 1107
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
          DataController.DataSource = dstempProdutos
          DataController.Summary.FooterSummaryItems = <
            item
              Kind = skSum
              Column = grideTemptotal
            end>
          OptionsData.CancelOnExit = False
          OptionsData.Inserting = False
          OptionsView.Footer = True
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
            Properties.OnEditValueChanged = grideTemppreco_compraPropertiesEditValueChanged
            Width = 80
          end
          object grideTemppreco_compra: TcxGridDBColumn
            Caption = 'Pre'#231'o compra'
            DataBinding.FieldName = 'preco_compra'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.OnEditValueChanged = grideTemppreco_compraPropertiesEditValueChanged
            Width = 93
          end
          object grideTempatualizar_preco: TcxGridDBColumn
            Caption = 'Atualizar pre'#231'o'
            DataBinding.FieldName = 'atualizar_preco'
            PropertiesClassName = 'TcxCheckBoxProperties'
            Properties.OnEditValueChanged = grideTemppreco_compraPropertiesEditValueChanged
            Width = 100
          end
          object grideTemptotal: TcxGridDBColumn
            Caption = 'Total'
            DataBinding.FieldName = 'total'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.ReadOnly = True
          end
        end
        object gridTempLevel1: TcxGridLevel
          GridView = grideTemp
        end
      end
      object Panel9: TPanel
        Left = 0
        Top = 346
        Width = 1107
        Height = 25
        Align = alTop
        Caption = 'Produtos selecionados'
        Color = clSlateblue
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
        Top = 231
        Width = 1107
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
            PropertiesClassName = 'TcxLabelProperties'
          end
          object cxGridDBTableView2descricao: TcxGridDBColumn
            Caption = 'Descri'#231#227'o'
            DataBinding.FieldName = 'descricao'
            PropertiesClassName = 'TcxLabelProperties'
            Width = 400
          end
          object cxGridDBTableView2forncedor: TcxGridDBColumn
            Caption = 'Fornecedor'
            DataBinding.FieldName = 'fornecedor'
            PropertiesClassName = 'TcxLabelProperties'
            Width = 400
          end
          object cxGridDBTableView2marca: TcxGridDBColumn
            Caption = 'Marca'
            DataBinding.FieldName = 'marca'
            PropertiesClassName = 'TcxLabelProperties'
            Width = 400
          end
          object cxGridDBTableView2preco_compra: TcxGridDBColumn
            DataBinding.FieldName = 'preco_compra'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.ReadOnly = True
          end
        end
        object cxGridLevel2: TcxGridLevel
          GridView = cxGridDBTableView2
        end
      end
      object Panel10: TPanel
        Left = 0
        Top = 58
        Width = 1107
        Height = 47
        Align = alTop
        TabOrder = 6
        object Label5: TLabel
          Left = 21
          Top = 13
          Width = 137
          Height = 17
          Caption = 'Informe o fornecedor:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label10: TLabel
          Left = 541
          Top = 10
          Width = 33
          Height = 17
          Caption = 'Data:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object cbPesqForn: TcxLookupComboBox
          Left = 164
          Top = 6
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
        object cbData: TcxDateEdit
          Left = 582
          Top = 6
          Properties.SaveTime = False
          Properties.ShowTime = False
          TabOrder = 1
          Width = 109
        end
      end
    end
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
    Left = 508
    Top = 197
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
    Left = 556
    Top = 198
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
    Left = 436
    Top = 309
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
    Left = 492
    Top = 310
  end
  object tempProdutos: TFDMemTable
    Active = True
    AfterInsert = tempProdutosAfterInsert
    AfterDelete = tempProdutosAfterDelete
    OnCalcFields = tempProdutosCalcFields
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
        Name = 'preco_compra'
        DataType = ftFloat
      end
      item
        Name = 'atualizar_preco'
        DataType = ftBoolean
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
    object tempProdutospreco_compra: TFloatField
      FieldName = 'preco_compra'
    end
    object tempProdutosatualizar_preco: TBooleanField
      FieldName = 'atualizar_preco'
    end
    object tempProdutostotal: TFloatField
      FieldKind = fkCalculated
      FieldName = 'total'
      currency = True
      Calculated = True
    end
  end
  object dstempProdutos: TDataSource
    DataSet = tempProdutos
    Left = 300
    Top = 534
  end
  object QEntradas: TFDQuery
    AfterOpen = QEntradasAfterOpen
    Connection = DMPrincipal.ConPostgres
    SQL.Strings = (
      
        'select e.id, e.data_entrada, e.valor_total, e.fornecedor_id, f.n' +
        'ome fornecedor'
      'from entradas e'
      'inner join fornecedores f on e.fornecedor_id = f.id'
      'where (data_entrada >= :pdataIni or :pdataIni is null)'
      '  and (data_entrada <= :pdataFim or :pdataFim is null)')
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
    object QEntradasid: TGuidField
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Size = 38
    end
    object QEntradasdata_entrada: TDateField
      FieldName = 'data_entrada'
      Origin = 'data_entrada'
    end
    object QEntradasvalor_total: TBCDField
      FieldName = 'valor_total'
      Origin = 'valor_total'
      Precision = 12
      Size = 2
    end
    object QEntradasfornecedor_id: TGuidField
      FieldName = 'fornecedor_id'
      Origin = 'fornecedor_id'
      Size = 38
    end
    object QEntradasfornecedor: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'fornecedor'
      Origin = 'fornecedor'
      Size = 255
    end
  end
  object DSEntradas: TDataSource
    DataSet = QEntradas
    Left = 716
    Top = 366
  end
  object QEntradaDetalhe: TFDQuery
    BeforeOpen = QEntradaDetalheBeforeOpen
    Connection = DMPrincipal.ConPostgres
    SQL.Strings = (
      'select e.id, e.data_entrada, e.valor_total, p.id codigo_produto,'
      
        '       p.descricao produto, f.nome fornecedor, m.descricao marca' +
        ', ed.qtd, ed.preco_compra, (ed.qtd * ed.preco_compra) total_comp' +
        'ra, ed.atualizar_preco'
      'from entradas e'
      'inner join entradas_detalhes ed on e.id = ed.entrada_id'
      'inner join produtos p on ed.produto_id = p.id'
      'inner join fornecedores f on p.fornecedor_id = f.id'
      'inner join marcas m on p.marca_id = m.id'
      'where e.id =:pid')
    Left = 500
    Top = 509
    ParamData = <
      item
        Name = 'PID'
        DataType = ftGuid
        ParamType = ptInput
        Value = Null
      end>
    object QEntradaDetalheid: TGuidField
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Size = 38
    end
    object QEntradaDetalhedata_entrada: TDateField
      FieldName = 'data_entrada'
      Origin = 'data_entrada'
    end
    object QEntradaDetalhevalor_total: TBCDField
      FieldName = 'valor_total'
      Origin = 'valor_total'
      currency = True
      Precision = 12
      Size = 2
    end
    object QEntradaDetalhecodigo_produto: TGuidField
      AutoGenerateValue = arDefault
      FieldName = 'codigo_produto'
      Origin = 'codigo_produto'
      Size = 38
    end
    object QEntradaDetalheproduto: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'produto'
      Origin = 'produto'
      Size = 255
    end
    object QEntradaDetalhefornecedor: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'fornecedor'
      Origin = 'fornecedor'
      Size = 255
    end
    object QEntradaDetalhemarca: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'marca'
      Origin = 'marca'
      Size = 120
    end
    object QEntradaDetalheqtd: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'qtd'
      Origin = 'qtd'
    end
    object QEntradaDetalhepreco_compra: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'preco_compra'
      Origin = 'preco_compra'
      currency = True
      Precision = 12
      Size = 2
    end
    object QEntradaDetalheatualizar_preco: TBooleanField
      AutoGenerateValue = arDefault
      FieldName = 'atualizar_preco'
      Origin = 'atualizar_preco'
    end
    object QEntradaDetalhetotal_compra: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'total_compra'
      Origin = 'total_compra'
      ReadOnly = True
      currency = True
      Precision = 64
      Size = 64
    end
  end
  object DSEntradaDetalhe: TDataSource
    DataSet = QEntradaDetalhe
    Left = 652
    Top = 502
  end
  object insertSQL: TFDCommand
    Connection = DMPrincipal.ConPostgres
    CommandText.Strings = (
      'insert into entradas'
      '(id, fornecedor_id, data_entrada, valor_total, user_id)'
      'values'
      
        '(:pid, :pfornecedor_id, :pdata_entrada, :pvalor_total, :puser_id' +
        ')')
    ParamData = <
      item
        Name = 'PID'
        DataType = ftGuid
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PFORNECEDOR_ID'
        DataType = ftGuid
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PDATA_ENTRADA'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PVALOR_TOTAL'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PUSER_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 228
    Top = 422
  end
  object insertItensSQL: TFDCommand
    Connection = DMPrincipal.ConPostgres
    CommandText.Strings = (
      'insert into entradas_detalhes'
      '(entrada_id, produto_id, qtd, preco_compra, atualizar_preco)'
      'values'
      
        '(:pentrada_id, :pproduto_id, :pqtd, :ppreco_compra, :patualizar_' +
        'preco)')
    ParamData = <
      item
        Name = 'PENTRADA_ID'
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
      end
      item
        Name = 'PPRECO_COMPRA'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PATUALIZAR_PRECO'
        DataType = ftBoolean
        ParamType = ptInput
        Value = Null
      end>
    Left = 340
    Top = 422
  end
  object updateProdutoWithoutPreco: TFDCommand
    Connection = DMPrincipal.ConPostgres
    CommandText.Strings = (
      'update produtos set qtd_estoque = qtd_estoque + :pqtd_estoque'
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
    Left = 476
    Top = 430
  end
  object updateProdutoWithPreco: TFDCommand
    Connection = DMPrincipal.ConPostgres
    CommandText.Strings = (
      'update produtos'
      '  set qtd_estoque = qtd_estoque + :pqtd_estoque,'
      '      preco_compra =:ppreco_compra'
      'where id =:pid')
    ParamData = <
      item
        Name = 'PQTD_ESTOQUE'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PPRECO_COMPRA'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PID'
        DataType = ftGuid
        ParamType = ptInput
        Value = Null
      end>
    Left = 636
    Top = 430
  end
end
