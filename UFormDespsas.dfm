object FormDespsas: TFormDespsas
  Left = 0
  Top = 0
  Caption = 'Despsas'
  ClientHeight = 670
  ClientWidth = 963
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
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 963
    Height = 57
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object BitBtn1: TBitBtn
      Left = 868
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
    object btNovo: TBitBtn
      Left = 100
      Top = 2
      Width = 98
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
      OnClick = btNovoClick
    end
    object btSalvar: TBitBtn
      Left = 2
      Top = 2
      Width = 98
      Height = 53
      Align = alLeft
      Caption = '&Salvar'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ImageIndex = 1
      Images = DMPrincipal.ImageList
      ParentFont = False
      TabOrder = 2
      OnClick = btSalvarClick
    end
    object btExcluir: TBitBtn
      Left = 198
      Top = 2
      Width = 98
      Height = 53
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
      TabOrder = 3
      OnClick = btExcluirClick
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 57
    Width = 963
    Height = 64
    Align = alTop
    TabOrder = 1
    object Label1: TLabel
      Left = 16
      Top = 24
      Width = 51
      Height = 15
      Caption = 'Descri'#231#227'o'
    end
    object edtDescricao: TEdit
      Left = 77
      Top = 20
      Width = 796
      Height = 23
      CharCase = ecUpperCase
      TabOrder = 0
    end
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 121
    Width = 963
    Height = 512
    Align = alTop
    DataSource = dsDespesas
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'descricao'
        Visible = True
      end>
  end
  object insertSQL: TFDCommand
    Connection = DMPrincipal.ConPostgres
    CommandText.Strings = (
      'insert into despesas(descricao)'
      'values(:pdescricao)')
    ParamData = <
      item
        Name = 'PDESCRICAO'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 220
    Top = 318
  end
  object updaSQL: TFDCommand
    Connection = DMPrincipal.ConPostgres
    CommandText.Strings = (
      'update despesas'
      'set descricao =:pdescricao'
      'where id =:pid')
    ParamData = <
      item
        Name = 'PDESCRICAO'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 292
    Top = 318
  end
  object qDespesas: TFDQuery
    AfterScroll = qDespesasAfterScroll
    AfterRefresh = qDespesasAfterRefresh
    Connection = DMPrincipal.ConPostgres
    SQL.Strings = (
      'select *'
      'from despesas'
      'order by descricao')
    Left = 396
    Top = 342
    object qDespesasid: TIntegerField
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object qDespesasdescricao: TWideStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'descricao'
      Origin = 'descricao'
      Size = 100
    end
  end
  object dsDespesas: TDataSource
    DataSet = qDespesas
    Left = 452
    Top = 342
  end
  object deleteSQL: TFDCommand
    Connection = DMPrincipal.ConPostgres
    CommandText.Strings = (
      'delete from despesas'
      'where id =:pid')
    ParamData = <
      item
        Name = 'PID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 292
    Top = 262
  end
end
