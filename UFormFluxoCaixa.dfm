object FormFluxoCaixa: TFormFluxoCaixa
  Left = 0
  Top = 0
  Caption = 'Fluxo de caixa'
  ClientHeight = 650
  ClientWidth = 1155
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
  object Label1: TLabel
    Left = 96
    Top = 544
    Width = 224
    Height = 25
    Caption = 'Saldo (Receita - Despesas):'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object lblSaldo: TLabel
    Left = 328
    Top = 544
    Width = 273
    Height = 25
    AutoSize = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 1155
    Height = 57
    Align = alTop
    BevelInner = bvLowered
    Caption = 'Fluxo de caixa'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clDarkblue
    Font.Height = -20
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object BitBtn1: TBitBtn
      Left = 1060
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
      TabOrder = 0
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 57
    Width = 1155
    Height = 57
    Align = alTop
    TabOrder = 1
    object Label11: TLabel
      Left = 11
      Top = 23
      Width = 33
      Height = 17
      Caption = 'In'#237'cio:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object Label12: TLabel
      Left = 267
      Top = 23
      Width = 23
      Height = 17
      Caption = 'Fim:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object dtInicio: TcxDateEdit
      Left = 56
      Top = 19
      ParentFont = False
      Properties.SaveTime = False
      Properties.ShowTime = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 0
      Width = 109
    end
    object dtFim: TcxDateEdit
      Left = 300
      Top = 19
      ParentFont = False
      Properties.SaveTime = False
      Properties.ShowTime = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 1
      Width = 109
    end
    object btnConsultarProdutos: TBitBtn
      Left = 497
      Top = 14
      Width = 93
      Height = 33
      Caption = '&Consultar'
      Default = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ImageIndex = 3
      Images = DMPrincipal.ImageList
      ParentFont = False
      TabOrder = 2
      OnClick = btnConsultarProdutosClick
    end
  end
  object Panel3: TPanel
    Left = 88
    Top = 120
    Width = 319
    Height = 402
    TabOrder = 2
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 317
      Height = 22
      Align = alTop
      Caption = 'Receitas recebidas de pedidos'
      Color = clGreen
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentBackground = False
      ParentFont = False
      TabOrder = 0
      ExplicitLeft = 88
      ExplicitTop = 8
      ExplicitWidth = 185
    end
    object gridReceitas: TcxGrid
      Left = 1
      Top = 23
      Width = 317
      Height = 378
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      ExplicitHeight = 322
      object tableReceitas: TcxGridDBTableView
        DataController.DataSource = DSPedidosRecebidos
        DataController.Summary.FooterSummaryItems = <
          item
            Kind = skSum
            Column = tableReceitasvalor_pago
          end>
        OptionsData.CancelOnExit = False
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.NoDataToDisplayInfoText = 'Sem registros para exibi'#231#227'o'
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.Indicator = True
        object tableReceitasdata_pagamento: TcxGridDBColumn
          DataBinding.FieldName = 'data_pagamento'
        end
        object tableReceitasvalor_pago: TcxGridDBColumn
          DataBinding.FieldName = 'valor_pago'
          Width = 175
        end
      end
      object levelReceitas: TcxGridLevel
        GridView = tableReceitas
      end
    end
  end
  object Panel5: TPanel
    Left = 426
    Top = 120
    Width = 319
    Height = 401
    TabOrder = 3
    object Panel6: TPanel
      Left = 1
      Top = 1
      Width = 317
      Height = 22
      Align = alTop
      Caption = 'Despesas de entradas de mercadorias'
      Color = clMaroon
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentBackground = False
      ParentFont = False
      TabOrder = 0
      ExplicitLeft = 9
    end
    object gridEntradas: TcxGrid
      Left = 1
      Top = 23
      Width = 317
      Height = 377
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      ExplicitHeight = 322
      object tableEntradas: TcxGridDBTableView
        DataController.DataSource = DSEnrtradas
        DataController.Summary.FooterSummaryItems = <
          item
            Kind = skSum
            Column = tableEntradasvalor
          end>
        OptionsData.CancelOnExit = False
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.NoDataToDisplayInfoText = 'Sem registros para exibi'#231#227'o'
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.Indicator = True
        object tableEntradasdata_entrada: TcxGridDBColumn
          DataBinding.FieldName = 'data_entrada'
        end
        object tableEntradasvalor: TcxGridDBColumn
          DataBinding.FieldName = 'valor'
          Width = 120
        end
      end
      object levelEntradas: TcxGridLevel
        GridView = tableEntradas
      end
    end
  end
  object Panel7: TPanel
    Left = 764
    Top = 120
    Width = 319
    Height = 400
    TabOrder = 4
    object Panel8: TPanel
      Left = 1
      Top = 1
      Width = 317
      Height = 22
      Align = alTop
      Caption = 'Outras despesas'
      Color = clRed
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentBackground = False
      ParentFont = False
      TabOrder = 0
      ExplicitLeft = 89
      ExplicitTop = 6
    end
    object gridDespesas: TcxGrid
      Left = 1
      Top = 23
      Width = 317
      Height = 376
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      ExplicitHeight = 314
      object tableDespesas: TcxGridDBTableView
        DataController.DataSource = DSDespesas
        DataController.Summary.FooterSummaryItems = <
          item
            Kind = skSum
            Column = tableDespesasvalor
          end>
        OptionsData.CancelOnExit = False
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.NoDataToDisplayInfoText = 'Sem registros para exibi'#231#227'o'
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.Indicator = True
        object tableDespesasdata: TcxGridDBColumn
          DataBinding.FieldName = 'data'
        end
        object tableDespesasvalor: TcxGridDBColumn
          DataBinding.FieldName = 'valor'
          Width = 120
        end
      end
      object levelDespesas: TcxGridLevel
        GridView = tableDespesas
      end
    end
  end
  object QPedidosRecebidos: TFDQuery
    BeforeOpen = QPedidosRecebidosBeforeOpen
    Connection = DMPrincipal.ConPostgres
    SQL.Strings = (
      'select pp.data_pagamento, sum(pp.valor_pago) valor_pago'
      'from pedidos p'
      'inner join pedido_pagamento pp on p.id = pp.pedido_id'
      'inner join formas_pagamento fp on pp.pagamento_id = fp.id'
      'where (pp.data_pagamento >=:pdtini or :pdtini is null)'
      '  and (pp.data_pagamento <=:pdtfim or :pdtfim is null)'
      'group by  pp.data_pagamento'
      'order by pp.data_pagamento')
    Left = 60
    Top = 173
    ParamData = <
      item
        Name = 'PDTINI'
        DataType = ftDate
        ParamType = ptInput
        Value = 46366d
      end
      item
        Name = 'PDTFIM'
        DataType = ftDate
        ParamType = ptInput
        Value = 46380d
      end>
    object QPedidosRecebidosdata_pagamento: TDateField
      DisplayLabel = 'Data'
      FieldName = 'data_pagamento'
      Origin = 'data_pagamento'
    end
    object QPedidosRecebidosvalor_pago: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor'
      FieldName = 'valor_pago'
      Origin = 'valor_pago'
      ReadOnly = True
      currency = True
      Precision = 64
      Size = 64
    end
  end
  object DSPedidosRecebidos: TDataSource
    DataSet = QPedidosRecebidos
    Left = 140
    Top = 174
  end
  object QEntradas: TFDQuery
    BeforeOpen = QEntradasBeforeOpen
    Connection = DMPrincipal.ConPostgres
    SQL.Strings = (
      'SELECT e.data_entrada, coalesce(sum(valor_total), 0) valor'
      'from entradas e'
      'where (e.data_entrada >=:pdtini or :pdtini is null)'
      '  and (e.data_entrada <=:pdtfim or :pdtfim is null)'
      'group by e.data_entrada')
    Left = 492
    Top = 285
    ParamData = <
      item
        Name = 'PDTINI'
        DataType = ftDate
        ParamType = ptInput
        Value = 46366d
      end
      item
        Name = 'PDTFIM'
        DataType = ftDate
        ParamType = ptInput
        Value = 46380d
      end>
    object QEntradasdata_entrada: TDateField
      DisplayLabel = 'Data'
      FieldName = 'data_entrada'
      Origin = 'data_entrada'
    end
    object QEntradasvalor: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor'
      FieldName = 'valor'
      Origin = 'valor'
      ReadOnly = True
      currency = True
      Precision = 64
      Size = 64
    end
  end
  object DSEnrtradas: TDataSource
    DataSet = QEntradas
    Left = 596
    Top = 286
  end
  object QDespesas: TFDQuery
    BeforeOpen = QDespesasBeforeOpen
    Connection = DMPrincipal.ConPostgres
    SQL.Strings = (
      'SELECT e.data, coalesce(sum(e.valor), 0) valor'
      'from despesas_lancamentos e'
      'where (e.data >=:pdtini or :pdtini is null)'
      '  and (e.data <=:pdtfim or :pdtfim is null)'
      'group by e.data')
    Left = 860
    Top = 213
    ParamData = <
      item
        Name = 'PDTINI'
        DataType = ftDate
        ParamType = ptInput
        Value = 46366d
      end
      item
        Name = 'PDTFIM'
        DataType = ftDate
        ParamType = ptInput
        Value = 46380d
      end>
    object QDespesasdata: TDateField
      DisplayLabel = 'Data'
      FieldName = 'data'
      Origin = 'data'
    end
    object QDespesasvalor: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Valor'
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
    Left = 964
    Top = 214
  end
end
