object FormLancDespesa: TFormLancDespesa
  Left = 0
  Top = 0
  Caption = 'Lan'#231'amento de despesa'
  ClientHeight = 593
  ClientWidth = 997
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
    Width = 997
    Height = 593
    ActivePage = tsPesq
    Align = alClient
    TabOrder = 0
    object tsPesq: TTabSheet
      Caption = 'Listagem'
      object Panel2: TPanel
        Left = 0
        Top = 0
        Width = 989
        Height = 57
        Align = alTop
        BevelInner = bvLowered
        TabOrder = 0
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
          Left = 894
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
        Width = 989
        Height = 82
        Align = alTop
        TabOrder = 1
        object Label1: TLabel
          Left = 43
          Top = 47
          Width = 40
          Height = 21
          Caption = 'In'#237'cio:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
        end
        object Label3: TLabel
          Left = 278
          Top = 47
          Width = 29
          Height = 21
          Caption = 'Fim:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
        end
        object Label5: TLabel
          Left = 5
          Top = 17
          Width = 82
          Height = 17
          Caption = 'Tipo despesa:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
        end
        object dtInicio: TcxDateEdit
          Left = 96
          Top = 46
          Properties.SaveTime = False
          Properties.ShowTime = False
          TabOrder = 0
          Width = 109
        end
        object dtFim: TcxDateEdit
          Left = 324
          Top = 46
          Properties.SaveTime = False
          Properties.ShowTime = False
          TabOrder = 1
          Width = 109
        end
        object cbPesqDespesa: TcxLookupComboBox
          Left = 96
          Top = 14
          Properties.KeyFieldNames = 'id'
          Properties.ListColumns = <
            item
              FieldName = 'descricao'
            end>
          Properties.ListSource = DSPesqDespesa
          Properties.ReadOnly = False
          TabOrder = 2
          Width = 337
        end
      end
      object grid: TcxGrid
        Left = 0
        Top = 139
        Width = 989
        Height = 424
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        object table: TcxGridDBTableView
          OnDblClick = tableDblClick
          DataController.DataSource = DSLancDespesas
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object tableid: TcxGridDBColumn
            DataBinding.FieldName = 'id'
          end
          object tabledata: TcxGridDBColumn
            DataBinding.FieldName = 'data'
            Width = 83
          end
          object tabledespesa: TcxGridDBColumn
            DataBinding.FieldName = 'despesa'
            Width = 300
          end
          object tableobs: TcxGridDBColumn
            DataBinding.FieldName = 'obs'
            Width = 400
          end
          object tablevalor: TcxGridDBColumn
            DataBinding.FieldName = 'valor'
          end
        end
        object level: TcxGridLevel
          GridView = table
        end
      end
    end
    object tsCad: TTabSheet
      Caption = 'Lan'#231'amento'
      ImageIndex = 1
      object Label2: TLabel
        Left = 10
        Top = 98
        Width = 82
        Height = 17
        Caption = 'Tipo despesa:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object Label4: TLabel
        Left = 539
        Top = 98
        Width = 30
        Height = 17
        Caption = 'Data:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object Label6: TLabel
        Left = 59
        Top = 163
        Width = 33
        Height = 17
        Caption = 'Valor:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object Label7: TLabel
        Left = 19
        Top = 219
        Width = 73
        Height = 17
        Caption = 'Observa'#231#227'o:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object Panel3: TPanel
        Left = 0
        Top = 0
        Width = 989
        Height = 58
        Align = alTop
        BorderStyle = bsSingle
        TabOrder = 0
        object BitBtn3: TBitBtn
          Left = 886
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
          Width = 98
          Height = 52
          Align = alLeft
          Caption = '&Salvar'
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
          ImageIndex = 7
          Images = DMPrincipal.ImageList
          ParentFont = False
          TabOrder = 2
          OnClick = btNovoClick
        end
        object btVoltar: TBitBtn
          Left = 290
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
        object btExcluir: TBitBtn
          Left = 197
          Top = 1
          Width = 93
          Height = 52
          Align = alLeft
          Caption = '&Excluir'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ImageIndex = 2
          Images = DMPrincipal.ImageList
          ParentFont = False
          TabOrder = 4
          OnClick = btExcluirClick
        end
      end
      object cbDespesa: TDBLookupComboBox
        Left = 104
        Top = 94
        Width = 345
        Height = 25
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        KeyField = 'id'
        ListField = 'descricao'
        ListSource = DSDespesas
        ParentFont = False
        TabOrder = 1
      end
      object dtData: TcxDateEdit
        Left = 584
        Top = 94
        ParentFont = False
        Properties.SaveTime = False
        Properties.ShowTime = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Segoe UI'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 2
        Width = 109
      end
      object edtValor: TcxCurrencyEdit
        Left = 104
        Top = 159
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Segoe UI'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 3
        Width = 121
      end
      object mmObs: TcxMemo
        Left = 101
        Top = 219
        ParentFont = False
        Properties.CharCase = ecUpperCase
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -13
        Style.Font.Name = 'Segoe UI'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 4
        Height = 126
        Width = 348
      end
    end
  end
  object QLancDespesas: TFDQuery
    BeforeOpen = QLancDespesasBeforeOpen
    Connection = DMPrincipal.ConPostgres
    SQL.Strings = (
      
        'select l.id, l.data, l.despesa_id, d.descricao despesa, l.valor,' +
        ' l.obs'
      
        'from despesas_lancamentos l inner join despesas d on l.despesa_i' +
        'd = d.id'
      'where (l.data >= :pdataIni or :pdataIni is null)'
      '  and (l.data <= :pdataFim or :pdataFim is null)'
      '  and (l.despesa_id =:pdespesa_id or :pdespesa_id is null)')
    Left = 740
    Top = 205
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
      end
      item
        Name = 'PDESPESA_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object QLancDespesasid: TGuidField
      DisplayLabel = 'ID'
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Size = 38
    end
    object QLancDespesasdata: TDateField
      DisplayLabel = 'Data'
      FieldName = 'data'
      Origin = 'data'
    end
    object QLancDespesasdespesa: TWideStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Despesa'
      FieldName = 'despesa'
      Origin = 'despesa'
      Size = 100
    end
    object QLancDespesasobs: TWideStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'obs'
      Origin = 'obs'
      Size = 255
    end
    object QLancDespesasvalor: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'valor'
      Origin = 'valor'
      currency = True
      Precision = 12
      Size = 2
    end
    object QLancDespesasdespesa_id: TIntegerField
      FieldName = 'despesa_id'
      Origin = 'despesa_id'
    end
  end
  object DSLancDespesas: TDataSource
    DataSet = QLancDespesas
    Left = 836
    Top = 205
  end
  object QPesqDespesa: TFDQuery
    Connection = DMPrincipal.ConPostgres
    SQL.Strings = (
      'select id, descricao'
      'from despesas'
      'order by descricao')
    Left = 508
    Top = 165
    object QPesqDespesaid: TIntegerField
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object QPesqDespesadescricao: TWideStringField
      DisplayLabel = 'Despesa'
      FieldName = 'descricao'
      Origin = 'descricao'
      Size = 100
    end
  end
  object DSPesqDespesa: TDataSource
    DataSet = QPesqDespesa
    Left = 556
    Top = 165
  end
  object QDespesas: TFDQuery
    Connection = DMPrincipal.ConPostgres
    SQL.Strings = (
      'select id, descricao'
      'from despesas'
      'order by descricao')
    Left = 500
    Top = 205
    object IntegerField1: TIntegerField
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object WideStringField1: TWideStringField
      DisplayLabel = 'Despesa'
      FieldName = 'descricao'
      Origin = 'descricao'
      Size = 100
    end
  end
  object DSDespesas: TDataSource
    DataSet = QDespesas
    Left = 580
    Top = 206
  end
  object insertSQL: TFDCommand
    Connection = DMPrincipal.ConPostgres
    CommandText.Strings = (
      'insert into despesas_lancamentos'
      '(id, despesa_id, data, valor, obs, user_id)'
      'values'
      '(:pid, :pdespesa_id, :pdata, :pvalor, :pobs, :puser_id)')
    ParamData = <
      item
        Name = 'PID'
        DataType = ftGuid
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PDESPESA_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PDATA'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PVALOR'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'POBS'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PUSER_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 532
    Top = 389
  end
  object updateSQL: TFDCommand
    Connection = DMPrincipal.ConPostgres
    CommandText.Strings = (
      'update despesas_lancamentos'
      'set despesa_id =:pdespesa_id, '
      '    data =:pdata,'
      '    valor =:pvalor, '
      '    obs =:pobs,'
      '    user_id =:puser_id'
      'where id =:pid')
    ParamData = <
      item
        Name = 'PDESPESA_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PDATA'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PVALOR'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'POBS'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PUSER_ID'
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
    Left = 636
    Top = 389
  end
  object deleteSQL: TFDCommand
    Connection = DMPrincipal.ConPostgres
    CommandText.Strings = (
      'delete from despesas_lancamentos'
      'where id =:pid')
    ParamData = <
      item
        Name = 'PID'
        DataType = ftGuid
        ParamType = ptInput
        Value = Null
      end>
    Left = 756
    Top = 389
  end
end
