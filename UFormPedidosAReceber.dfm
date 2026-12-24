object FormPedidosAReceber: TFormPedidosAReceber
  Left = 0
  Top = 0
  Caption = 'Contas a Receber'
  ClientHeight = 838
  ClientWidth = 982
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
  object Label2: TLabel
    Left = 65
    Top = 460
    Width = 37
    Height = 15
    Caption = 'Cliente'
  end
  object Label3: TLabel
    Left = 38
    Top = 488
    Width = 64
    Height = 15
    Caption = 'Data pedido'
  end
  object Label4: TLabel
    Left = 49
    Top = 517
    Width = 53
    Height = 15
    Caption = 'Valor total'
  end
  object Label5: TLabel
    Left = 4
    Top = 546
    Width = 98
    Height = 15
    Caption = 'Forma pagamento'
  end
  object Label6: TLabel
    Left = 34
    Top = 574
    Width = 68
    Height = 15
    Caption = 'Data prevista'
  end
  object Label7: TLabel
    Left = 34
    Top = 603
    Width = 68
    Height = 15
    Caption = 'Valor a pagar'
  end
  object Label8: TLabel
    Left = 57
    Top = 695
    Width = 45
    Height = 15
    Caption = 'Situa'#231#227'o'
  end
  object Label9: TLabel
    Left = 14
    Top = 633
    Width = 88
    Height = 15
    Caption = 'Data pagamento'
  end
  object Label10: TLabel
    Left = 46
    Top = 662
    Width = 56
    Height = 15
    Caption = 'Valor pago'
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 982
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
    object BitBtn1: TBitBtn
      Left = 887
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
      TabOrder = 1
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 57
    Width = 982
    Height = 125
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 1
    object Label1: TLabel
      Left = 82
      Top = 40
      Width = 47
      Height = 17
      Caption = 'Cliente:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label11: TLabel
      Left = 91
      Top = 71
      Width = 38
      Height = 17
      Caption = 'In'#237'cio:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label12: TLabel
      Left = 347
      Top = 71
      Width = 27
      Height = 17
      Caption = 'Fim:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Panel8: TPanel
      Left = 2
      Top = 2
      Width = 978
      Height = 23
      Align = alTop
      Caption = 'Filtros de pesquisa'
      Color = clDarkgreen
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentBackground = False
      ParentFont = False
      TabOrder = 0
    end
    object cbCliente: TcxLookupComboBox
      Left = 136
      Top = 36
      Properties.KeyFieldNames = 'id'
      Properties.ListColumns = <
        item
          FieldName = 'nome'
        end>
      Properties.ListSource = DSClienteFiltro
      Properties.ReadOnly = False
      TabOrder = 1
      Width = 353
    end
    object dtInicio: TcxDateEdit
      Left = 136
      Top = 68
      ParentFont = False
      Properties.SaveTime = False
      Properties.ShowTime = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 2
      Width = 109
    end
    object dtFim: TcxDateEdit
      Left = 380
      Top = 68
      ParentFont = False
      Properties.SaveTime = False
      Properties.ShowTime = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 3
      Width = 109
    end
    object chkApagar: TCheckBox
      Left = 16
      Top = 97
      Width = 135
      Height = 22
      Alignment = taLeftJustify
      Caption = 'Somente em aberto:  '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
    end
    object rgData: TRadioGroup
      Left = 624
      Top = 61
      Width = 273
      Height = 44
      Caption = 'Por'
      Columns = 2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ItemIndex = 0
      Items.Strings = (
        'Data prevista'
        'Data pagamento')
      ParentFont = False
      TabOrder = 5
    end
  end
  object gridPedidos: TcxGrid
    Left = 0
    Top = 182
    Width = 982
    Height = 266
    Align = alTop
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    object gridTablePedidos: TcxGridDBTableView
      OnCustomDrawCell = gridTablePedidosCustomDrawCell
      DataController.DataSource = DSContasReceber
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.NoDataToDisplayInfoText = 'Conulte produtos para exibir dados'
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      object gridTablePedidosnome: TcxGridDBColumn
        Caption = 'Cliente'
        DataBinding.FieldName = 'nome'
        Width = 300
      end
      object gridTablePedidosid: TcxGridDBColumn
        Caption = 'Pedido'
        DataBinding.FieldName = 'id'
      end
      object gridTablePedidosdata_pedido: TcxGridDBColumn
        Caption = 'Data pedido'
        DataBinding.FieldName = 'data_pedido'
        Width = 89
      end
      object gridTablePedidosvalor_total: TcxGridDBColumn
        Caption = 'Total pedido'
        DataBinding.FieldName = 'valor_total'
        Width = 100
      end
      object gridTablePedidosdesconto: TcxGridDBColumn
        Caption = 'Desconto'
        DataBinding.FieldName = 'desconto'
        Width = 100
      end
      object gridTablePedidosdescricao: TcxGridDBColumn
        Caption = 'Forma de pagamento'
        DataBinding.FieldName = 'descricao'
      end
      object gridTablePedidosdata_prevista: TcxGridDBColumn
        Caption = 'Data prevista'
        DataBinding.FieldName = 'data_prevista'
        Width = 100
      end
      object gridTablePedidosvalor_pagar: TcxGridDBColumn
        Caption = 'Valor a pagar'
        DataBinding.FieldName = 'valor_pagar'
        Width = 100
      end
      object gridTablePedidosdata_pagamento: TcxGridDBColumn
        Caption = 'Data pagamento'
        DataBinding.FieldName = 'data_pagamento'
        Width = 112
      end
      object gridTablePedidosvalor_pago: TcxGridDBColumn
        Caption = 'Valor pago'
        DataBinding.FieldName = 'valor_pago'
      end
      object gridTablePedidossituacao: TcxGridDBColumn
        Caption = 'Situa'#231#227'o'
        DataBinding.FieldName = 'situacao'
        Width = 100
      end
    end
    object gridLevelPedidos: TcxGridLevel
      GridView = gridTablePedidos
    end
  end
  object DBMemo1: TDBMemo
    Left = 120
    Top = 691
    Width = 159
    Height = 22
    DataField = 'situacao'
    DataSource = DSContasReceber
    ReadOnly = True
    TabOrder = 3
  end
  object DBEdit1: TDBEdit
    Left = 120
    Top = 457
    Width = 244
    Height = 23
    DataField = 'nome'
    DataSource = DSContasReceber
    ReadOnly = True
    TabOrder = 4
  end
  object DBEdit2: TDBEdit
    Left = 120
    Top = 485
    Width = 78
    Height = 23
    DataField = 'data_pedido'
    DataSource = DSContasReceber
    ReadOnly = True
    TabOrder = 5
  end
  object DBEdit3: TDBEdit
    Left = 120
    Top = 571
    Width = 78
    Height = 23
    DataField = 'data_prevista'
    DataSource = DSContasReceber
    ReadOnly = True
    TabOrder = 6
  end
  object DBEdit4: TDBEdit
    Left = 120
    Top = 514
    Width = 82
    Height = 23
    DataField = 'valor_total'
    DataSource = DSContasReceber
    ReadOnly = True
    TabOrder = 7
  end
  object DBEdit5: TDBEdit
    Left = 120
    Top = 600
    Width = 82
    Height = 23
    DataField = 'valor_pagar'
    DataSource = DSContasReceber
    ReadOnly = True
    TabOrder = 8
  end
  object DBEdit6: TDBEdit
    Left = 122
    Top = 543
    Width = 76
    Height = 23
    DataField = 'descricao'
    DataSource = DSContasReceber
    ReadOnly = True
    TabOrder = 9
  end
  object btConfirma: TBitBtn
    Left = 472
    Top = 524
    Width = 185
    Height = 60
    Caption = '&Confirmar Pagamento'
    Glyph.Data = {
      36100000424D3610000000000000360000002800000020000000200000000100
      2000000000000010000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0001000000010000000200000004000000050000000600000007000000070000
      0006000000050000000400000002000000010000000100000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000001000000010000
      0003000000060000000B0000001000000015000000180000001A0000001A0000
      001800000016000000110000000C000000070000000400000001000000010000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000010000000100000003000000070000
      000E0000001707140E4D133324951D4E38D11D513BD9246448FF246448FF1E51
      3BD91C4E38D11233249607140F4F000000190000001000000008000000040000
      0001000000010000000000000000000000000000000000000000000000000000
      000000000000000000000000000100000001000000040000000B000000150C21
      176B1F563FE1257151FF278963FF299D72FF2AA176FF2BB07FFF2BAF80FF2AA2
      76FF2A9E72FF278964FF267151FF20573FE20C21186D000000180000000D0000
      0005000000010000000100000000000000000000000000000000000000000000
      0000000000000000000100000001000000050000000D040C09361C503ACF2678
      56FF2AA074FF2CB180FF2BB180FF2CB081FF2CB081FF2CB180FF2CB181FF2CB1
      80FF2CB080FF2CB081FF2CB180FF2AA074FF277957FF1D5039D1040C093A0000
      0010000000060000000100000001000000000000000000000000000000000000
      00000000000000000001000000050000000E09191255236248F029946BFF2CB1
      81FF2CB181FF2CB181FF2CB282FF2CB282FF2CB282FF2CB282FF2DB282FF2DB2
      82FF2CB182FF2CB281FF2CB181FF2CB181FF2CB181FF29956CFF246248F10919
      135A000000120000000600000001000000000000000000000000000000000000
      000000000000000000040000000C09191253256C4EFA2A9F74FF2CB181FF2DB1
      82FF2CB283FF2DB283FF2DB283FF2EB283FF2EB284FF2EB384FF2EB383FF2EB3
      84FF2EB384FF2EB283FF2EB383FF2EB383FF2DB282FF2DB182FF2A9F74FF256D
      4FFA091A12590000001000000005000000010000000000000000000000000000
      00000000000200000009050F0B38246549EE2EA47AFF2EB383FF2DB283FF2EB3
      83FF2EB384FF2EB385FF2EB484FF51C7A2FF60CFAEFF37B98DFF2EB485FF2FB5
      85FF2FB485FF2EB485FF2EB485FF2EB384FF2EB383FF2EB384FF2FB384FF2FA5
      7AFF23644AEF050F0B3E0000000C000000030000000100000000000000000000
      000100000005000000101D513BCB2E9770FF30B385FF2EB384FF2EB484FF2EB4
      85FF2FB586FF2FB586FF50C6A1FF32916EFF1E7652FF4AB995FF30B587FF31B6
      87FF30B686FF30B587FF30B587FF2FB586FF2EB486FF2EB485FF2EB485FF30B4
      86FF2E9871FF1D533CD000000016000000070000000100000000000000000000
      00020000000A0C231A652D7D5CFF34B689FF2EB384FF2EB485FF2FB586FF30B5
      86FF31B688FF4EC59FFF389774FF7CAE9AFFA2C4B6FF2F8C6AFF41BF95FF32B7
      89FF32B789FF31B688FF31B689FF31B688FF30B588FF30B686FF2FB486FF2EB4
      85FF34B68AFF2D7E5EFF0D241A6B0000000E0000000300000001000000010000
      00040000000F205B43DD32A67DFF30B587FF2FB586FF30B587FF31B688FF31B7
      88FF4BC49DFF3E9F7CFF6BA28BFFF9F5F1FFF5EFEAFF45896CFF4CB491FF35BB
      8DFF34B98BFF34B98AFF33B98AFF32B989FF32B789FF32B688FF31B688FF30B5
      87FF31B688FF33A77DFF215E44DF000000160000000700000001000000020000
      0007091B144E308061FF37B98BFF30B587FF30B688FF31B688FF33B78AFF48C4
      9BFF46A786FF5A967DFFF6F4F0FFF3E8DFFFF3E8DFFFC8D9D0FF247A58FF4FC5
      9EFF35BB8DFF35BB8DFF34BA8CFF34BA8BFF34BA8BFF33B98AFF32B989FF31B7
      88FF31B688FF37B98CFF308162FF0A1D15570000000B00000002000000020000
      0009153B2B923A9B78FF35B98BFF32B788FF32B989FF33B98BFF46C39AFF4CAF
      8EFF4A8A6FFFF4F4F1FFF4EAE2FFF4E9E0FFF3E8E0FFF7EDE7FF699D87FF409D
      7CFF3FC094FF37BC8FFF37BC8EFF36BB8EFF36BB8DFF35BA8DFF34BA8BFF34B9
      8BFF32B78AFF36BA8CFF3B9C79FF153C2C980000000E00000003000000020000
      000B1E553FC63DAC86FF35B88CFF33B78AFF33B98BFF45C398FF54B797FF4084
      67FFEAEFEAFFF5EBE3FFF2E6DEFFEDDFD6FFF4E9E1FFF4E9E0FFE3E8E1FF2570
      50FF56C19EFF39BE91FF39BE90FF38BD90FF37BC8FFF37BC8EFF35BB8DFF35BB
      8CFF33B98BFF35B98DFF3EAD87FF1E5640CA0000001100000004000000030000
      000C256A4EEC3EB88EFF34BA8CFF35B98CFF3FBF94FF57BD9DFF347B5CFFE5EC
      E8FFF6EDE6FFF1E6DDFFCAC3B6FF9DAA97FFEFE3DCFFF4EAE2FFF6EBE5FF9DBD
      AFFF318464FF4FC8A2FF3ABF94FF3ABF92FF39BE91FF38BD90FF37BD8FFF36BB
      8EFF35BB8CFF35BB8CFF3FB98FFF256D50ED0000001300000005000000030000
      000C287455FA43C096FF35BA8BFF36BB8DFF37B488FF1F704EFFC9D0C8FFF7ED
      E7FFF1E5DEFFBEBCB0FF2E7354FF246F4EFFB5B7A8FFF1E6DFFFF4EAE3FFF6F1
      ECFF548B72FF4EAD8DFF42C49AFF3CC195FF3BC094FF3BBF92FF39BE90FF39BD
      90FF37BC8EFF35BB8DFF44C197FF287657FA0000001300000005000000030000
      000B287656FA4CC49BFF35BC8DFF37BC8EFF37BC8EFF24805CFF608A72FFE4D5
      CCFFB2B5A7FF2C7757FF3CBD96FF3BBB93FF2B7151FFC8C3B6FFF4E9E2FFF5EB
      E4FFE1E8E2FF2D7355FF5FCAABFF40C59AFF3EC197FF3CC195FF3BC094FF3ABF
      92FF38BD90FF38BC8EFF4EC59DFF297859FA0000001200000005000000020000
      000A267052EC55C39FFF39BD91FF38BE90FF3ABE92FF3CC096FF257E5BFF4A7C
      61FF2B7F5EFF41CBA3FF45D3ACFF46D3ADFF39B28DFF3C7457FFDACFC5FFF5EB
      E4FFF7EDE8FFADC7BAFF2E8061FF5ED8B7FF43CDA4FF40C99FFF3DC399FF3CBF
      94FF3ABF92FF3BBF92FF56C5A0FF277256ED0000001100000004000000020000
      0008205D46C559BD9DFF3DC094FF3CC296FF43CDA6FF45D2ACFF44CEA8FF319D
      7AFF46D2ACFF48D5B0FF49D5B0FF49D5B0FF49D5B1FF34A481FF4C7B60FFE0D2
      CAFFF5ECE5FFF9F3EFFF699882FF459D7FFF57D6B3FF44CFA6FF43CDA4FF41C8
      A0FF3DC196FF3FC196FF5BBF9FFF205F47C80000000E00000003000000010000
      00061643328F58B194FF49CDA6FF47D2ACFF48D3AEFF49D5AFFF49D5B0FF4AD7
      B2FF4BD7B2FF4CD8B4FF4DD7B4FF4DD8B4FF4CD8B4FF4DD7B4FF329B78FF4B7B
      61FFDFD2C9FFF6EBE5FFEFF0ECFF468066FF58B699FF55D6B1FF45CFA7FF45CE
      A5FF43CAA3FF48C9A2FF58B295FF174433940000000B00000003000000010000
      00040B201848409E80FF63DEC0FF4BD4B1FF4CD7B2FF4DD7B3FF4ED7B4FF4FD8
      B4FF4FD9B7FF50DAB7FF50DAB7FF51DAB8FF51DAB7FF50DAB7FF51D9B7FF38A6
      84FF47795EFFDDD0C7FFF6ECE7FFF0F2EFFF478368FF61C1A5FF56D5B3FF47CF
      A8FF46CDA6FF62D8B8FF409C7DFF0B20184E0000000700000002000000000000
      0002000000072D7D62DA6CD4BBFF55D9B7FF51D8B5FF51D9B6FF53DAB8FF53DB
      BAFF54DCB9FF55DBBAFF55DCBBFF56DCBBFF55DCBAFF56DDBBFF56DDBAFF55DC
      BAFF40B090FF487A60FFD9CCC4FFF3E9E3FFEDF1EDFF4B876DFF67C7ACFF57D6
      B3FF4ED2ADFF6ECFB6FF29785DDC0000000E0000000400000001000000000000
      0001000000041231275B48A98CFF72E5CAFF56DBB9FF56DBBAFF58DCBCFF58DC
      BCFF59DDBDFF59DEBDFF5ADFBEFF5ADFBFFF5BDFBFFF5ADFBEFF5ADFBEFF59DE
      BDFF59DDBCFF47BB9AFF367559FFBAB9ADFFECDFD8FFDDDFDAFF237150FF45BA
      96FF70DFC3FF46A487FF10302561000000080000000200000000000000000000
      000000000002000000062B765EC66CCEB6FF6AE3C6FF5CDDBDFF5DDEBFFF5EDE
      C0FF5EDFC0FF5FE1C2FF60E1C2FF5FE1C2FF60E1C2FF5FE0C2FF5EE1C1FF5EE0
      C1FF5DDFBFFF5CDFBEFF55CFAFFF2E8464FF72937DFF8FA392FF2D8463FF63D8
      B9FF6DCBB1FF287259C80000000C000000040000000100000000000000000000
      00000000000100000003081410283B9679EC7EDFCBFF6FE4C9FF63E0C3FF63E0
      C3FF64E1C4FF65E2C4FF64E3C5FF64E3C5FF64E3C5FF65E3C5FF64E2C5FF63E2
      C4FF63E2C3FF61E0C1FF5FDFBFFF5EDEBDFF48B797FF2A8362FF61D2B5FF80DB
      C6FF379274ED07140F2D00000006000000020000000000000000000000000000
      00000000000000000001000000041028204644A689F982DFCBFF7EEAD3FF69E2
      C6FF69E3C7FF6AE4C7FF6AE4C8FF6AE5C9FF6AE4C8FF6AE4C8FF6AE4C8FF69E4
      C7FF68E3C6FF66E2C4FF64E0C2FF62DFC1FF61DDBEFF7AE5CDFF82DCC7FF40A2
      83FA0E271F4A0000000700000002000000000000000000000000000000000000
      000000000000000000000000000100000004102921453F9E81EE77D5BEFF93F1
      DFFF7BE9D1FF6FE5CAFF6FE6CBFF70E6CBFF70E6CBFF6FE7CCFF6EE6CBFF6DE6
      CAFF6CE4C8FF6BE3C6FF69E2C5FF75E5CBFF92EEDAFF75D2BAFF3B9B7CEE0F28
      204A000000070000000200000001000000000000000000000000000000000000
      000000000000000000000000000000000001000000030814102335856DC85ABF
      A3FF8BE4D2FF9DF4E5FF8DEFDCFF82EBD5FF7EEBD4FF75E8CFFF74E8CEFF7DEA
      D2FF7FEAD3FF8CEDDAFF9DF2E2FF8BE4D0FF58BEA1FF318469CA071410280000
      0006000000020000000100000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000100000002000000051738
      2E563D987CDA54BD9EFF75D4BCFF8EE6D3FF94EAD9FFA7F5E8FFA7F5E8FF95EA
      D9FF8DE6D3FF73D3BAFF52BB9CFF399679DA16392E5B00000007000000040000
      0002000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000001000000010000
      0003000000040D201A32255A4A82388D73C53B957ACE49B896FC49BA98FC3A95
      7ACF378D74C6235A4A840C201A34000000060000000400000002000000010000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0001000000010000000200000003000000040000000500000005000000050000
      0005000000040000000400000003000000020000000100000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000001000000010000000100000001000000010000
      0001000000010000000100000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000}
    TabOrder = 10
    OnClick = btConfirmaClick
  end
  object DBEdit7: TDBEdit
    Left = 120
    Top = 630
    Width = 78
    Height = 23
    DataField = 'data_pagamento'
    DataSource = DSContasReceber
    ReadOnly = True
    TabOrder = 11
  end
  object DBEdit8: TDBEdit
    Left = 120
    Top = 658
    Width = 82
    Height = 23
    DataField = 'valor_pago'
    DataSource = DSContasReceber
    ReadOnly = True
    TabOrder = 12
  end
  object QContasReceber: TFDQuery
    BeforeOpen = QContasReceberBeforeOpen
    AfterOpen = QContasReceberAfterOpen
    AfterScroll = QContasReceberAfterScroll
    AfterRefresh = QContasReceberAfterRefresh
    Connection = DMPrincipal.ConPostgres
    SQL.Strings = (
      'select c.nome, p.id, p.data_pedido, p.valor_total, p.desconto,'
      
        'pp.pedido_id, pp.pagamento_id, fp.descricao, pp.data_prevista, p' +
        'p.valor_pagar, pp.data_pagamento, pp.valor_pago,'
      '    CASE'
      '        WHEN pp.valor_pago IS NOT NULL THEN '#39'Pago'#39
      '        WHEN pp.data_prevista > CURRENT_DATE THEN '#39'A vencer'#39
      
        '        WHEN pp.data_prevista = CURRENT_DATE THEN '#39'Vencendo hoje' +
        #39
      '        WHEN pp.data_prevista < CURRENT_DATE THEN '#39'Vencida'#39
      '    END AS situacao'
      'from pedidos p'
      'inner join clientes c on p.cliente_id = c.id'
      'inner join pedido_pagamento pp on p.id = pp.pedido_id'
      'inner join formas_pagamento fp on pp.pagamento_id = fp.id'
      'where fp.solicitar_prazo = true'
      
        '  and (pp.valor_pago is null and :papagar is not null or :papaga' +
        'r is null) '
      '  and p.status_id <> 4'
      '  and (c.id =:pid or :pid is null)'
      '  and (pp.data_prevista >=:pdtinipre or :pdtinipre is null)'
      '  and (pp.data_prevista <=:pdtfimpre or :pdtfimpre is null)'
      '  and (pp.data_pagamento >=:pdtinipag or :pdtinipag is null)'
      '  and (pp.data_pagamento <=:pdtfimpag or :pdtfimpag is null)'
      'order by p.data_pedido')
    Left = 84
    Top = 205
    ParamData = <
      item
        Name = 'PAPAGAR'
        DataType = ftBoolean
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PID'
        DataType = ftGuid
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PDTINIPRE'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PDTFIMPRE'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PDTINIPAG'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PDTFIMPAG'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end>
    object QContasRecebernome: TWideStringField
      FieldName = 'nome'
      Origin = 'nome'
      Size = 255
    end
    object QContasReceberid: TGuidField
      AutoGenerateValue = arDefault
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Size = 38
    end
    object QContasReceberdata_pedido: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'data_pedido'
      Origin = 'data_pedido'
    end
    object QContasRecebervalor_total: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'valor_total'
      Origin = 'valor_total'
      currency = True
      Precision = 12
      Size = 2
    end
    object QContasReceberdesconto: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'desconto'
      Origin = 'desconto'
      currency = True
      Precision = 12
      Size = 2
    end
    object QContasReceberpedido_id: TGuidField
      AutoGenerateValue = arDefault
      FieldName = 'pedido_id'
      Origin = 'pedido_id'
      Size = 38
    end
    object QContasReceberpagamento_id: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'pagamento_id'
      Origin = 'pagamento_id'
    end
    object QContasReceberdescricao: TWideStringField
      AutoGenerateValue = arDefault
      FieldName = 'descricao'
      Origin = 'descricao'
      Size = 30
    end
    object QContasReceberdata_prevista: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'data_prevista'
      Origin = 'data_prevista'
    end
    object QContasRecebervalor_pagar: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'valor_pagar'
      Origin = 'valor_pagar'
      currency = True
      Precision = 12
      Size = 2
    end
    object QContasRecebersituacao: TWideMemoField
      AutoGenerateValue = arDefault
      FieldName = 'situacao'
      Origin = 'situacao'
      ReadOnly = True
      BlobType = ftWideMemo
    end
    object QContasReceberdata_pagamento: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'data_pagamento'
      Origin = 'data_pagamento'
    end
    object QContasRecebervalor_pago: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'valor_pago'
      Origin = 'valor_pago'
      currency = True
      Precision = 12
      Size = 2
    end
  end
  object DSContasReceber: TDataSource
    DataSet = QContasReceber
    Left = 180
    Top = 238
  end
  object QPesqClienteFiltro: TFDQuery
    Connection = DMPrincipal.ConPostgres
    SQL.Strings = (
      'select id, nome'
      'from clientes'
      'where ativo = true'
      'order by nome')
    Left = 508
    Top = 106
    object GuidField1: TGuidField
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Size = 38
    end
    object WideStringField1: TWideStringField
      DisplayLabel = 'Nome'
      FieldName = 'nome'
      Origin = 'nome'
      Size = 255
    end
  end
  object DSClienteFiltro: TDataSource
    DataSet = QPesqClienteFiltro
    Left = 548
    Top = 106
  end
  object updaSQL: TFDCommand
    Connection = DMPrincipal.ConPostgres
    CommandText.Strings = (
      
        'update pedido_pagamento set valor_pago = valor_pagar, data_pagam' +
        'ento = current_date'
      'where pedido_id =:ppedidoId'
      '   and pagamento_id =:ppagamentoId')
    ParamData = <
      item
        Name = 'PPEDIDOID'
        DataType = ftGuid
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PPAGAMENTOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 260
    Top = 510
  end
end
