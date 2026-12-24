object FormPerfis: TFormPerfis
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Perfis'
  ClientHeight = 347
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
    Width = 27
    Height = 15
    Caption = 'Perfil'
    FocusControl = DBEdit1
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 624
    Height = 57
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object BitBtn1: TBitBtn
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
    object navPerfis: TDBNavigator
      Left = 2
      Top = 2
      Width = 527
      Height = 53
      DataSource = dsPerfis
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
    DataField = 'perfil'
    DataSource = dsPerfis
    TabOrder = 1
  end
  object DBGrid1: TDBGrid
    Left = 24
    Top = 144
    Width = 361
    Height = 185
    DataSource = dsPerfis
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
        FieldName = 'perfil'
        Visible = True
      end>
  end
  object tbPerfis: TFDTable
    IndexFieldNames = 'id'
    Connection = DMPrincipal.ConPostgres
    ResourceOptions.AssignedValues = [rvEscapeExpand]
    TableName = 'perfis'
    Left = 444
    Top = 240
    object tbPerfisid: TIntegerField
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object tbPerfisperfil: TWideStringField
      DisplayLabel = 'Perfil'
      FieldName = 'perfil'
      Origin = 'perfil'
      FixedChar = True
      Size = 50
    end
  end
  object dsPerfis: TDataSource
    DataSet = tbPerfis
    Left = 500
    Top = 240
  end
end
