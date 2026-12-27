object FormFornecedores: TFormFornecedores
  Left = 0
  Top = 0
  Caption = 'Fornecedores'
  ClientHeight = 776
  ClientWidth = 938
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
  object pcPrincipal: TPageControl
    Left = 0
    Top = 0
    Width = 938
    Height = 776
    ActivePage = tsListagem
    Align = alClient
    Style = tsFlatButtons
    TabOrder = 0
    ExplicitHeight = 622
    object tsListagem: TTabSheet
      Caption = 'Listagem'
      object Panel1: TPanel
        Left = 0
        Top = 57
        Width = 930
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
          Width = 217
          Height = 14
          Caption = 'Somente fornecedores ativos'
          Checked = True
          State = cbChecked
          TabOrder = 2
        end
      end
      object cxGrid1: TcxGrid
        Left = 0
        Top = 161
        Width = 930
        Height = 582
        Align = alClient
        TabOrder = 1
        ExplicitHeight = 428
        object cxGrid1DBTableView1: TcxGridDBTableView
          OnDblClick = cxGrid1DBTableView1DblClick
          DataController.DataSource = DSFornecedore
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
        Width = 930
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
          Left = 835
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
        Width = 930
        Height = 685
        Align = alClient
        TabOrder = 0
        ExplicitHeight = 531
        object Label2: TLabel
          Left = 34
          Top = 16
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
          Left = 58
          Top = 16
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
          Left = 34
          Top = 102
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
          Left = 193
          Top = 102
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
          Left = 34
          Top = 164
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
          Left = 368
          Top = 164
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
          Left = 485
          Top = 164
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
          Left = 736
          Top = 164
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
          Left = 34
          Top = 221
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
          Left = 368
          Top = 224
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
          Left = 32
          Top = 397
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
          Left = 32
          Top = 287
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
          Left = 368
          Top = 287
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
          Left = 34
          Top = 49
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
          Left = 32
          Top = 125
          Width = 155
          Height = 25
          CharCase = ecUpperCase
          EditMask = '999.999.999-99;0;_'
          MaxLength = 14
          TabOrder = 0
          Text = ''
        end
        object edtNome: TEdit
          Left = 193
          Top = 125
          Width = 352
          Height = 25
          CharCase = ecUpperCase
          TabOrder = 1
        end
        object edtLog: TEdit
          Left = 32
          Top = 187
          Width = 321
          Height = 25
          CharCase = ecUpperCase
          TabOrder = 2
        end
        object edtNumero: TEdit
          Left = 368
          Top = 187
          Width = 105
          Height = 25
          CharCase = ecUpperCase
          TabOrder = 3
        end
        object edtBairro: TEdit
          Left = 485
          Top = 187
          Width = 242
          Height = 25
          CharCase = ecUpperCase
          TabOrder = 4
        end
        object edtCep: TMaskEdit
          Left = 736
          Top = 187
          Width = 89
          Height = 25
          EditMask = '00000-000;0;_'
          MaxLength = 9
          TabOrder = 5
          Text = ''
        end
        object edtCidade: TEdit
          Left = 32
          Top = 246
          Width = 289
          Height = 25
          CharCase = ecUpperCase
          TabOrder = 6
        end
        object cbEstado: TComboBox
          Left = 368
          Top = 246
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
          Left = 32
          Top = 423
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
          Left = 34
          Top = 355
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
          Left = 32
          Top = 310
          Width = 321
          Height = 25
          TabOrder = 10
        end
        object edtTelefone: TEdit
          Left = 368
          Top = 310
          Width = 158
          Height = 25
          CharCase = ecUpperCase
          TabOrder = 11
        end
        object rbFisica: TRadioButton
          Left = 34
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
          Left = 114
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
        Width = 930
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
          ImageIndex = 1
          Images = DMPrincipal.ImageList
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
          ImageIndex = 5
          Images = DMPrincipal.ImageList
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
          Left = 827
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
  object insertSQL: TFDCommand
    Connection = DMPrincipal.ConPostgres
    CommandText.Strings = (
      'insert into fornecedores'
      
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
    Left = 316
    Top = 150
  end
  object updaSQL: TFDCommand
    Connection = DMPrincipal.ConPostgres
    CommandText.Strings = (
      'update fornecedores set'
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
    Left = 396
    Top = 166
  end
  object QFornecedores: TFDQuery
    Connection = DMPrincipal.ConPostgres
    SQL.Strings = (
      'select id, documento, nome,'
      '  logradouro, numero, bairro,'
      '  cep, cidade, estado, data_cadastro, ativo,'
      '  email, telefone, tipo_pessoa'
      'from fornecedores'
      'where (documento =:pdocumento or :pdocumento is null)'
      '  and (nome like :pnome or :pnome is null)'
      '  and (ativo =:pativo or :pativo is null)'
      'order by nome')
    Left = 492
    Top = 142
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
  object DSFornecedore: TDataSource
    DataSet = QFornecedores
    Left = 620
    Top = 150
  end
end
