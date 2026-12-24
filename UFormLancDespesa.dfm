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
    ExplicitWidth = 624
    ExplicitHeight = 433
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
        ExplicitTop = 8
        ExplicitWidth = 616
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
          ExplicitLeft = 521
        end
      end
      object Panel1: TPanel
        Left = 0
        Top = 57
        Width = 989
        Height = 82
        Align = alTop
        TabOrder = 1
        ExplicitLeft = 2
        ExplicitTop = 61
        object Label1: TLabel
          Left = 43
          Top = 47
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
          Left = 278
          Top = 47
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
        object Label5: TLabel
          Left = 5
          Top = 17
          Width = 85
          Height = 17
          Caption = 'Tipo despesa:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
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
        ExplicitTop = 122
        ExplicitWidth = 1081
        ExplicitHeight = 592
        object table: TcxGridDBTableView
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
          end
          object tabledespesa: TcxGridDBColumn
            DataBinding.FieldName = 'despesa'
          end
          object tableobs: TcxGridDBColumn
            DataBinding.FieldName = 'obs'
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
      object Panel3: TPanel
        Left = 0
        Top = 0
        Width = 989
        Height = 58
        Align = alTop
        BorderStyle = bsSingle
        TabOrder = 0
        ExplicitTop = 8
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
          ExplicitLeft = 152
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
          ExplicitLeft = 506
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
          ExplicitLeft = 217
          ExplicitTop = 2
          ExplicitHeight = 53
        end
      end
    end
  end
  object QLancDespesas: TFDQuery
    BeforeOpen = QLancDespesasBeforeOpen
    Connection = DMPrincipal.ConPostgres
    SQL.Strings = (
      'select l.id, l.data, d.descricao despesa, l.obs'
      
        'from despesas_lancamentos l inner join despesas d on l.despesa_i' +
        'd = d.id'
      'where (l.data >= :pdataIni or :pdataIni is null)'
      '  and (l.data <= :pdataFim or :pdataFim is null)'
      '  and (l.despesa_id =:pdespesa_id or :pdespesa_id is null)')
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
  end
  object DSLancDespesas: TDataSource
    DataSet = QLancDespesas
    Left = 716
    Top = 366
  end
  object QPesqDespesa: TFDQuery
    Connection = DMPrincipal.ConPostgres
    SQL.Strings = (
      'select id, descricao'
      'from despesas'
      'order by descricao')
    Left = 516
    Top = 93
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
    Left = 564
    Top = 94
  end
end
