object FormUsuarios: TFormUsuarios
  Left = 0
  Top = 0
  Caption = 'Usu'#225'rios'
  ClientHeight = 611
  ClientWidth = 894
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
    Width = 894
    Height = 611
    ActivePage = tsCadastro
    Align = alClient
    TabOrder = 0
    object tsListagem: TTabSheet
      Caption = 'Listagem'
      object Panel2: TPanel
        Left = 0
        Top = 0
        Width = 886
        Height = 57
        Align = alTop
        BevelInner = bvLowered
        TabOrder = 0
        object BitBtn1: TBitBtn
          Left = 791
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
          TabOrder = 1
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
          TabOrder = 2
          OnClick = btnNovoClick
        end
      end
      object Panel3: TPanel
        Left = 0
        Top = 57
        Width = 886
        Height = 64
        Align = alTop
        TabOrder = 1
        object Label1: TLabel
          Left = 15
          Top = 4
          Width = 33
          Height = 15
          Caption = 'Nome'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
        end
        object edtFiltro: TEdit
          Left = 15
          Top = 25
          Width = 450
          Height = 23
          TabOrder = 0
        end
      end
      object gridUsuarios: TcxGrid
        Left = 0
        Top = 121
        Width = 886
        Height = 384
        Align = alTop
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        object tableUsuarios: TcxGridDBTableView
          OnDblClick = tableUsuariosDblClick
          DataController.DataSource = DSUsuarios
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.NoDataToDisplayInfoText = 'Sem registros'
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object tableUsuariosnome: TcxGridDBColumn
            Caption = 'Nome'
            DataBinding.FieldName = 'nome'
            PropertiesClassName = 'TcxLabelProperties'
            Width = 278
          end
          object tableUsuarioscpf: TcxGridDBColumn
            Caption = 'CPF'
            DataBinding.FieldName = 'cpf'
            PropertiesClassName = 'TcxLabelProperties'
          end
          object tableUsuariosemail: TcxGridDBColumn
            Caption = 'E-mail'
            DataBinding.FieldName = 'email'
            PropertiesClassName = 'TcxLabelProperties'
            Width = 338
          end
          object tableUsuariosativo: TcxGridDBColumn
            Caption = 'Ativo'
            DataBinding.FieldName = 'ativo'
            PropertiesClassName = 'TcxCheckBoxProperties'
          end
        end
        object levelUsuarios: TcxGridLevel
          GridView = tableUsuarios
        end
      end
    end
    object tsCadastro: TTabSheet
      Caption = 'Cadastro'
      ImageIndex = 1
      object Label2: TLabel
        Left = 32
        Top = 96
        Width = 43
        Height = 21
        Caption = 'Nome'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object Label3: TLabel
        Left = 32
        Top = 160
        Width = 27
        Height = 21
        Caption = 'CPF'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object Label4: TLabel
        Left = 32
        Top = 232
        Width = 44
        Height = 21
        Caption = 'E-mail'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object Panel1: TPanel
        Left = 0
        Top = 0
        Width = 886
        Height = 57
        Align = alTop
        BevelInner = bvLowered
        TabOrder = 0
        object Bevel1: TBevel
          Left = 198
          Top = 2
          Width = 2
          Height = 53
          Align = alLeft
          Shape = bsLeftLine
        end
        object Bevel2: TBevel
          Left = 326
          Top = 2
          Width = 2
          Height = 53
          Align = alLeft
          Shape = bsLeftLine
          ExplicitLeft = 329
        end
        object BitBtn2: TBitBtn
          Left = 791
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
        object btSalvar: TBitBtn
          Left = 2
          Top = 2
          Width = 98
          Height = 53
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
          TabOrder = 2
          OnClick = btNovoClick
        end
        object btVoltar: TBitBtn
          Left = 328
          Top = 2
          Width = 98
          Height = 53
          Align = alLeft
          Caption = '&Voltar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ImageIndex = 5
          Images = DMPrincipal.ImageList
          ParentFont = False
          TabOrder = 3
          OnClick = btVoltarClick
        end
        object btResetSenha: TBitBtn
          Left = 200
          Top = 2
          Width = 126
          Height = 53
          Align = alLeft
          Caption = 'Resetar Senha'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          Glyph.Data = {
            36040000424D3604000000000000360000002800000010000000100000000100
            2000000000000004000000000000000000000000000000000000000000000000
            00000000000100000002000000080000000C0000000F0000000F0000000D0000
            0007000000040000000700000007000000020000000000000000000000000000
            0001000000050204031C102F2291184A34D31E5C41FF1E5B40FF184732D2112F
            227D0000000E14382995072C1B95000000090000000100000000000000010000
            00080A1C145722674CE723966DFF23B481FF24CA92FF39CF9DFF37886AFF0C21
            185D06100C392A7B5CFB146744FB020C08370000000400000000000000060D25
            1C652E8867FF28B586FF3BDAA8FF59E0B7FF6FE5C2FF5FC6A6FF1F533FBF0000
            00161E523DBF27B786FF1EB07DFF0C3E28BF0000000C00000001040A08223080
            62F62BBA8BFF42DDADFF65CEADFF53AB8EFF3A8B6EFF2F7D60FA07120D360E24
            1B5D2F9671FF28D59EFF28D59EFF1D805AFF051B125C00000005194434903CAC
            88FF2DDAA5FF5ECFAEFF45987CF914362A750409072002050415010302162B73
            57E12ACC98FF29D8A1FF2AD7A0FF26C592FF145438E00001010F2A7258D438C7
            9BFF30DDA9FF5CB699FF194133810000000700000001000000061941328460B8
            9CFF83ECCFFF2BDAA5FF34DBA8FF88EDD0FF479D7FFF0B2A1C77358C6DF250DF
            B6FF61E8C2FF3F9475FF040A081E00000002000000000205040F36896CF4378F
            70FF419A7BFF30DCA8FF38D7A7FF358A6BFF34886AFF317E61EF3B997AFA98ED
            D8FF8DF1D8FF398E6DFF040B0820000000010000000000000002000000070205
            04193F9675FF43E2B3FF4DDAB1FF1D6749F20000000F0000000734856AD398E1
            CFFF9AF4DEFF57A98BFF11382681000000060000000100000001000000051237
            287659B092FF8BF1D7FF6ECEB2FF1E6047D400000006000000002359478A81CF
            BAFFB4F9EAFF82D3BCFF3A8767FB0E352383030C0823030C08230E3222753D8E
            6EF984DFC7FFAAF6E5FF6FB8A0FF1642328C0000000300000000050D0A1855B2
            95F5A5E5D5FFBCFAEDFF94E5D0FF56A386FF2D7B59FF2D7B59FF54A386FF85D4
            BDFFB5F8EAFF9ADAC9FF419477F5030A0719000000010000000000000002173A
            2F5669C6AAFFAAE7D9FFCBFDF3FFC1FBEFFFBAF9ECFFB8F9EBFFBEFBEEFFC7FC
            F2FFA6E5D5FF5CB096FF12302657000000020000000000000000000000000000
            0002122E264453AB90E38AD7C2FFB2EADDFFCEF9F1FFCEF9F1FFB1EADCFF87D4
            BFFF50A78CE40F29204400000002000000000000000000000000000000000000
            0000000000010409070F255D4C813A9076C849B896FC49B795FC399075C8255B
            4A82030907100000000100000000000000000000000000000000000000000000
            0000000000000000000000000001000000020000000200000002000000020000
            0001000000000000000000000000000000000000000000000000}
          ParentFont = False
          TabOrder = 4
          OnClick = btResetSenhaClick
        end
      end
      object edtNome: TEdit
        Left = 32
        Top = 120
        Width = 489
        Height = 29
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
      end
      object edtCpf: TMaskEdit
        Left = 32
        Top = 184
        Width = 168
        Height = 29
        EditMask = '999.999.999-99;0;_'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = []
        MaxLength = 14
        ParentFont = False
        TabOrder = 2
        Text = ''
      end
      object edtEmail: TEdit
        Left = 32
        Top = 258
        Width = 489
        Height = 29
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 3
      end
      object chkAtivo: TCheckBox
        Left = 32
        Top = 312
        Width = 97
        Height = 17
        Caption = 'Ativo'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 4
      end
      object chkTrocarSenha: TCheckBox
        Left = 32
        Top = 344
        Width = 129
        Height = 17
        Caption = 'Trocar Senha'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 5
      end
    end
  end
  object QUsuarios: TFDQuery
    BeforeOpen = QUsuariosBeforeOpen
    Connection = DMPrincipal.ConPostgres
    SQL.Strings = (
      'select *'
      'from usuarios'
      'where nome like :pnome or :pnome is null'
      'order by nome'
      '')
    Left = 524
    Top = 383
    ParamData = <
      item
        Name = 'PNOME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    object QUsuariosid: TIntegerField
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object QUsuariosnome: TWideStringField
      FieldName = 'nome'
      Origin = 'nome'
      Size = 100
    end
    object QUsuariosemail: TWideStringField
      FieldName = 'email'
      Origin = 'email'
      Size = 100
    end
    object QUsuariossenha: TWideStringField
      FieldName = 'senha'
      Origin = 'senha'
      Size = 50
    end
    object QUsuariosativo: TBooleanField
      FieldName = 'ativo'
      Origin = 'ativo'
    end
    object QUsuariostrocar_senha: TBooleanField
      FieldName = 'trocar_senha'
      Origin = 'trocar_senha'
    end
    object QUsuarioscpf: TWideStringField
      FieldName = 'cpf'
      Origin = 'cpf'
      EditMask = '999.999.999-99;0;_'
    end
  end
  object DSUsuarios: TDataSource
    AutoEdit = False
    DataSet = QUsuarios
    Left = 596
    Top = 383
  end
  object insertSQL: TFDCommand
    Connection = DMPrincipal.ConPostgres
    CommandText.Strings = (
      'insert into usuarios'
      '(nome, email, senha, ativo, trocar_senha, cpf)'
      'values(:pnome, :pemail, :psenha, true, true, :pcpf)')
    ParamData = <
      item
        Name = 'PNOME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PEMAIL'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PSENHA'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PCPF'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 292
    Top = 438
  end
  object updaSQL: TFDCommand
    Connection = DMPrincipal.ConPostgres
    CommandText.Strings = (
      'update usuarios'
      'set nome =:pnome,'
      '    cpf =:pcpf,'
      '    email =:pemail,'
      '    ativo =:pativo,'
      '    trocar_senha =:ptrocar_senha'
      'where id =:pid')
    ParamData = <
      item
        Name = 'PNOME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PCPF'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PEMAIL'
        DataType = ftString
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
        Name = 'PTROCAR_SENHA'
        DataType = ftBoolean
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 364
    Top = 438
  end
  object updateSenha: TFDCommand
    Connection = DMPrincipal.ConPostgres
    CommandText.Strings = (
      'update usuarios'
      'set senha =:psenha,'
      '    trocar_senha =:ptrocar_senha'
      'where id =:pid')
    ParamData = <
      item
        Name = 'PSENHA'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PTROCAR_SENHA'
        DataType = ftBoolean
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 452
    Top = 446
  end
end
