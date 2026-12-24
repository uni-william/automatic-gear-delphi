object FormPermissoes: TFormPermissoes
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Permiss'#245'es'
  ClientHeight = 441
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnShow = FormShow
  TextHeight = 15
  object Label1: TLabel
    Left = 24
    Top = 72
    Width = 54
    Height = 15
    Caption = 'Permiss'#227'o'
    FocusControl = DBEdit1
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 624
    Height = 57
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object BitBtn2: TBitBtn
      Left = 529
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
    object navPermissoes: TDBNavigator
      Left = 2
      Top = 2
      Width = 527
      Height = 53
      DataSource = dsPermissoes
      Align = alClient
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
    end
  end
  object DBEdit1: TDBEdit
    Left = 24
    Top = 93
    Width = 361
    Height = 23
    DataField = 'permissao'
    DataSource = dsPermissoes
    TabOrder = 1
  end
  object DBGrid1: TDBGrid
    Left = 24
    Top = 144
    Width = 361
    Height = 185
    DataSource = dsPermissoes
    ReadOnly = True
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'permissao'
        Visible = True
      end>
  end
  object tbPermissoes: TFDTable
    IndexFieldNames = 'id'
    Connection = DMPrincipal.ConPostgres
    ResourceOptions.AssignedValues = [rvEscapeExpand]
    TableName = 'permissoes'
    Left = 444
    Top = 240
    object tbPermissoesid: TIntegerField
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object tbPermissoespermissao: TWideStringField
      DisplayLabel = 'Permiss'#227'o'
      FieldName = 'permissao'
      Origin = 'permissao'
      Size = 120
    end
  end
  object dsPermissoes: TDataSource
    DataSet = tbPermissoes
    Left = 500
    Top = 240
  end
end
