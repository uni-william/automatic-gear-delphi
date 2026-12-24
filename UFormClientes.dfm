object FormClientes: TFormClientes
  Left = 0
  Top = 0
  BorderStyle = bsSingle
  Caption = 'Clientes'
  ClientHeight = 763
  ClientWidth = 1001
  Color = clBtnFace
  CustomTitleBar.Enabled = True
  CustomTitleBar.Height = 31
  CustomTitleBar.BackgroundColor = 3310387
  CustomTitleBar.ForegroundColor = clWhite
  CustomTitleBar.InactiveBackgroundColor = clWhite
  CustomTitleBar.InactiveForegroundColor = 10066329
  CustomTitleBar.ButtonForegroundColor = clWhite
  CustomTitleBar.ButtonBackgroundColor = 3310387
  CustomTitleBar.ButtonHoverForegroundColor = clWhite
  CustomTitleBar.ButtonHoverBackgroundColor = 4104766
  CustomTitleBar.ButtonPressedForegroundColor = 65793
  CustomTitleBar.ButtonPressedBackgroundColor = 6275423
  CustomTitleBar.ButtonInactiveForegroundColor = 10066329
  CustomTitleBar.ButtonInactiveBackgroundColor = clWhite
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  FormStyle = fsMDIChild
  GlassFrame.Enabled = True
  GlassFrame.Top = 31
  Position = poScreenCenter
  Visible = True
  WindowState = wsMaximized
  StyleElements = [seFont, seClient]
  OnActivate = FormActivate
  OnClose = FormClose
  OnDestroy = FormDestroy
  OnShow = FormShow
  TextHeight = 15
  object pcPrincipal: TPageControl
    Left = 0
    Top = 0
    Width = 1001
    Height = 763
    ActivePage = tsListagem
    Align = alClient
    Style = tsFlatButtons
    TabOrder = 0
    object tsListagem: TTabSheet
      Caption = 'Listagem'
      object Panel1: TPanel
        Left = 0
        Top = 57
        Width = 993
        Height = 104
        Align = alTop
        BorderStyle = bsSingle
        TabOrder = 0
        object Label1: TLabel
          Left = 10
          Top = 69
          Width = 29
          Height = 15
          Caption = 'Filtro'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object rgFiltro: TRadioGroup
          Left = 3
          Top = 11
          Width = 214
          Height = 41
          Caption = 'Pesquisar por'
          Columns = 2
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ItemIndex = 0
          Items.Strings = (
            'CPF/CNPJ'
            'Nome')
          ParentFont = False
          TabOrder = 0
        end
        object edtFiltro: TEdit
          Left = 47
          Top = 65
          Width = 329
          Height = 23
          CharCase = ecUpperCase
          TabOrder = 1
        end
        object chAtivos: TCheckBox
          Left = 232
          Top = 27
          Width = 153
          Height = 17
          Caption = 'Somente clientes ativos'
          Checked = True
          State = cbChecked
          TabOrder = 2
        end
      end
      object cxGrid1: TcxGrid
        Left = 0
        Top = 161
        Width = 993
        Height = 569
        Align = alClient
        TabOrder = 1
        object cxGrid1DBTableView1: TcxGridDBTableView
          OnDblClick = cxGrid1DBTableView1DblClick
          DataController.DataSource = DSClientes
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.GroupByBox = False
          object cxGrid1DBTableView1ativo: TcxGridDBColumn
            Caption = 'Ativo'
            DataBinding.FieldName = 'ativo'
            PropertiesClassName = 'TcxCheckBoxProperties'
            Width = 40
          end
          object cxGrid1DBTableView1documento: TcxGridDBColumn
            Caption = 'CPF/CNPJ'
            DataBinding.FieldName = 'documento'
            Width = 132
          end
          object cxGrid1DBTableView1nome: TcxGridDBColumn
            Caption = 'Nome'
            DataBinding.FieldName = 'nome'
            Width = 500
          end
          object cxGrid1DBTableView1logradouro: TcxGridDBColumn
            Caption = 'Endere'#231'o'
            DataBinding.FieldName = 'logradouro'
            Width = 500
          end
          object cxGrid1DBTableView1numero: TcxGridDBColumn
            Caption = 'N'#250'mero'
            DataBinding.FieldName = 'numero'
            Width = 80
          end
          object cxGrid1DBTableView1bairro: TcxGridDBColumn
            Caption = 'Bairro'
            DataBinding.FieldName = 'bairro'
            Width = 300
          end
          object cxGrid1DBTableView1cep: TcxGridDBColumn
            Caption = 'CEP'
            DataBinding.FieldName = 'cep'
            Width = 80
          end
          object cxGrid1DBTableView1email: TcxGridDBColumn
            Caption = 'E-mail'
            DataBinding.FieldName = 'email'
            Width = 200
          end
          object cxGrid1DBTableView1telefone: TcxGridDBColumn
            Caption = 'Telefone'
            DataBinding.FieldName = 'telefone'
            Width = 100
          end
          object cxGrid1DBTableView1tipo_pessoa: TcxGridDBColumn
            Caption = 'Tipo'
            DataBinding.FieldName = 'tipo_pessoa'
            PropertiesClassName = 'TcxLabelProperties'
            Properties.Alignment.Horz = taCenter
            Width = 50
          end
        end
        object cxGrid1Level1: TcxGridLevel
          GridView = cxGrid1DBTableView1
        end
      end
      object Panel2: TPanel
        Left = 0
        Top = 0
        Width = 993
        Height = 57
        Align = alTop
        BevelInner = bvLowered
        TabOrder = 2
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
          Left = 898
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
      object Panel4: TPanel
        Left = 0
        Top = 58
        Width = 993
        Height = 672
        Align = alClient
        TabOrder = 0
        object Label2: TLabel
          Left = 82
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
          Left = 106
          Top = 40
          Width = 4
          Height = 17
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label3: TLabel
          Left = 40
          Top = 109
          Width = 64
          Height = 17
          Caption = 'CPF/CNPJ:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label4: TLabel
          Left = 58
          Top = 156
          Width = 41
          Height = 17
          Caption = 'Nome:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label5: TLabel
          Left = 24
          Top = 204
          Width = 72
          Height = 17
          Caption = 'Logradouro'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label6: TLabel
          Left = 46
          Top = 252
          Width = 54
          Height = 17
          Caption = 'N'#250'mero:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label7: TLabel
          Left = 59
          Top = 300
          Width = 41
          Height = 17
          Caption = 'Bairro:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label8: TLabel
          Left = 72
          Top = 341
          Width = 27
          Height = 17
          Caption = 'CEP:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label9: TLabel
          Left = 54
          Top = 388
          Width = 46
          Height = 17
          Caption = 'Cidade:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label10: TLabel
          Left = 77
          Top = 436
          Width = 20
          Height = 17
          Caption = 'UF:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label11: TLabel
          Left = 1
          Top = 603
          Width = 96
          Height = 17
          Caption = 'Cadastrado em:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label12: TLabel
          Left = 56
          Top = 532
          Width = 43
          Height = 17
          Caption = 'E-mail:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label13: TLabel
          Left = 43
          Top = 572
          Width = 57
          Height = 17
          Caption = 'Telefone:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label16: TLabel
          Left = 26
          Top = 72
          Width = 78
          Height = 17
          Caption = 'Tipo pessoa:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object edtDocumento: TMaskEdit
          Left = 112
          Top = 106
          Width = 155
          Height = 25
          CharCase = ecUpperCase
          EditMask = '999.999.999-99;0;_'
          MaxLength = 14
          TabOrder = 0
          Text = ''
        end
        object edtNome: TEdit
          Left = 112
          Top = 152
          Width = 529
          Height = 25
          CharCase = ecUpperCase
          TabOrder = 1
        end
        object edtLog: TEdit
          Left = 112
          Top = 200
          Width = 729
          Height = 25
          CharCase = ecUpperCase
          TabOrder = 2
        end
        object edtNumero: TEdit
          Left = 112
          Top = 248
          Width = 145
          Height = 25
          CharCase = ecUpperCase
          TabOrder = 3
        end
        object edtBairro: TEdit
          Left = 112
          Top = 296
          Width = 433
          Height = 25
          CharCase = ecUpperCase
          TabOrder = 4
        end
        object edtCep: TMaskEdit
          Left = 112
          Top = 338
          Width = 89
          Height = 25
          EditMask = '00000-000;0;_'
          MaxLength = 9
          TabOrder = 5
          Text = ''
        end
        object edtCidade: TEdit
          Left = 112
          Top = 385
          Width = 433
          Height = 25
          CharCase = ecUpperCase
          TabOrder = 6
        end
        object cbEstado: TComboBox
          Left = 112
          Top = 432
          Width = 57
          Height = 25
          ItemIndex = 3
          TabOrder = 7
          Text = 'AM'
          Items.Strings = (
            'AC'
            'AL'
            'AP'
            'AM'
            'BA'
            'CE'
            'DF'
            'ES'
            'GO'
            'MA'
            'MT'
            'MS'
            'MG'
            'PA'
            'PB'
            'PR'
            'PE'
            'PI'
            'RJ'
            'RN'
            'RS'
            'RO'
            'RR'
            'SC'
            'SP'
            'SE'
            'TO')
        end
        object edtDataCadastro: TDateTimePicker
          Left = 112
          Top = 599
          Width = 161
          Height = 25
          Date = 46347.00000000000000000
          Format = 'dd/MM/yyyy HH:mm:ss'
          Time = 46347.00000000000000000
          DateMode = dmUpDown
          Enabled = False
          TabOrder = 8
        end
        object chAtivo: TCheckBox
          Left = 61
          Top = 488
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
          TabOrder = 9
        end
        object edtEmail: TEdit
          Left = 112
          Top = 529
          Width = 513
          Height = 25
          TabOrder = 10
        end
        object edtTelefone: TEdit
          Left = 112
          Top = 569
          Width = 225
          Height = 25
          CharCase = ecUpperCase
          TabOrder = 11
        end
        object rbFisica: TRadioButton
          Left = 112
          Top = 72
          Width = 57
          Height = 17
          Caption = 'F'#237'sica'
          Checked = True
          TabOrder = 12
          TabStop = True
          OnClick = rbFisicaClick
        end
        object rbJuridica: TRadioButton
          Left = 192
          Top = 72
          Width = 73
          Height = 17
          Caption = 'Jur'#237'dica'
          TabOrder = 13
          OnClick = rbJuridicaClick
        end
      end
      object Panel5: TPanel
        Left = 0
        Top = 0
        Width = 993
        Height = 58
        Align = alTop
        BorderStyle = bsSingle
        TabOrder = 1
        object btSalvar: TBitBtn
          Left = 1
          Top = 1
          Width = 98
          Height = 52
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
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ImageIndex = 5
          Images = DMPrincipal.ImageList
          ParentFont = False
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
          ImageIndex = 7
          Images = DMPrincipal.ImageList
          ParentFont = False
          TabOrder = 2
          OnClick = btNovoClick
        end
        object BitBtn2: TBitBtn
          Left = 890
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
    end
  end
  object DSClientes: TDataSource
    DataSet = QClientes
    Left = 452
    Top = 342
  end
  object QClientes: TFDQuery
    Connection = DMPrincipal.ConPostgres
    SQL.Strings = (
      'select id, documento, nome,'
      '  logradouro, numero, bairro,'
      '  cep, cidade, estado, data_cadastro, ativo,'
      '  email, telefone, tipo_pessoa'
      'from clientes'
      'where (documento =:pdocumento or :pdocumento is null)'
      '  and (nome like :pnome or :pnome is null)'
      '  and (ativo =:pativo or :pativo is null)'
      'order by nome')
    Left = 396
    Top = 342
    ParamData = <
      item
        Name = 'PDOCUMENTO'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PNOME'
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
  object insertSQL: TFDCommand
    Connection = DMPrincipal.ConPostgres
    CommandText.Strings = (
      '       insert into clientes'
      
        '(id, documento, nome, logradouro, numero, bairro, cep, cidade, e' +
        'stado, ativo, email, telefone, data_cadastro, tipo_pessoa)'
      'values'
      
        '(:pid, :pdocumento, :pnome, :plogradouro, :pnumero, :pbairro, :p' +
        'cep, :pcidade, :pestado, :pativo, :pemail, :ptelefone, CURRENT_T' +
        'IMESTAMP, :ppessoa)')
    ParamData = <
      item
        Name = 'PID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PDOCUMENTO'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PNOME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PLOGRADOURO'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PNUMERO'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PBAIRRO'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PCEP'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PCIDADE'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PESTADO'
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
        Name = 'PEMAIL'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PTELEFONE'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PPESSOA'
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
      'update clientes set'
      'documento =:pdocumento,'
      'nome =:pnome,'
      'logradouro =:plogradouro,'
      'numero =:pnumero,'
      'bairro =:pbairro,'
      'cep =:pcep,'
      'cidade =:pcidade,'
      'estado =:pestado,'
      'ativo =:pativo,'
      'email =:pemail,'
      'telefone =:ptelefone,'
      'tipo_pessoa =:ppessoa'
      'where id =:pid')
    ParamData = <
      item
        Name = 'PDOCUMENTO'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PNOME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PLOGRADOURO'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PNUMERO'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PBAIRRO'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PCEP'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PCIDADE'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PESTADO'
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
        Name = 'PEMAIL'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PTELEFONE'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PPESSOA'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 292
    Top = 318
  end
end
