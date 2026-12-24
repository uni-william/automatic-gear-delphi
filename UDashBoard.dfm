object FormDashBoard: TFormDashBoard
  Left = 0
  Top = 0
  Caption = 'DashBoard'
  ClientHeight = 737
  ClientWidth = 1187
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
  TextHeight = 15
  object GridPanel1: TGridPanel
    Left = 0
    Top = 0
    Width = 1187
    Height = 737
    Align = alClient
    ColumnCollection = <
      item
        Value = 50.00000000000000000
      end
      item
        Value = 50.00000000000000000
      end>
    ControlCollection = <
      item
        Column = 0
        Control = Panel1
        Row = 0
      end
      item
        Column = 1
        Control = Panel2
        Row = 0
      end
      item
        Column = 0
        Control = Panel5
        Row = 1
      end
      item
        Column = 1
        Control = Panel7
        Row = 1
      end>
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlue
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    RowCollection = <
      item
        Value = 50.00000000000000000
      end
      item
        Value = 50.00000000000000000
      end>
    TabOrder = 0
    OnDblClick = GridPanel1DblClick
    ExplicitWidth = 1080
    object Panel1: TPanel
      Left = 1
      Top = 1
      Width = 592
      Height = 368
      Align = alClient
      TabOrder = 0
      OnClick = Panel1Click
      ExplicitWidth = 539
      object gridEstoqueBaixo: TcxGrid
        Left = 1
        Top = 20
        Width = 590
        Height = 347
        Align = alClient
        TabOrder = 0
        ExplicitWidth = 537
        object tableEstoqueBaixo: TcxGridDBTableView
          OnDblClick = GridPanel1DblClick
          DataController.DataSource = DSEstoqueBaixo
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.NoDataToDisplayInfoText = 'Sem registros'
          OptionsView.GroupByBox = False
          object tableEstoqueBaixodescricao: TcxGridDBColumn
            Caption = 'Produto'
            DataBinding.FieldName = 'descricao'
            Width = 400
          end
          object tableEstoqueBaixoforncedor: TcxGridDBColumn
            Caption = 'Fornecedor'
            DataBinding.FieldName = 'forncedor'
            Width = 300
          end
          object tableEstoqueBaixoqtd_estoque: TcxGridDBColumn
            Caption = 'Estqoue'
            DataBinding.FieldName = 'qtd_estoque'
          end
          object tableEstoqueBaixoqtd_estoque_minimo: TcxGridDBColumn
            Caption = 'M'#237'nimo'
            DataBinding.FieldName = 'qtd_estoque_minimo'
          end
        end
        object levelEstoqueBaixo: TcxGridLevel
          GridView = tableEstoqueBaixo
        end
      end
      object Panel3: TPanel
        Left = 1
        Top = 1
        Width = 590
        Height = 19
        Align = alTop
        Caption = 'Produtos com estoque baixo'
        Color = clRed
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 1
        ExplicitWidth = 537
      end
    end
    object Panel2: TPanel
      Left = 593
      Top = 1
      Width = 593
      Height = 368
      Align = alClient
      TabOrder = 1
      OnDblClick = GridPanel1DblClick
      ExplicitLeft = 540
      ExplicitWidth = 539
      object Label1: TLabel
        Left = 168
        Top = 98
        Width = 110
        Height = 65
        Caption = 'Total:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -48
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object Label2: TLabel
        Left = 160
        Top = 167
        Width = 115
        Height = 65
        Caption = 'Qtde:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -48
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object DBText1: TDBText
        Left = 292
        Top = 98
        Width = 285
        Height = 65
        Alignment = taRightJustify
        DataField = 'total'
        DataSource = DSVendasDoDia
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -48
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object DBText2: TDBText
        Left = 363
        Top = 167
        Width = 214
        Height = 65
        Alignment = taRightJustify
        DataField = 'qtd'
        DataSource = DSVendasDoDia
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -48
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object Panel4: TPanel
        Left = 1
        Top = 1
        Width = 591
        Height = 19
        Align = alTop
        Caption = 'Vendas do dia'
        Color = clGreen
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 0
        ExplicitWidth = 537
      end
    end
    object Panel5: TPanel
      Left = 1
      Top = 369
      Width = 592
      Height = 367
      Align = alClient
      TabOrder = 2
      ExplicitWidth = 539
      object Panel6: TPanel
        Left = 1
        Top = 1
        Width = 590
        Height = 19
        Align = alTop
        Caption = 
          'Contas a receber vencendo, vencidas e avencer no pr'#243'ximos 15 dia' +
          's'
        Color = clBlue
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 0
        ExplicitWidth = 537
      end
      object gridContasReceber: TcxGrid
        Left = 1
        Top = 20
        Width = 590
        Height = 346
        Align = alClient
        TabOrder = 1
        ExplicitWidth = 537
        object tableContasReceber: TcxGridDBTableView
          OnDblClick = GridPanel1DblClick
          OnCustomDrawCell = tableContasReceberCustomDrawCell
          DataController.DataSource = DSContasReceber
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.NoDataToDisplayInfoText = 'Sem registros'
          OptionsView.GroupByBox = False
          object tableContasRecebernome: TcxGridDBColumn
            Caption = 'Cliente'
            DataBinding.FieldName = 'nome'
            Width = 200
          end
          object tableContasReceberid: TcxGridDBColumn
            Caption = 'Pedido'
            DataBinding.FieldName = 'id'
          end
          object tableContasReceberdata_prevista: TcxGridDBColumn
            Caption = 'Data prevista'
            DataBinding.FieldName = 'data_prevista'
            Width = 80
          end
          object tableContasRecebervalor_pagar: TcxGridDBColumn
            Caption = 'Valor'
            DataBinding.FieldName = 'valor_pagar'
            Width = 75
          end
          object tableContasRecebersituacao: TcxGridDBColumn
            Caption = 'Situa'#231#227'o'
            DataBinding.FieldName = 'situacao'
            Width = 100
          end
        end
        object levelContasReceber: TcxGridLevel
          GridView = tableContasReceber
        end
      end
    end
    object Panel7: TPanel
      Left = 593
      Top = 369
      Width = 593
      Height = 367
      Align = alClient
      TabOrder = 3
      OnDblClick = GridPanel1DblClick
      ExplicitLeft = 540
      ExplicitWidth = 539
      object Label3: TLabel
        Left = 96
        Top = 106
        Width = 182
        Height = 65
        Caption = 'Receitas:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -48
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object Label4: TLabel
        Left = 72
        Top = 210
        Width = 206
        Height = 65
        Caption = 'Despesas:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -48
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object lblReceitas: TLabel
        Left = 296
        Top = 106
        Width = 281
        Height = 65
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'R$ 0,00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -48
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object lblDespesas: TLabel
        Left = 296
        Top = 210
        Width = 281
        Height = 65
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'R$ 0,00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clRed
        Font.Height = -48
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object Panel8: TPanel
        Left = 1
        Top = 1
        Width = 591
        Height = 19
        Align = alTop
        Caption = 'Fluxo de caixa do m'#234's'
        Color = clNavy
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 0
        ExplicitWidth = 537
      end
    end
  end
  object QEstoqueBaixo: TFDQuery
    Connection = DMPrincipal.ConPostgres
    SQL.Strings = (
      'select p.id, p.descricao, f.nome as forncedor,'
      '      p.qtd_estoque,'
      '      p.qtd_estoque_minimo'
      'from produtos p'
      'inner join fornecedores f on p.fornecedor_id = f.id'
      'inner join marcas m on p.marca_id = m.id'
      'where p.qtd_estoque <= p.qtd_estoque_minimo'
      '  and p.ativo = true'
      'order by p.descricao')
    Left = 84
    Top = 293
  end
  object DSEstoqueBaixo: TDataSource
    DataSet = QEstoqueBaixo
    Left = 172
    Top = 294
  end
  object QVendasDoDia: TFDQuery
    BeforeOpen = QVendasDoDiaBeforeOpen
    Connection = DMPrincipal.ConPostgres
    SQL.Strings = (
      'select coalesce(sum(valor_total), 0) total, count(id) qtd'
      'from pedidos'
      'where data_pedido =:pdata'
      '  and status_id <> 4')
    Left = 628
    Top = 277
    ParamData = <
      item
        Name = 'PDATA'
        DataType = ftDate
        ParamType = ptInput
        Value = 46369d
      end>
    object QVendasDoDiatotal: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'total'
      Origin = 'total'
      ReadOnly = True
      currency = True
      Precision = 64
      Size = 64
    end
    object QVendasDoDiaqtd: TLargeintField
      AutoGenerateValue = arDefault
      FieldName = 'qtd'
      Origin = 'qtd'
      ReadOnly = True
    end
  end
  object DSVendasDoDia: TDataSource
    DataSet = QVendasDoDia
    Left = 716
    Top = 278
  end
  object QContasReceber: TFDQuery
    Connection = DMPrincipal.ConPostgres
    SQL.Strings = (
      'SELECT c.nome, p.id, pp.data_prevista, pp.valor_pagar,'
      '    CASE'
      '        WHEN pp.valor_pago IS NOT NULL THEN '#39'Pago'#39
      '        WHEN pp.data_prevista > CURRENT_DATE THEN '#39'A vencer'#39
      
        '        WHEN pp.data_prevista = CURRENT_DATE THEN '#39'Vencendo hoje' +
        #39
      '        WHEN pp.data_prevista < CURRENT_DATE THEN '#39'Vencida'#39
      '    END AS situacao'
      'FROM pedidos p'
      'inner join clientes c on p.cliente_id = c.id'
      'inner join pedido_pagamento pp on p.id = pp.pedido_id'
      'inner join formas_pagamento fp on pp.pagamento_id = fp.id'
      'where solicitar_prazo = true'
      '  and pp.data_pagamento is null'
      '  and p.status_id <> 4'
      '  and pp.valor_pago is null'
      '  and data_prevista <= current_date + 15')
    Left = 140
    Top = 501
    object QContasRecebernome: TWideStringField
      FieldName = 'nome'
      Origin = 'nome'
      Size = 255
    end
    object QContasReceberid: TGuidField
      AutoGenerateValue = arDefault
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Size = 38
    end
    object QContasReceberdata_prevista: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'data_prevista'
      Origin = 'data_prevista'
    end
    object QContasRecebervalor_pagar: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'valor_pagar'
      Origin = 'valor_pagar'
      currency = True
      Precision = 12
      Size = 2
    end
    object QContasRecebersituacao: TWideMemoField
      AutoGenerateValue = arDefault
      FieldName = 'situacao'
      Origin = 'situacao'
      ReadOnly = True
      BlobType = ftWideMemo
    end
  end
  object DSContasReceber: TDataSource
    DataSet = QContasReceber
    Left = 228
    Top = 502
  end
  object QReceitas: TFDQuery
    Connection = DMPrincipal.ConPostgres
    SQL.Strings = (
      
        'SELECT '#39'Receitas'#39' descricao, coalesce(sum (pp.valor_pago), 0) va' +
        'lor'
      'FROM pedidos p'
      'inner join pedido_pagamento pp on p.id = pp.pedido_id'
      'where pp.valor_pago is not null'
      '  and pp.data_pagamento >= DATE_TRUNC('#39'month'#39', CURRENT_DATE)'
      
        '  and pp.data_pagamento < DATE_TRUNC('#39'month'#39', CURRENT_DATE) + IN' +
        'TERVAL '#39'1 month'#39)
    Left = 620
    Top = 445
    object QReceitasdescricao: TWideMemoField
      AutoGenerateValue = arDefault
      FieldName = 'descricao'
      Origin = 'descricao'
      ReadOnly = True
      BlobType = ftWideMemo
    end
    object QReceitasvalor: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'valor'
      Origin = 'valor'
      ReadOnly = True
      currency = True
      Precision = 64
      Size = 64
    end
  end
  object DSReceitas: TDataSource
    DataSet = QReceitas
    Left = 708
    Top = 446
  end
  object QDespesas: TFDQuery
    Connection = DMPrincipal.ConPostgres
    SQL.Strings = (
      'SELECT '#39'Despesas'#39' descricao, coalesce(sum(valor_total), 0) valor'
      'from entradas e'
      '  where e.data_entrada >= DATE_TRUNC('#39'month'#39', CURRENT_DATE)'
      
        '  and e.data_entrada < DATE_TRUNC('#39'month'#39', CURRENT_DATE) + INTER' +
        'VAL '#39'1 month'#39
      'union'
      'select '#39'Despesas'#39' descricao, coalesce(sum(dl.valor), 0) valor'
      'from despesas_lancamentos dl'
      '  where dl.data >= DATE_TRUNC('#39'month'#39', CURRENT_DATE)'
      
        '  and dl.data < DATE_TRUNC('#39'month'#39', CURRENT_DATE) + INTERVAL '#39'1 ' +
        'month'#39)
    Left = 612
    Top = 501
    object QDespesasdescricao: TWideMemoField
      AutoGenerateValue = arDefault
      FieldName = 'descricao'
      Origin = 'descricao'
      ReadOnly = True
      BlobType = ftWideMemo
    end
    object QDespesasvalor: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'valor'
      Origin = 'valor'
      ReadOnly = True
      currency = True
      Precision = 64
      Size = 64
    end
  end
  object DSDespesas: TDataSource
    DataSet = QDespesas
    Left = 700
    Top = 502
  end
end
