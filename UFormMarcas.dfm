object FormMarcas: TFormMarcas
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Marcas'
  ClientHeight = 423
  ClientWidth = 612
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnShow = FormShow
  TextHeight = 15
  object Label2: TLabel
    Left = 11
    Top = 390
    Width = 57
    Height = 15
    Caption = 'Descri'#231#227'o:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 612
    Height = 65
    Align = alTop
    BevelInner = bvLowered
    BorderStyle = bsSingle
    TabOrder = 1
    object btSalvar: TBitBtn
      Left = 198
      Top = 2
      Width = 98
      Height = 57
      Align = alLeft
      Caption = '&Remover'
      ImageIndex = 1
      Images = DMPrincipal.ImageList
      TabOrder = 2
      OnClick = btSalvarClick
    end
    object btNovo: TBitBtn
      Left = 2
      Top = 2
      Width = 98
      Height = 57
      Align = alLeft
      Caption = '&Novo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ImageIndex = 6
      Images = DMPrincipal.ImageList
      ParentFont = False
      TabOrder = 0
      OnClick = btNovoClick
    end
    object BitBtn2: TBitBtn
      Left = 508
      Top = 2
      Width = 98
      Height = 57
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
    object BitBtn1: TBitBtn
      Left = 100
      Top = 2
      Width = 98
      Height = 57
      Align = alLeft
      Caption = '&Salvar'
      ImageIndex = 3
      Images = DMPrincipal.ImageList
      TabOrder = 1
      OnClick = BitBtn1Click
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 65
    Width = 612
    Height = 42
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    ExplicitTop = 67
    object Label1: TLabel
      Left = 11
      Top = 12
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
    object edtPesq: TEdit
      Left = 51
      Top = 11
      Width = 414
      Height = 23
      CharCase = ecUpperCase
      TabOrder = 0
      OnKeyPress = edtPesqKeyPress
    end
  end
  object dbGridMarcas: TcxGrid
    Left = 0
    Top = 107
    Width = 612
    Height = 262
    Align = alTop
    TabOrder = 2
    object dbGridMarcasDBTableView1: TcxGridDBTableView
      Navigator.Buttons.PriorPage.Visible = False
      Navigator.Buttons.NextPage.Visible = False
      Navigator.Buttons.Insert.Visible = False
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = False
      Navigator.Buttons.Post.Visible = False
      Navigator.Buttons.Cancel.Visible = False
      Navigator.Buttons.Refresh.Visible = False
      Navigator.Buttons.SaveBookmark.Visible = False
      Navigator.Buttons.GotoBookmark.Visible = False
      Navigator.Buttons.Filter.Visible = False
      Navigator.Visible = True
      DataController.DataSource = DSMarcas
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.NoDataToDisplayInfoText = 'Sem registros'
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      object dbGridMarcasDBTableView1descricao: TcxGridDBColumn
        Caption = 'Descri'#231#227'o'
        DataBinding.FieldName = 'descricao'
        Width = 576
      end
    end
    object dbGridMarcasLevel1: TcxGridLevel
      GridView = dbGridMarcasDBTableView1
    end
  end
  object edtDescricao: TEdit
    Left = 74
    Top = 388
    Width = 439
    Height = 23
    CharCase = ecUpperCase
    TabOrder = 3
  end
  object insertSQL: TFDCommand
    Connection = DMPrincipal.ConPostgres
    CommandText.Strings = (
      'insert into marcas'
      '(id, descricao)'
      'values'
      '(:pid, :pdescricao)')
    ParamData = <
      item
        Name = 'PID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PDESCRICAO'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 212
    Top = 238
  end
  object updaSQL: TFDCommand
    Connection = DMPrincipal.ConPostgres
    CommandText.Strings = (
      'update marcas set'
      'descricao =:pdescricao'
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
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 300
    Top = 230
  end
  object QMarcas: TFDQuery
    AggregatesActive = True
    Connection = DMPrincipal.ConPostgres
    SQL.Strings = (
      'select id, descricao'
      'from marcas'
      'where (descricao like :pdescricao or :pdescricao is null)'
      'order by descricao')
    Left = 388
    Top = 214
    ParamData = <
      item
        Name = 'PDESCRICAO'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object DSMarcas: TDataSource
    DataSet = QMarcas
    OnDataChange = DSMarcasDataChange
    Left = 468
    Top = 214
  end
  object deleteSQL: TFDCommand
    Connection = DMPrincipal.ConPostgres
    CommandText.Strings = (
      'delete from marcas'
      'where id =:pid')
    ParamData = <
      item
        Name = 'PID'
        DataType = ftGuid
        ParamType = ptInput
        Value = Null
      end>
    Left = 84
    Top = 230
  end
end
