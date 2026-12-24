object FormEmpresa: TFormEmpresa
  Left = 0
  Top = 0
  Caption = 'Empresa'
  ClientHeight = 484
  ClientWidth = 1095
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  FormStyle = fsMDIChild
  Visible = True
  OnActivate = FormActivate
  OnClose = FormClose
  OnDestroy = FormDestroy
  OnShow = FormShow
  TextHeight = 15
  object Label1: TLabel
    Left = 64
    Top = 72
    Width = 36
    Height = 21
    Caption = 'CNPJ'
    FocusControl = DBEdit1
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object Label2: TLabel
    Left = 64
    Top = 136
    Width = 87
    Height = 21
    Caption = 'Raz'#227'o Social'
    FocusControl = DBEdit2
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object Label3: TLabel
    Left = 384
    Top = 136
    Width = 94
    Height = 21
    Caption = 'Nme Fantasia'
    FocusControl = DBEdit3
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object Label4: TLabel
    Left = 64
    Top = 200
    Width = 64
    Height = 21
    Caption = 'Endere'#231'o'
    FocusControl = DBEdit4
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object Label5: TLabel
    Left = 432
    Top = 200
    Width = 58
    Height = 21
    Caption = 'N'#250'mero'
    FocusControl = DBEdit5
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object Label6: TLabel
    Left = 502
    Top = 200
    Width = 42
    Height = 21
    Caption = 'Bairro'
    FocusControl = DBEdit6
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object Label7: TLabel
    Left = 720
    Top = 200
    Width = 27
    Height = 21
    Caption = 'CEP'
    FocusControl = DBEdit7
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object Label8: TLabel
    Left = 64
    Top = 264
    Width = 48
    Height = 21
    Caption = 'Cidade'
    FocusControl = DBEdit8
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object Label9: TLabel
    Left = 328
    Top = 264
    Width = 19
    Height = 21
    Caption = 'UF'
    FocusControl = DBEdit9
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object Label10: TLabel
    Left = 64
    Top = 328
    Width = 55
    Height = 21
    Caption = 'Contato'
    FocusControl = DBEdit10
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object Label11: TLabel
    Left = 64
    Top = 392
    Width = 44
    Height = 21
    Caption = 'E-mail'
    FocusControl = DBEdit11
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object DBEdit1: TDBEdit
    Left = 64
    Top = 96
    Width = 185
    Height = 29
    DataField = 'cnpj'
    DataSource = dsEmpresa
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
  end
  object DBEdit2: TDBEdit
    Left = 64
    Top = 160
    Width = 300
    Height = 29
    DataField = 'razao_social'
    DataSource = dsEmpresa
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
  end
  object DBEdit3: TDBEdit
    Left = 384
    Top = 160
    Width = 300
    Height = 29
    DataField = 'nome_fantasia'
    DataSource = dsEmpresa
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
  end
  object DBEdit4: TDBEdit
    Left = 64
    Top = 224
    Width = 350
    Height = 29
    DataField = 'logradouro'
    DataSource = dsEmpresa
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
  end
  object DBEdit5: TDBEdit
    Left = 432
    Top = 224
    Width = 50
    Height = 29
    DataField = 'numero'
    DataSource = dsEmpresa
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 4
  end
  object DBEdit6: TDBEdit
    Left = 502
    Top = 224
    Width = 200
    Height = 29
    DataField = 'bairro'
    DataSource = dsEmpresa
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 5
  end
  object DBEdit7: TDBEdit
    Left = 720
    Top = 224
    Width = 121
    Height = 29
    DataField = 'cep'
    DataSource = dsEmpresa
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 6
  end
  object DBEdit8: TDBEdit
    Left = 64
    Top = 288
    Width = 233
    Height = 29
    DataField = 'cidade'
    DataSource = dsEmpresa
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 7
  end
  object DBEdit9: TDBEdit
    Left = 328
    Top = 288
    Width = 36
    Height = 29
    DataField = 'estado'
    DataSource = dsEmpresa
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 8
  end
  object DBEdit10: TDBEdit
    Left = 64
    Top = 352
    Width = 130
    Height = 29
    DataField = 'telefone'
    DataSource = dsEmpresa
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 9
  end
  object DBEdit11: TDBEdit
    Left = 64
    Top = 424
    Width = 418
    Height = 29
    DataField = 'email'
    DataSource = dsEmpresa
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 10
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 1095
    Height = 57
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 11
    ExplicitWidth = 993
    object BitBtn1: TBitBtn
      Left = 1000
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
      ExplicitLeft = 898
    end
    object DBNavigator1: TDBNavigator
      Left = 2
      Top = 2
      Width = 998
      Height = 53
      DataSource = dsEmpresa
      VisibleButtons = [nbPost, nbCancel]
      Align = alClient
      TabOrder = 1
      ExplicitLeft = 328
      ExplicitTop = 11
      ExplicitWidth = 250
      ExplicitHeight = 33
    end
  end
  object tbEmpresa: TFDTable
    IndexFieldNames = 'id'
    Connection = DMPrincipal.ConPostgres
    ResourceOptions.AssignedValues = [rvEscapeExpand]
    TableName = 'empresa'
    Left = 768
    Top = 376
    object tbEmpresaid: TIntegerField
      FieldName = 'id'
      Origin = 'id'
    end
    object tbEmpresacnpj: TWideStringField
      FieldName = 'cnpj'
      Origin = 'cnpj'
      EditMask = '99999999/9999-99;1;_'
      Size = 25
    end
    object tbEmpresarazao_social: TWideStringField
      FieldName = 'razao_social'
      Origin = 'razao_social'
      Size = 100
    end
    object tbEmpresanome_fantasia: TWideStringField
      FieldName = 'nome_fantasia'
      Origin = 'nome_fantasia'
      Size = 100
    end
    object tbEmpresalogradouro: TWideStringField
      FieldName = 'logradouro'
      Origin = 'logradouro'
      Size = 100
    end
    object tbEmpresanumero: TWideStringField
      FieldName = 'numero'
      Origin = 'numero'
    end
    object tbEmpresabairro: TWideStringField
      FieldName = 'bairro'
      Origin = 'bairro'
      Size = 80
    end
    object tbEmpresacep: TWideStringField
      FieldName = 'cep'
      Origin = 'cep'
      EditMask = '99999-999;1;_'
    end
    object tbEmpresacidade: TWideStringField
      FieldName = 'cidade'
      Origin = 'cidade'
      Size = 50
    end
    object tbEmpresaestado: TWideStringField
      FieldName = 'estado'
      Origin = 'estado'
      Size = 2
    end
    object tbEmpresatelefone: TWideStringField
      FieldName = 'telefone'
      Origin = 'telefone'
      EditMask = '!\(99\)0000-0000;1;_'
    end
    object tbEmpresaemail: TWideStringField
      FieldName = 'email'
      Origin = 'email'
      Size = 50
    end
  end
  object dsEmpresa: TDataSource
    DataSet = tbEmpresa
    Left = 808
    Top = 376
  end
end
