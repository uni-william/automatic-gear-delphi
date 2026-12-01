object FormProdutos: TFormProdutos
  Left = 0
  Top = 0
  Caption = 'Produtos'
  ClientHeight = 662
  ClientWidth = 1069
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
    Width = 1069
    Height = 662
    ActivePage = tsListagem
    Align = alClient
    Style = tsFlatButtons
    TabOrder = 0
    ExplicitHeight = 658
    object tsListagem: TTabSheet
      Caption = 'Listagem'
      object gridProdutos: TcxGrid
        Left = 0
        Top = 184
        Width = 1061
        Height = 445
        Align = alClient
        TabOrder = 0
        ExplicitHeight = 441
        object gridProdutosDBTableView1: TcxGridDBTableView
          OnDblClick = gridProdutosDBTableView1DblClick
          DataController.DataSource = DSProdutos
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.GroupByBox = False
          object gridProdutosDBTableView1descricao: TcxGridDBColumn
            Caption = 'Descri'#231#227'o'
            DataBinding.FieldName = 'descricao'
            Width = 400
          end
          object gridProdutosDBTableView1forncedor: TcxGridDBColumn
            Caption = 'Fornecedor'
            DataBinding.FieldName = 'forncedor'
            Width = 400
          end
          object gridProdutosDBTableView1marca: TcxGridDBColumn
            Caption = 'Marca'
            DataBinding.FieldName = 'marca'
            Width = 214
          end
          object gridProdutosDBTableView1preco_compra: TcxGridDBColumn
            Caption = 'Pre'#231'o Compra'
            DataBinding.FieldName = 'preco_compra'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Width = 113
          end
          object gridProdutosDBTableView1markup: TcxGridDBColumn
            Caption = 'Markup %'
            DataBinding.FieldName = 'markup'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = '0.00;-0.00'
            Width = 67
          end
          object gridProdutosDBTableView1preco_venda: TcxGridDBColumn
            Caption = 'Pre'#231'o Venda'
            DataBinding.FieldName = 'preco_venda'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Width = 102
          end
          object gridProdutosDBTableView1qtd_estoque: TcxGridDBColumn
            Caption = 'Estoque'
            DataBinding.FieldName = 'qtd_estoque'
            PropertiesClassName = 'TcxLabelProperties'
          end
          object gridProdutosDBTableView1qtd_estoque_minimo: TcxGridDBColumn
            Caption = 'Estoque M'#237'nimo'
            DataBinding.FieldName = 'qtd_estoque_minimo'
            PropertiesClassName = 'TcxLabelProperties'
            Width = 96
          end
          object gridProdutosDBTableView1ativo: TcxGridDBColumn
            Caption = 'Ativo'
            DataBinding.FieldName = 'ativo'
            PropertiesClassName = 'TcxCheckBoxProperties'
            Properties.Alignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 50
          end
        end
        object gridProdutosLevel1: TcxGridLevel
          GridView = gridProdutosDBTableView1
        end
      end
      object Panel2: TPanel
        Left = 0
        Top = 0
        Width = 1061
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
          ImageIndex = 2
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
          ImageIndex = 6
          Images = DMPrincipal.ImageList
          ParentFont = False
          TabOrder = 1
          OnClick = btnNovoClick
        end
        object BitBtn1: TBitBtn
          Left = 966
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
      object Panel1: TPanel
        Left = 0
        Top = 57
        Width = 1061
        Height = 26
        Align = alTop
        Caption = 'FIltros'
        Color = clBlue
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 2
      end
      object Panel3: TPanel
        Left = 0
        Top = 83
        Width = 1061
        Height = 101
        Align = alTop
        BevelInner = bvLowered
        TabOrder = 3
        object Label1: TLabel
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
        object Label3: TLabel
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
        object Label5: TLabel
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
          Height = 23
          CharCase = ecUpperCase
          TabOrder = 2
        end
        object chPesqAtivos: TCheckBox
          Left = 864
          Top = 67
          Width = 121
          Height = 17
          Alignment = taLeftJustify
          Caption = 'Somente Ativos'
          Checked = True
          State = cbChecked
          TabOrder = 3
        end
      end
    end
    object tsCadastro: TTabSheet
      Caption = 'Cadastro'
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
        Width = 1061
        Height = 58
        Align = alTop
        BorderStyle = bsSingle
        TabOrder = 0
        object btSalvar: TBitBtn
          Left = 1
          Top = 1
          Width = 98
          Height = 52
          Align = alLeft
          Caption = '&Salvar'
          ImageIndex = 3
          Images = DMPrincipal.ImageList
          TabOrder = 0
          OnClick = btSalvarClick
        end
        object btVoltar: TBitBtn
          Left = 197
          Top = 1
          Width = 98
          Height = 52
          Align = alLeft
          Caption = '&Voltar'
          ImageIndex = 4
          Images = DMPrincipal.ImageList
          TabOrder = 1
          OnClick = btVoltarClick
        end
        object btNovo: TBitBtn
          Left = 99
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
          ImageIndex = 6
          Images = DMPrincipal.ImageList
          ParentFont = False
          TabOrder = 2
          OnClick = btNovoClick
        end
        object BitBtn2: TBitBtn
          Left = 958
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
          TabOrder = 3
        end
      end
      object Panel4: TPanel
        Left = 0
        Top = 58
        Width = 1061
        Height = 571
        Align = alClient
        TabOrder = 1
        ExplicitHeight = 567
        object Label2: TLabel
          Left = 106
          Top = 40
          Width = 18
          Height = 17
          Caption = 'ID:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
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
        object Label4: TLabel
          Left = 61
          Top = 163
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
          Left = 50
          Top = 65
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
        object Label7: TLabel
          Left = 83
          Top = 113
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
        object Label8: TLabel
          Left = 15
          Top = 211
          Width = 109
          Height = 17
          Caption = 'Pre'#231'o de Compra:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label9: TLabel
          Left = 58
          Top = 267
          Width = 66
          Height = 17
          Alignment = taRightJustify
          Caption = 'Markup %:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label10: TLabel
          Left = 25
          Top = 323
          Width = 99
          Height = 17
          Alignment = taRightJustify
          Caption = 'Pre'#231'o de Venda:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label12: TLabel
          Left = 19
          Top = 371
          Width = 105
          Height = 17
          Alignment = taRightJustify
          Caption = 'Estoque m'#237'nimo:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label14: TLabel
          Left = 71
          Top = 419
          Width = 53
          Height = 17
          Alignment = taRightJustify
          Caption = 'Estoque:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblEstoque: TLabel
          Left = 136
          Top = 417
          Width = 9
          Height = 21
          Caption = '0'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
        end
        object edtDescricao: TEdit
          Left = 136
          Top = 159
          Width = 529
          Height = 25
          CharCase = ecUpperCase
          TabOrder = 2
        end
        object chAtivo: TCheckBox
          Left = 77
          Top = 464
          Width = 68
          Height = 17
          Alignment = taLeftJustify
          Caption = 'Ativo:'
          Checked = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
          State = cbChecked
          TabOrder = 5
        end
        object cbFornecedor: TcxLookupComboBox
          Left = 136
          Top = 61
          Properties.KeyFieldNames = 'id'
          Properties.ListColumns = <
            item
              FieldName = 'nome'
            end>
          Properties.ListSource = DSFornecedor
          Properties.ReadOnly = False
          TabOrder = 0
          Width = 337
        end
        object cbMarca: TcxLookupComboBox
          Left = 136
          Top = 110
          Properties.KeyFieldNames = 'id'
          Properties.ListColumns = <
            item
              FieldName = 'descricao'
            end>
          Properties.ListSource = DSMarca
          Properties.ReadOnly = False
          TabOrder = 1
          Width = 337
        end
        object edtPrecoCompra: TcxCurrencyEdit
          Left = 136
          Top = 207
          Properties.OnEditValueChanged = edtPrecoCompraPropertiesEditValueChanged
          TabOrder = 3
          Width = 145
        end
        object edtMarkup: TcxCurrencyEdit
          Left = 136
          Top = 263
          Properties.DisplayFormat = '0.00;-0.00'
          Properties.OnEditValueChanged = edtPrecoCompraPropertiesEditValueChanged
          TabOrder = 4
          Width = 145
        end
        object edtPrecoVenda: TcxCurrencyEdit
          Left = 136
          Top = 319
          TabStop = False
          Properties.ReadOnly = True
          TabOrder = 6
          Width = 145
        end
        object edtEstoqueMinimo: TEdit
          Left = 136
          Top = 368
          Width = 121
          Height = 25
          NumbersOnly = True
          TabOrder = 7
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
    Left = 556
    Top = 173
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
    Left = 604
    Top = 174
  end
  object QPesqMarcas: TFDQuery
    Connection = DMPrincipal.ConPostgres
    SQL.Strings = (
      'select id, descricao'
      'from marcas'
      'order by descricao')
    Left = 532
    Top = 293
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
    Left = 580
    Top = 294
  end
  object QProdutos: TFDQuery
    BeforeOpen = QProdutosBeforeOpen
    Connection = DMPrincipal.ConPostgres
    SQL.Strings = (
      
        'select p.id, p.descricao, p.fornecedor_id, f.nome as forncedor, ' +
        'p.marca_id, m.descricao as marca, p.preco_compra, p.markup,'
      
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
      '  and (p.ativo =:pativo or :pativo is null)'
      'order by p.descricao')
    Left = 644
    Top = 365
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
        Name = 'PATIVO'
        DataType = ftBoolean
        ParamType = ptInput
        Value = Null
      end>
  end
  object DSProdutos: TDataSource
    DataSet = QProdutos
    Left = 692
    Top = 366
  end
  object QFornecedor: TFDQuery
    Connection = DMPrincipal.ConPostgres
    SQL.Strings = (
      'select id, nome'
      'from fornecedores'
      'where ativo = true'
      'order by nome')
    Left = 724
    Top = 181
    object QFornecedorid: TGuidField
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Size = 38
    end
    object QFornecedornome: TWideStringField
      DisplayLabel = 'Nome'
      FieldName = 'nome'
      Origin = 'nome'
      Size = 255
    end
  end
  object DSFornecedor: TDataSource
    DataSet = QFornecedor
    Left = 804
    Top = 182
  end
  object QMarca: TFDQuery
    Connection = DMPrincipal.ConPostgres
    SQL.Strings = (
      'select id, descricao'
      'from marcas'
      'order by descricao')
    Left = 724
    Top = 293
    object QMarcaid: TGuidField
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Size = 38
    end
    object QMarcadescricao: TWideStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'descricao'
      Origin = 'descricao'
      Size = 120
    end
  end
  object DSMarca: TDataSource
    DataSet = QMarca
    Left = 788
    Top = 294
  end
  object insertSQL: TFDCommand
    Connection = DMPrincipal.ConPostgres
    CommandText.Strings = (
      'insert into produtos'
      
        '(id, marca_id, fornecedor_id, descricao, preco_compra, markup, q' +
        'td_estoque, qtd_estoque_minimo, ativo)'
      'values'
      
        '(:pid, :pmarca_id, :pfornecedor_id, :pdescricao, :ppreco_compra,' +
        ' :pmarkup, 0, :pqtd_estoque_minimo, :pativo)')
    ParamData = <
      item
        Name = 'PID'
        DataType = ftGuid
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PMARCA_ID'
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
        Name = 'PDESCRICAO'
        DataType = ftString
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
        Name = 'PMARKUP'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PQTD_ESTOQUE_MINIMO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PATIVO'
        DataType = ftBoolean
        ParamType = ptInput
        Value = Null
      end>
    Left = 772
    Top = 462
  end
  object updaSQL: TFDCommand
    Connection = DMPrincipal.ConPostgres
    CommandText.Strings = (
      'update produtos set'
      'fornecedor_id =:pfornecedor_id,'
      'marca_id =:pmarca_id,'
      'descricao =:pdescricao,'
      'preco_compra =:ppreco_compra,'
      'markup =:pmarkup,'
      'qtd_estoque_minimo =:pqtd_estoque_minimo,'
      'ativo =:pativo'
      'where id =:pid')
    ParamData = <
      item
        Name = 'PFORNECEDOR_ID'
        DataType = ftGuid
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PMARCA_ID'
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
        Name = 'PPRECO_COMPRA'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PMARKUP'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PQTD_ESTOQUE_MINIMO'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PATIVO'
        DataType = ftBoolean
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PID'
        DataType = ftGuid
        ParamType = ptInput
        Value = Null
      end>
    Left = 844
    Top = 462
  end
end
