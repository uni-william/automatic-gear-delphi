unit UFormEntrada;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, Data.DB, cxDBData, cxLabel, cxCurrencyEdit,
  cxContainer, cxEdit, Vcl.ComCtrls, dxCore, cxDateUtils, Vcl.StdCtrls,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxDBLabel,
  cxDBEdit, cxTextEdit, cxMaskEdit, cxCalendar, Vcl.Buttons, Vcl.ExtCtrls,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxCheckBox, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations;

type
  TFormEntrada = class(TForm)
    pcPrincipal: TPageControl;
    tsListagem: TTabSheet;
    gridInventarios: TcxGrid;
    gridInventariosDBTableView1: TcxGridDBTableView;
    gridInventariosLevel1: TcxGridLevel;
    Panel2: TPanel;
    btConsultar: TBitBtn;
    btnNovo: TBitBtn;
    BitBtn1: TBitBtn;
    Panel3: TPanel;
    Label1: TLabel;
    Label3: TLabel;
    Label8: TLabel;
    dtInicio: TcxDateEdit;
    dtFim: TcxDateEdit;
    tsDetalhes: TTabSheet;
    Panel5: TPanel;
    BitBtn2: TBitBtn;
    BitBtn4: TBitBtn;
    BitBtn5: TBitBtn;
    Panel4: TPanel;
    lblId: TLabel;
    Panel6: TPanel;
    Label4: TLabel;
    Label2: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    cxDBLabel1: TcxDBLabel;
    grideProdutos: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    tsMovo: TTabSheet;
    Panel1: TPanel;
    BitBtn3: TBitBtn;
    btSalvar: TBitBtn;
    btNovo: TBitBtn;
    btVoltar: TBitBtn;
    Panel7: TPanel;
    Label7: TLabel;
    edtPesqDescricao: TEdit;
    btnConsultarProdutosEntrada: TBitBtn;
    Panel8: TPanel;
    gridTemp: TcxGrid;
    grideTemp: TcxGridDBTableView;
    grideTempproduto_id: TcxGridDBColumn;
    grideTempdescricao: TcxGridDBColumn;
    grideTempfornecedor: TcxGridDBColumn;
    grideTempmarca: TcxGridDBColumn;
    grideTempqtd: TcxGridDBColumn;
    gridTempLevel1: TcxGridLevel;
    Panel9: TPanel;
    gridProdutos: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridDBTableView2id: TcxGridDBColumn;
    cxGridDBTableView2descricao: TcxGridDBColumn;
    cxGridDBTableView2forncedor: TcxGridDBColumn;
    cxGridDBTableView2marca: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    Label6: TLabel;
    cbPesqMarca: TcxLookupComboBox;
    Panel10: TPanel;
    Label5: TLabel;
    cbPesqForn: TcxLookupComboBox;
    QPesqForn: TFDQuery;
    QPesqFornid: TGuidField;
    QPesqFornnome: TWideStringField;
    DSPesqForn: TDataSource;
    QPesqMarcas: TFDQuery;
    QPesqMarcasid: TGuidField;
    QPesqMarcasdescricao: TWideStringField;
    DSPesMarcas: TDataSource;
    QProdutos: TFDQuery;
    QProdutosid: TGuidField;
    QProdutosdescricao: TWideStringField;
    QProdutosfornecedor_id: TGuidField;
    QProdutosmarca_id: TGuidField;
    QProdutosmarca: TWideStringField;
    QProdutospreco_compra: TBCDField;
    QProdutosmarkup: TBCDField;
    QProdutospreco_venda: TFMTBCDField;
    QProdutosqtd_estoque: TIntegerField;
    QProdutosqtd_estoque_minimo: TIntegerField;
    QProdutosativo: TBooleanField;
    QProdutosfornecedor: TWideStringField;
    DSProdutos: TDataSource;
    tempProdutos: TFDMemTable;
    dstempProdutos: TDataSource;
    cxGridDBTableView2preco_compra: TcxGridDBColumn;
    QEntradas: TFDQuery;
    DSEntradas: TDataSource;
    QEntradaDetalhe: TFDQuery;
    DSEntradaDetalhe: TDataSource;
    QEntradaDetalheid: TGuidField;
    QEntradaDetalhedata_entrada: TDateField;
    QEntradaDetalhevalor_total: TBCDField;
    QEntradaDetalhecodigo_produto: TGuidField;
    QEntradaDetalheproduto: TWideStringField;
    QEntradaDetalhefornecedor: TWideStringField;
    QEntradaDetalhemarca: TWideStringField;
    QEntradaDetalheqtd: TIntegerField;
    QEntradaDetalhepreco_compra: TBCDField;
    QEntradaDetalheatualizar_preco: TBooleanField;
    cxGridDBTableView1produto: TcxGridDBColumn;
    cxGridDBTableView1fornecedor: TcxGridDBColumn;
    cxGridDBTableView1marca: TcxGridDBColumn;
    cxGridDBTableView1qtd: TcxGridDBColumn;
    cxGridDBTableView1preco_compra: TcxGridDBColumn;
    cxGridDBTableView1atualizar_preco: TcxGridDBColumn;
    Label9: TLabel;
    cxDBLabel2: TcxDBLabel;
    gridInventariosDBTableView1id: TcxGridDBColumn;
    gridInventariosDBTableView1data_entrada: TcxGridDBColumn;
    gridInventariosDBTableView1valor_total: TcxGridDBColumn;
    gridInventariosDBTableView1fornecedor: TcxGridDBColumn;
    QEntradasid: TGuidField;
    QEntradasdata_entrada: TDateField;
    QEntradasvalor_total: TBCDField;
    QEntradasfornecedor_id: TGuidField;
    QEntradasfornecedor: TWideStringField;
    grideTemppreco_compra: TcxGridDBColumn;
    tempProdutosproduto_id: TGuidField;
    tempProdutosdescricao: TStringField;
    tempProdutosfornecedor: TStringField;
    tempProdutosmarca: TStringField;
    tempProdutosqtd: TIntegerField;
    tempProdutospreco_compra: TFloatField;
    tempProdutosatualizar_preco: TBooleanField;
    grideTempatualizar_preco: TcxGridDBColumn;
    tempProdutostotal: TFloatField;
    grideTemptotal: TcxGridDBColumn;
    insertSQL: TFDCommand;
    insertItensSQL: TFDCommand;
    cbData: TcxDateEdit;
    Label10: TLabel;
    updateProdutoWithoutPreco: TFDCommand;
    updateProdutoWithPreco: TFDCommand;
    cxGridDBTableView1total_compra: TcxGridDBColumn;
    QEntradaDetalhetotal_compra: TFMTBCDField;
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btNovoClick(Sender: TObject);
    procedure btVoltarClick(Sender: TObject);
    procedure QEntradasAfterOpen(DataSet: TDataSet);
    procedure QEntradaDetalheBeforeOpen(DataSet: TDataSet);
    procedure btnConsultarProdutosEntradaClick(Sender: TObject);
    procedure tempProdutosAfterInsert(DataSet: TDataSet);
    procedure tempProdutosAfterDelete(DataSet: TDataSet);
    procedure btnNovoClick(Sender: TObject);
    procedure QProdutosBeforeOpen(DataSet: TDataSet);
    procedure tempProdutosCalcFields(DataSet: TDataSet);
    procedure grideTemppreco_compraPropertiesEditValueChanged(Sender: TObject);
    procedure cxGridDBTableView2DblClick(Sender: TObject);
    procedure btSalvarClick(Sender: TObject);
    procedure gridInventariosDBTableView1DblClick(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
  private
    { Private declarations }
    procedure inserirItemEntrada;
    function totalEntrada : Double;
    procedure inserirCabcecalhoEntrada(id, fornecedorId : String; data : TDate; total : Double);
    procedure inserirDetalheEntrada(entradaId, produtoId : String; qtd : Integer; precoCompra : Double; atualizarPreco : Boolean);
    procedure salvarEntrada;
  public
    { Public declarations }
  end;

var
  FormEntrada: TFormEntrada;

implementation

{$R *.dfm}

uses UDMPrincipal, UUltils;

procedure TFormEntrada.BitBtn5Click(Sender: TObject);
begin
  pcPrincipal.ActivePage := tsMovo;
  cbPesqForn.SetFocus;
end;

procedure TFormEntrada.btnConsultarProdutosEntradaClick(Sender: TObject);
begin
  if cbPesqForn.EditValue = (Null) then
    MessageDlg('O fornecedor é obrigatório, favor informar!', mtError, [mbOk], 0)
  else
  begin
    QProdutos.Close;
    QProdutos.Open;
  end;
end;

procedure TFormEntrada.btnNovoClick(Sender: TObject);
begin
  pcPrincipal.ActivePage := tsMovo;
  cbPesqForn.SetFocus;
end;

procedure TFormEntrada.btNovoClick(Sender: TObject);
begin
  if tempProdutos.RecordCount > 0 then
  begin
    if MessageDlg('Confirma abandonar entrada de mercadorias em andamento e recomeçar? Lembrando o que já  foi feito será perdido!' , mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      tempProdutos.EmptyDataSet;
      cbPesqForn.EditValue := (Null);
      cbPesqForn.Enabled := true;
      cbData.Date := Now;
    end;
  end;
end;

procedure TFormEntrada.btSalvarClick(Sender: TObject);
begin
  if (tempProdutos.RecordCount > 0) and (MessageDlg('Confirma entrada de mercadorias?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    salvarEntrada;
end;

procedure TFormEntrada.btVoltarClick(Sender: TObject);
begin
  dtInicio.Date := Now;
  dtFim.Date := Now;
  pcPrincipal.ActivePage := tsListagem;
  QEntradas.Close;
  QEntradas.Open;
end;

procedure TFormEntrada.cxGridDBTableView2DblClick(Sender: TObject);
begin
  inserirItemEntrada;
end;

procedure TFormEntrada.FormActivate(Sender: TObject);
begin
  if WindowState <> wsMaximized then
    WindowState := wsMaximized;
  btSalvar.Enabled := DMPrincipal.temPermissao(DMPrincipal.ENTRADA_SALVAR);
end;

procedure TFormEntrada.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TFormEntrada.FormDestroy(Sender: TObject);
begin
  FormEntrada := nil;
end;

procedure TFormEntrada.FormShow(Sender: TObject);
begin
    dtInicio.Date := Now;
    dtFim.Date := Now;
    cbData.Date := Now;
    tsDetalhes.TabVisible := false;
    pcPrincipal.ActivePage := tsListagem;
    QPesqForn.Open;
    QPesqMarcas.Open;
    QEntradas.Close;
    QEntradas.Open;
end;

procedure TFormEntrada.grideTemppreco_compraPropertiesEditValueChanged(
  Sender: TObject);
begin
  if tempProdutos.State = dsEdit then
    tempProdutos.Post;
end;

procedure TFormEntrada.gridInventariosDBTableView1DblClick(Sender: TObject);
begin
  if (QEntradas.Active) and (QEntradas.RecordCount > 0) then
  begin
    QEntradaDetalhe.Close;
    QEntradaDetalhe.Open;
    pcPrincipal.ActivePage := tsDetalhes;
  end;
end;

procedure TFormEntrada.inserirCabcecalhoEntrada(id, fornecedorId: String;
  data: TDate; total: Double);
begin
  insertSQL.ParamByName('PID').AsGUID := StringToGUID(id);
  insertSQL.ParamByName('PFORNECEDOR_ID').AsGUID := StringToGUID(fornecedorId);
  insertSQL.ParamByName('PDATA_ENTRADA').AsDate := data;
  insertSQL.ParamByName('PVALOR_TOTAL').AsFloat := total;
  insertSQL.ParamByName('PUSER_ID').AsInteger := DMPrincipal.userIdLoagado;
  insertSQL.Execute;

end;

procedure TFormEntrada.inserirDetalheEntrada(entradaId, produtoId: String;
  qtd: Integer; precoCompra: Double; atualizarPreco: Boolean);
begin
  insertItensSQL.ParamByName('PENTRADA_ID').AsGUID := StringToGUID(entradaId);
  insertItensSQL.ParamByName('PPRODUTO_ID').AsGUID := StringToGUID(produtoId);
  insertItensSQL.ParamByName('PQTD').AsInteger := qtd;
  insertItensSQL.ParamByName('PPRECO_COMPRA').AsFloat := precoCompra;
  insertItensSQL.ParamByName('PATUALIZAR_PRECO').AsBoolean := atualizarPreco;
  insertItensSQL.Execute;
end;

procedure TFormEntrada.inserirItemEntrada;
begin
  if (QProdutos.Active) and (QProdutos.RecordCount > 0) then
  begin
    if not tempProdutos.Locate('produto_id', QProdutos.FieldByName('id').AsString, []) then
    begin
      tempProdutos.Append;
      tempProdutos.FieldByName('produto_id').AsString := QProdutos.FieldByName('id').AsString;
      tempProdutos.FieldByName('descricao').AsString := QProdutos.FieldByName('descricao').AsString;
      tempProdutos.FieldByName('fornecedor').AsString := QProdutos.FieldByName('fornecedor').AsString;
      tempProdutos.FieldByName('marca').AsString := QProdutos.FieldByName('marca').AsString;
      tempProdutos.FieldByName('qtd').AsInteger := 1;
      tempProdutos.FieldByName('preco_compra').Value := QProdutos.FieldByName('preco_compra').Value;
       tempProdutos.FieldByName('atualizar_preco').AsBoolean := false;
      tempProdutos.Post;
    end;

  end;
end;

procedure TFormEntrada.QEntradaDetalheBeforeOpen(DataSet: TDataSet);
begin
  QEntradaDetalhe.ParamByName('pid').AsGUID := QEntradasid.AsGuid;
end;

procedure TFormEntrada.QEntradasAfterOpen(DataSet: TDataSet);
begin
  tsDetalhes.TabVisible := QEntradas.RecordCount > 0;
end;

procedure TFormEntrada.QProdutosBeforeOpen(DataSet: TDataSet);
begin
  QProdutos.Params.ClearValues;
  if cbPesqForn.EditValue <> (Null) then
    QProdutos.ParamByName('pfornid').Value := cbPesqForn.EditValue;
  if cbPesqMarca.EditValue <> (Null) then
    QProdutos.ParamByName('pmarcaid').Value := cbPesqMarca.EditValue;
  if Trim(edtPesqDescricao.Text) <> EmptyStr then
     QProdutos.ParamByName('pdescricao').AsString := '%' + edtPesqDescricao.Text + '%';
end;

procedure TFormEntrada.salvarEntrada;
var
  uuidEntrada : String;
begin
  try
    uuidEntrada := GerarUUID;
    tempProdutos.DisableControls;
    DMPrincipal.ConPostgres.StartTransaction;
    inserirCabcecalhoEntrada(uuidEntrada, cbPesqForn.EditValue, cbData.Date, totalEntrada);
    tempProdutos.First;
    while not tempProdutos.Eof do
    begin
      inserirDetalheEntrada(uuidEntrada, tempProdutosproduto_id.AsString, tempProdutosqtd.AsInteger, tempProdutospreco_compra.AsFloat, tempProdutosatualizar_preco.AsBoolean);
      if tempProdutosatualizar_preco.AsBoolean then
      begin
        updateProdutoWithPreco.ParamByName('PQTD_ESTOQUE').AsInteger := tempProdutosqtd.AsInteger;
        updateProdutoWithPreco.ParamByName('PPRECO_COMPRA').AsFloat := tempProdutospreco_compra.AsFloat;
        updateProdutoWithPreco.ParamByName('PID').Value := tempProdutosproduto_id.Value;
        updateProdutoWithPreco.Execute;
      end
      else
      begin
        updateProdutoWithoutPreco.ParamByName('PQTD_ESTOQUE').AsInteger := tempProdutosqtd.AsInteger;
        updateProdutoWithoutPreco.ParamByName('PID').Value := tempProdutosproduto_id.Value;
        updateProdutoWithoutPreco.Execute;
      end;
      tempProdutos.Next;
    end;

    DMPrincipal.ConPostgres.Commit;
    tempProdutos.EmptyDataSet;
    cbPesqForn.EditValue := (Null);
    cbPesqForn.Enabled := true;
    cbData.Date := Now;
    tempProdutos.EnableControls;
    ShowMessage('Entrada de mercadorias salva com sucesso!');
  except
    on E: Exception do
    begin
      if DMPrincipal.ConPostgres.InTransaction then
        DMPrincipal.ConPostgres.Rollback;
      MessageDlg('Erro ao salvar a entrada de mercadoria:' + sLineBreak + E.Message, mtError, [mbOK], 0);
    end;
  end;
end;

procedure TFormEntrada.tempProdutosAfterDelete(DataSet: TDataSet);
begin
  if tempProdutos.RecordCount = 0 then
    cbPesqForn.Enabled := True;
end;

procedure TFormEntrada.tempProdutosAfterInsert(DataSet: TDataSet);
begin
  cbPesqForn.Enabled := False;
end;

procedure TFormEntrada.tempProdutosCalcFields(DataSet: TDataSet);
begin
  tempProdutostotal.AsFloat := tempProdutosqtd.AsFLoat * tempProdutospreco_compra.AsFloat;
end;

function TFormEntrada.totalEntrada: Double;
var
  total : Double;
begin
  total := 0;
  tempProdutos.DisableControls;
  tempProdutos.First;
  while not tempProdutos.Eof do
  begin
    total := total + tempProdutostotal.AsFloat;
    tempProdutos.Next;
  end;
  tempProdutos.EnableControls;
  Result := total;
end;

end.
