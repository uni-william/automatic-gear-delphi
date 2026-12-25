unit UFormPedidos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  Vcl.ComCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxStyles,
  cxDBData, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxLabel, cxCurrencyEdit, dxCore, cxDateUtils,
  cxCalendar, cxMemo, dxGDIPlusClasses, Vcl.DBCtrls, frxSmartMemo, frxClass,
  frxExportBaseDialog, frxExportPDF, frxDBSet, frCoreClasses, Vcl.Grids,
  Vcl.DBGrids;

type
  TFormPedidos = class(TForm)
    pcPrincipal: TPageControl;
    tsPedido: TTabSheet;
    Panel2: TPanel;
    tsPagamento: TTabSheet;
    btFecharPagar: TBitBtn;
    btSalvar: TBitBtn;
    Panel1: TPanel;
    Label1: TLabel;
    QPesqCliente: TFDQuery;
    DSClientes: TDataSource;
    cbCliente: TcxLookupComboBox;
    QPesqClienteid: TGuidField;
    QPesqClientenome: TWideStringField;
    btUpdateCliente: TBitBtn;
    Panel3: TPanel;
    Label5: TLabel;
    cbPesqForn: TcxLookupComboBox;
    Label6: TLabel;
    cbPesqMarca: TcxLookupComboBox;
    Label7: TLabel;
    edtPesqDescricao: TEdit;
    btnConsultarProdutos: TBitBtn;
    QPesqForn: TFDQuery;
    QPesqFornid: TGuidField;
    QPesqFornnome: TWideStringField;
    DSPesqForn: TDataSource;
    QPesqMarcas: TFDQuery;
    QPesqMarcasid: TGuidField;
    QPesqMarcasdescricao: TWideStringField;
    DSPesMarcas: TDataSource;
    btUpdateFornecedor: TBitBtn;
    btnUpdateMarca: TBitBtn;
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
    gridProdutos: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridDBTableView2descricao: TcxGridDBColumn;
    cxGridDBTableView2forncedor: TcxGridDBColumn;
    cxGridDBTableView2marca: TcxGridDBColumn;
    cxGridDBTableView2qtd_estoque: TcxGridDBColumn;
    cxGridDBTableView2qtd_estoque_minimo: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    Panel9: TPanel;
    tempProdutos: TFDMemTable;
    dstempProdutos: TDataSource;
    tempProdutosproduto_id: TGuidField;
    tempProdutosdecricao: TStringField;
    tempProdutosfornecedor: TStringField;
    tempProdutosmarca: TStringField;
    tempProdutosqtd: TIntegerField;
    tempProdutosvalor: TFloatField;
    gridTemp: TcxGrid;
    grideTemp: TcxGridDBTableView;
    grideTempdescricao: TcxGridDBColumn;
    grideTempfornecedor: TcxGridDBColumn;
    grideTempmarca: TcxGridDBColumn;
    grideTempqtd: TcxGridDBColumn;
    gridTempLevel1: TcxGridLevel;
    grideTempvalor: TcxGridDBColumn;
    grideTemptotal: TcxGridDBColumn;
    Label2: TLabel;
    edtTotalItens: TcxCurrencyEdit;
    Label3: TLabel;
    edtDesconto: TcxCurrencyEdit;
    Label4: TLabel;
    edtLiquido: TcxCurrencyEdit;
    Shape1: TShape;
    tempProdutostotal: TFloatField;
    QProdValidaEstoque: TFDQuery;
    Observação: TLabel;
    mmObservacao: TMemo;
    Panel8: TPanel;
    btLimpar: TBitBtn;
    Panel4: TPanel;
    cxGridDBTableView2preco_venda: TcxGridDBColumn;
    deletePedido: TFDCommand;
    deleteDetalhes: TFDCommand;
    insertPedido: TFDCommand;
    insertDetalhes: TFDCommand;
    Label8: TLabel;
    Label9: TLabel;
    lblIdPedido: TLabel;
    lblStatus: TLabel;
    qStatus: TFDQuery;
    tsListagem: TTabSheet;
    GroupBox1: TGroupBox;
    Label10: TLabel;
    cbPesqCliente: TcxLookupComboBox;
    QPesqClienteFiltro: TFDQuery;
    GuidField1: TGuidField;
    WideStringField1: TWideStringField;
    DSClienteFiltro: TDataSource;
    Label11: TLabel;
    dtInicio: TcxDateEdit;
    Label12: TLabel;
    dtFim: TcxDateEdit;
    chIgnorarData: TCheckBox;
    Label13: TLabel;
    edtPesqPedido: TEdit;
    QPesqPedidos: TFDQuery;
    DSPesqPedidos: TDataSource;
    gridPedidos: TcxGrid;
    gridTablePedidos: TcxGridDBTableView;
    gridLevelPedidos: TcxGridLevel;
    gridTablePedidosid: TcxGridDBColumn;
    gridTablePedidosdata_pedido: TcxGridDBColumn;
    gridTablePedidosnome: TcxGridDBColumn;
    gridTablePedidosvalor_total: TcxGridDBColumn;
    gridTablePedidosdesconto: TcxGridDBColumn;
    gridTablePedidosdescricao: TcxGridDBColumn;
    gridTablePedidosobservacao: TcxGridDBColumn;
    Panel5: TPanel;
    BitBtn3: TBitBtn;
    qPedido: TFDQuery;
    BitBtn1: TBitBtn;
    BitBtn4: TBitBtn;
    BitBtn2: TBitBtn;
    btLimparFiltros: TBitBtn;
    Image1: TImage;
    Bevel1: TBevel;
    Panel6: TPanel;
    BitBtn5: TBitBtn;
    QPedidoPagamento: TFDQuery;
    DSPedidoPagamento: TDataSource;
    QPedidoPagamentoid: TGuidField;
    QPedidoPagamentodata_pedido: TDateField;
    QPedidoPagamentocliente: TWideStringField;
    QPedidoPagamentovalor_total: TBCDField;
    QPedidoPagamentodesconto: TBCDField;
    QPedidoPagamentotroco: TBCDField;
    QPedidoPagamentostatus_id: TIntegerField;
    QPedidoPagamentostatus: TWideStringField;
    QPedidoPagamentodata_prevista: TDateField;
    QPedidoPagamentovalor_pagar: TBCDField;
    QPedidoPagamentodata_pagamento: TDateField;
    QPedidoPagamentovalor_pago: TBCDField;
    QPedidoPagamentopagamento: TWideStringField;
    Panel7: TPanel;
    Label14: TLabel;
    DBText1: TDBText;
    Label15: TLabel;
    lblStatusPedidoPagamento: TDBText;
    Label16: TLabel;
    DBText3: TDBText;
    Label17: TLabel;
    DBText2: TDBText;
    Label19: TLabel;
    DBText5: TDBText;
    gridPagamento: TcxGrid;
    gridtablePagamento: TcxGridDBTableView;
    gridlevelPagamento: TcxGridLevel;
    gridtablePagamentodata_prevista: TcxGridDBColumn;
    gridtablePagamentovalor_pagar: TcxGridDBColumn;
    gridtablePagamentodata_pagamento: TcxGridDBColumn;
    gridtablePagamentovalor_pago: TcxGridDBColumn;
    gridtablePagamentopagamento: TcxGridDBColumn;
    Bevel2: TBevel;
    Label18: TLabel;
    QFormas: TFDQuery;
    DSFormas: TDataSource;
    edtValorPagar: TcxCurrencyEdit;
    Label20: TLabel;
    Label21: TLabel;
    dtPrazo: TcxDateEdit;
    btAdicionarPagto: TBitBtn;
    QFormasid: TIntegerField;
    QFormasdescricao: TWideStringField;
    QFormassolicitar_prazo: TBooleanField;
    cbFormas: TDBLookupComboBox;
    insertPagamento: TFDCommand;
    removePgto: TFDCommand;
    btRemovePagto: TBitBtn;
    updateTrocoStatusPedido: TFDCommand;
    QPedidoPagamentopedido_id: TGuidField;
    QPedidoPagamentopagamento_id: TIntegerField;
    updateEstoque: TFDCommand;
    BitBtn6: TBitBtn;
    tsDetalhe: TTabSheet;
    Panel10: TPanel;
    Panel11: TPanel;
    Label22: TLabel;
    DBText4: TDBText;
    Label23: TLabel;
    DBText6: TDBText;
    Label24: TLabel;
    DBText7: TDBText;
    Label25: TLabel;
    DBText8: TDBText;
    Label26: TLabel;
    DBText9: TDBText;
    DSPedido: TDataSource;
    qPedidoid: TGuidField;
    qPedidodata_pedido: TDateField;
    qPedidocliente_id: TGuidField;
    qPedidocliente: TWideStringField;
    qPedidovalor_total: TBCDField;
    qPedidodesconto: TBCDField;
    qPedidotroco: TBCDField;
    qPedidostatus_id: TIntegerField;
    qPedidoobservacao: TWideMemoField;
    qPedidoproduto_id: TGuidField;
    qPedidoqtd: TIntegerField;
    qPedidovalor_item: TBCDField;
    qPedidodescricao: TWideStringField;
    qPedidofornecedor: TWideStringField;
    qPedidomarca: TWideStringField;
    Label27: TLabel;
    DBText10: TDBText;
    qPedidostatus: TWideStringField;
    gridResumoProdutos: TcxGrid;
    tableResumoProdutos: TcxGridDBTableView;
    levelResumoProdutos: TcxGridLevel;
    tableResumoProdutosqtd: TcxGridDBColumn;
    tableResumoProdutosvalor_item: TcxGridDBColumn;
    tableResumoProdutosdescricao: TcxGridDBColumn;
    tableResumoProdutosfornecedor: TcxGridDBColumn;
    tableResumoProdutosmarca: TcxGridDBColumn;
    qPedidovalor_total_item: TFMTBCDField;
    tableResumoProdutosvalor_total_item: TcxGridDBColumn;
    QFormasPagtoPedido: TFDQuery;
    DSFormasPagtoPedido: TDataSource;
    gridResumoPgto: TcxGrid;
    tableResumoPgto: TcxGridDBTableView;
    levelResumoPgto: TcxGridLevel;
    QFormasPagtoPedidodescricao: TWideStringField;
    QFormasPagtoPedidodata_prevista: TDateField;
    QFormasPagtoPedidovalor_pagar: TBCDField;
    QFormasPagtoPedidodata_pagamento: TDateField;
    QFormasPagtoPedidovalor_pago: TBCDField;
    tableResumoPgtodescricao: TcxGridDBColumn;
    tableResumoPgtodata_prevista: TcxGridDBColumn;
    tableResumoPgtovalor_pagar: TcxGridDBColumn;
    tableResumoPgtodata_pagamento: TcxGridDBColumn;
    tableResumoPgtovalor_pago: TcxGridDBColumn;
    BitBtn7: TBitBtn;
    BitBtn8: TBitBtn;
    BitBtn9: TBitBtn;
    BitBtn10: TBitBtn;
    BitBtn11: TBitBtn;
    Panel12: TPanel;
    Panel13: TPanel;
    frxPedido: TfrxReport;
    frxDSPedido: TfrxDBDataset;
    frxPDFExport1: TfrxPDFExport;
    QEmpresa: TFDQuery;
    qPedidorazao_social: TWideStringField;
    qPedidonome_fantasia: TWideStringField;
    qPedidologradouro: TWideStringField;
    qPedidonumero: TWideStringField;
    qPedidocep: TWideStringField;
    qPedidobairro: TWideStringField;
    qPedidocidade: TWideStringField;
    qPedidoestado: TWideStringField;
    qPedidotelefone: TWideStringField;
    qPedidoemail: TWideStringField;
    qPedidoendereco: TWideMemoField;
    QPagamentoSubPedido: TFDQuery;
    QPagamentoSubPedidodata_prevista: TDateField;
    QPagamentoSubPedidovalor_pagar: TBCDField;
    QPagamentoSubPedidodata_pagamento: TDateField;
    QPagamentoSubPedidovalor_pago: TBCDField;
    QPagamentoSubPedidopagamento: TWideStringField;
    QPagamentoSubPedidopedido_id: TGuidField;
    frxSubPagamento: TfrxDBDataset;
    btImprimir: TBitBtn;
    Bevel3: TBevel;
    btCancelar: TBitBtn;
    Bevel4: TBevel;
    btCancelarPedido: TBitBtn;
    cancelarPedidoSQL: TFDCommand;
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btUpdateClienteClick(Sender: TObject);
    procedure btUpdateFornecedorClick(Sender: TObject);
    procedure btnUpdateMarcaClick(Sender: TObject);
    procedure QProdutosBeforeOpen(DataSet: TDataSet);
    procedure btnConsultarProdutosClick(Sender: TObject);
    procedure cxGridDBTableView2CustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure tempProdutosCalcFields(DataSet: TDataSet);
    procedure cxGridDBTableView2DblClick(Sender: TObject);
    procedure edtDescontoPropertiesEditValueChanged(Sender: TObject);
    procedure tempProdutosAfterPost(DataSet: TDataSet);
    procedure grideTempqtdPropertiesEditValueChanged(Sender: TObject);
    procedure tempProdutosBeforePost(DataSet: TDataSet);
    procedure btLimparClick(Sender: TObject);
    procedure tempProdutosAfterDelete(DataSet: TDataSet);
    procedure btSalvarClick(Sender: TObject);
    procedure QPesqPedidosBeforeOpen(DataSet: TDataSet);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure gridTablePedidosDblClick(Sender: TObject);
    procedure btLimparFiltrosClick(Sender: TObject);
    procedure btFecharPagarClick(Sender: TObject);
    procedure QPedidoPagamentoAfterOpen(DataSet: TDataSet);
    procedure cbFormasClick(Sender: TObject);
    procedure btRemovePagtoClick(Sender: TObject);
    procedure btAdicionarPagtoClick(Sender: TObject);
    procedure gridTablePedidosCustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure pcPrincipalChange(Sender: TObject);
    procedure BitBtn9Click(Sender: TObject);
    procedure btImprimirClick(Sender: TObject);
    procedure btCancelarClick(Sender: TObject);
  private
    { Private declarations }
    procedure inserirItemPedido;
    procedure calcaularValoresPedido;
    function validaEstqoue(idProd : String; qtde : Integer) : boolean;
    function pedidoComDados : boolean;
    function deletePedidos(idPedido : String) : boolean;
    function salvarPedido(idPedido : String; idStatus : Integer) : boolean;
    function atualizarPedido(idPedido : String; idStatus : Integer) : boolean;
    procedure limparDados;
    procedure atualizarStatusPedido(idPedido : String; idStatus : Integer);
    procedure carregarPedido(idPedido : String);
    procedure carregarPedidoPagamento(idPedido : String);
    function calcularValorPagar : Double;
    procedure adicionarPagamento(idForma : Integer; valor : Double);
    procedure atualizarBotoes(statusPedido : Integer);
    procedure atualizarEstoque(idPedido : String);
    procedure cancelarPedido(idPedido : String);
  public
    { Public declarations }
    uuidPedido : String;
  end;

var
  FormPedidos: TFormPedidos;
const
  NOVO_PEDIDO = 0;
  EM_ABERTO = 1;
  AGUARDANDO = 2;
  FINALIZADO = 3;
  CANCELADO = 4;
  DINHEIRO = 1;

implementation

{$R *.dfm}

uses UDMPrincipal, UUltils;


procedure TFormPedidos.atualizarEstoque(idPedido: String);
begin
  qPedido.DisableControls;
  qPedido.Close;
  qPedido.ParamByName('pid').Value := idPedido;
  qPedido.Open;
  while not qPedido.Eof do
  begin
    updateEstoque.ParamByName('pid').Value := qPedido.FieldByName('produto_id').Value;
    updateEstoque.ParamByName('pqtd').Value := qPedido.FieldByName('qtd').Value;
    updateEstoque.Execute;
    qPedido.Next;
  end;
  qPedido.Close;
  qPedido.EnableControls;
end;

procedure TFormPedidos.atualizarBotoes(statusPedido : Integer);
begin
  btSalvar.Enabled := true and DMPrincipal.temPermissao(DMPrincipal.PEDIDO_SALVAR);
  btFecharPagar.Enabled := true and DMPrincipal.temPermissao(DMPrincipal.PEDIDO_SALVAR);
  btAdicionarPagto.Enabled := true and DMPrincipal.temPermissao(DMPrincipal.PEDIDO_SALVAR);
  btRemovePagto.Enabled := true and DMPrincipal.temPermissao(DMPrincipal.PEDIDO_SALVAR);
  btCancelar.Enabled := (statusPedido not in [NOVO_PEDIDO, CANCELADO]) and DMPrincipal.temPermissao(DMPrincipal.PEDIDO_SALVAR);
  btCancelarPedido.Enabled := (statusPedido not in [NOVO_PEDIDO, CANCELADO]) and DMPrincipal.temPermissao(DMPrincipal.PEDIDO_SALVAR);
  if statusPedido in [NOVO_PEDIDO, EM_ABERTO] then
  begin
   btAdicionarPagto.Enabled := false;
   btRemovePagto.Enabled := false;
  end
  else if statusPedido = AGUARDANDO then
  begin
    btSalvar.Enabled := false;
    btFecharPagar.Enabled := false;
  end
  else if statusPedido in [FINALIZADO, CANCELADO] then
  begin
    btSalvar.Enabled := false;
    btFecharPagar.Enabled := false;
    btAdicionarPagto.Enabled := false;
    btRemovePagto.Enabled := false;
  end;



end;

function TFormPedidos.atualizarPedido(idPedido: String;
  idStatus: Integer): boolean;
var
  resultado : boolean;
begin
  resultado := deletePedidos(idPedido);
  if resultado then
    resultado := salvarPedido(idPedido, idStatus);
  Result := resultado;
end;

procedure TFormPedidos.atualizarStatusPedido(idPedido : String; idStatus : Integer);
begin
  lblIdPedido.Caption := idPedido;
  lblStatus.Caption := 'Novo pedido';
  if idPedido <> EmptyStr then
  begin
    idPedido := idPedido.Replace('{', '');
    idPedido := idPedido.Replace('}', '');

    lblIdPedido.Caption := idPedido;
    qStatus.Close;
    qStatus.ParamByName('pid').AsInteger := idStatus;
    qStatus.Open;
    lblStatus.Caption := qStatus.FieldByName('descricao').AsString;
    qStatus.Close;
  end;
end;

procedure TFormPedidos.BitBtn2Click(Sender: TObject);
begin
  QPesqPedidos.Close;
  QPesqPedidos.Open;
  uuidPedido := '';
end;

procedure TFormPedidos.BitBtn4Click(Sender: TObject);
begin
  pcPrincipal.ActivePage := tsListagem;
  QPesqPedidos.Close;
end;

procedure TFormPedidos.BitBtn9Click(Sender: TObject);
begin
  pcPrincipal.ActivePage := tsPedido;
  limparDados;
end;

procedure TFormPedidos.btAdicionarPagtoClick(Sender: TObject);
begin
  if edtValorPagar.Text <> '' then
    adicionarPagamento(cbFormas.KeyValue, edtValorPagar.Value);
end;

procedure TFormPedidos.btCancelarClick(Sender: TObject);
begin
  if uuidPedido <> EmptyStr then
  begin
    if MessageDlg('Confirma caneclamento do pedido?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      cancelarPedido(uuidPedido);
      atualizarStatusPedido(uuidPedido, CANCELADO);
      atualizarBotoes(CANCELADO);
      if not qPedido.Active then
      begin
        qPedido.ParamByName('pid').Value := uuidPedido;
        qPedido.Open;
      end
      else
         qPedido.Refresh;
      if not QPedidoPagamento.Active then
      begin
        QPedidoPagamento.ParamByName('pid').Value := uuidPedido;
        QPedidoPagamento.Open;
      end
      else
        QPedidoPagamento.Refresh;
    end;
  end;
end;

procedure TFormPedidos.btFecharPagarClick(Sender: TObject);
begin
  if pedidoComDados then
  begin
    if MessageDlg('Confirma gravação do pedido?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      if uuidPedido = EmptyStr then
      begin
        uuidPedido := GerarUUID;
        if not salvarPedido(uuidPedido, AGUARDANDO) then
        begin
          MessageDlg('Erro ao salvar pedido', mtError, [mbOk], 0);
          Exit;
        end;
      end
      else
        if not atualizarPedido(uuidPedido, AGUARDANDO) then
        begin
          MessageDlg('Erro ao atualizar pedido', mtError, [mbOk], 0);
          Exit;
        end;
      atualizarStatusPedido(uuidPedido, AGUARDANDO);
      carregarPedidoPagamento(uuidPedido);
      cbFormas.KeyValue := 1;
      dtPrazo.Enabled := false;
      edtValorPagar.Value := calcularValorPagar;
      pcPrincipal.ActivePage := tsPagamento;
    end;
    atualizarBotoes(AGUARDANDO);

  end
  else
    MessageDlg('Informe o cliente e os itens para salvar um pedido!', mtWarning, [mbOk], 0);
end;

procedure TFormPedidos.btImprimirClick(Sender: TObject);
begin
  if uuidPedido <> EmptyStr then
  begin
    qPedido.Close;
    qPedido.ParamByName('pid').Value := uuidPedido;
    qPedido.Open;
    QPagamentoSubPedido.Close;
    QPagamentoSubPedido.Open;
    frxPedido.PrepareReport;
    frxPedido.ShowReport;
  end;
end;

procedure TFormPedidos.btLimparClick(Sender: TObject);
begin
  if pedidoComDados then
  begin
    if MessageDlg('Confirma limpeza de dados?', mtConfirmation, [mbYes, mbNo], 0) = mrYEs then
      limparDados;
  end
  else
    limparDados;

end;

procedure TFormPedidos.btLimparFiltrosClick(Sender: TObject);
begin
  cbPesqCliente.Clear;
  dtInicio.Clear;
  dtFim.Clear;
  edtPesqPedido.Clear;
  QPesqPedidos.Close;
end;

procedure TFormPedidos.btnConsultarProdutosClick(Sender: TObject);
begin
  QProdutos.Close;
  QProdutos.Open;
end;

procedure TFormPedidos.btnUpdateMarcaClick(Sender: TObject);
begin
  QPesqMarcas.Refresh;
end;

procedure TFormPedidos.btRemovePagtoClick(Sender: TObject);
begin
  if (not QPedidoPagamentopedido_id.IsNull) and (not QPedidoPagamentopagamento_id.IsNull)  then
  begin
    if MessageDlg('Deseja o pagamento ' + QPedidoPagamentopagamento.AsString + ' no valor de ' + FormatFloat('"R$" #,##0.00', QPedidoPagamentovalor_pagar.AsFloat), mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      removePgto.ParamByName('PPEDIDO_ID').Value := QPedidoPagamentopedido_id.Value;
      removePgto.ParamByName('PPAGAMENTO_ID').Value := QPedidoPagamentopagamento_id.Value;
      removePgto.Execute;
      updateTrocoStatusPedido.ParamByName('STATUS_ID').Value := AGUARDANDO;
      updateTrocoStatusPedido.ParamByName('PTROCO').Clear;
      updateTrocoStatusPedido.ParamByName('pid').Value := QPedidoPagamentoid.Value;
      updateTrocoStatusPedido.Execute;
      QPedidoPagamento.Refresh;
      cbFormasClick(self);
      atualizarBotoes(QPedidoPagamentostatus_id.AsInteger);
    end;

  end;

end;

procedure TFormPedidos.btSalvarClick(Sender: TObject);
begin
  if pedidoComDados then
  begin
    if MessageDlg('Confirma gravação do pedido?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      if uuidPedido = EmptyStr then
      begin
        uuidPedido := GerarUUID;
        if salvarPedido(uuidPedido, EM_ABERTO) then
          ShowMessage('Pedido salvo com sucesso!');
      end
      else
        if atualizarPedido(uuidPedido, EM_ABERTO) then
          ShowMessage('Pedido atualizado com sucesso!');

      atualizarStatusPedido(uuidPedido, EM_ABERTO);
    end;
    atualizarBotoes(EM_ABERTO);
  end
  else
    MessageDlg('Informe o cliente e os itens para salvar um pedido!', mtWarning, [mbOk], 0);
end;

procedure TFormPedidos.btUpdateClienteClick(Sender: TObject);
begin
  QPesqCliente.Refresh;
end;

procedure TFormPedidos.btUpdateFornecedorClick(Sender: TObject);
begin
  QPesqForn.Refresh;
end;

procedure TFormPedidos.calcaularValoresPedido;
var
  valorTotal, valorLiquido, valorDesconto : Double;
begin
  valorDesconto := 0;
  if edtDesconto.EditValue <> (Null) then
    valorDesconto := edtDesconto.Value;

  valorTotal := 0;
  tempProdutos.DisableControls;
  tempProdutos.First;
  while not tempProdutos.Eof do
  begin
    valorTotal := valorTotal + tempProdutostotal.AsFloat;
    tempProdutos.Next;
  end;
  tempProdutos.EnableControls;
  valorLiquido := valorTotal - valorDesconto;
  edtTotalItens.Value := valorTotal;
  edtLiquido.Value := valorLiquido;

end;

function TFormPedidos.calcularValorPagar: Double;
var
  resultado, valorPago : Double;
begin
  QPedidoPagamento.DisableControls;
  resultado := QPedidoPagamento.FieldByName('valor_total').AsFloat;
  QPedidoPagamento.First;
  valorPago := 0;
  while not QPedidoPagamento.Eof do
  begin
    valorPago := valorPago + QPedidoPagamento.FieldByName('valor_pagar').AsFloat;
    QPedidoPagamento.Next;
  end;
   QPedidoPagamento.EnableControls;
   resultado := resultado - valorPago;
   if resultado < 0 then
     resultado := 0;
   Result := resultado;

end;

procedure TFormPedidos.cancelarPedido(idPedido: String);
begin
  cancelarPedidoSQL.ParamByName('pid').Value := idPedido;
  cancelarPedidoSQL.Execute;
end;

procedure TFormPedidos.carregarPedido(idPedido: String);
begin
  qPedido.Close;
  qPedido.ParamByName('pid').AsGUID := StringToGUID(idPedido) ;
  qPedido.Open;
  if qPedido.RecordCount > 0 then
  begin
    uuidPedido := idPedido;
    cbCliente.EditValue := qPedido.FieldByName('cliente_id').Value;
    edtDesconto.EditValue := qPedido.FieldByName('desconto').Value;
    mmObservacao.Lines.Text := qPedido.FieldByName('observacao').AsString;
    tempProdutos.EmptyDataSet;
    qPedido.First;
    tempProdutos.DisableControls;
    while not qPedido.Eof do
    begin
      tempProdutos.Append;
      tempProdutos.FieldByName('produto_id').AsString := qPedido.FieldByName('produto_id').AsString;
      tempProdutos.FieldByName('descricao').AsString := qPedido.FieldByName('descricao').AsString;
      tempProdutos.FieldByName('fornecedor').AsString := qPedido.FieldByName('fornecedor').AsString;
      tempProdutos.FieldByName('marca').AsString := qPedido.FieldByName('marca').AsString;
      tempProdutos.FieldByName('qtd').AsInteger :=  qPedido.FieldByName('qtd').AsInteger;
      tempProdutos.FieldByName('valor').AsFloat := qPedido.FieldByName('valor_item').AsFloat;
      tempProdutos.Post;
      qPedido.Next;
    end;
    tempProdutos.EnableControls;
    calcaularValoresPedido;
    atualizarStatusPedido(idPedido, qPedido.FieldByName('status_id').AsInteger);
    carregarPedidoPagamento(uuidPedido);
    if qPedido.FieldByName('status_id').AsInteger = EM_ABERTO then
      pcPrincipal.ActivePage := tsPedido
    else if qPedido.FieldByName('status_id').AsInteger = AGUARDANDO then
    begin
       cbFormas.KeyValue := 1;
        edtValorPagar.Value := calcularValorPagar;
        pcPrincipal.ActivePage := tsPagamento;
    end
    else if qPedido.FieldByName('status_id').AsInteger in [FINALIZADO, CANCELADO] then
    begin
      uuidPedido := idPedido;
      pcPrincipal.ActivePage := tsDetalhe;
      pcPrincipalChange(self);
    end;



  end;
  atualizarBotoes(qPedido.FieldByName('status_id').AsInteger);
  if pcPrincipal.ActivePage <> tsDetalhe then
  begin
    qPedido.Close;
    QFormasPagtoPedido.Close;
  end;

end;

procedure TFormPedidos.carregarPedidoPagamento(idPedido: String);
begin
    QPedidoPagamento.Close;
    QPedidoPagamento.ParamByName('pid').Value := idPedido;
    QPedidoPagamento.Open;
end;

procedure TFormPedidos.cbFormasClick(Sender: TObject);
begin
  if cbFormas.KeyValue <> (Null) then
  begin
    edtValorPagar.Value := calcularValorPagar;
    if QFormas.FieldByName('solicitar_prazo').AsBoolean = true then
    begin
      dtPrazo.Enabled := true;
      dtPrazo.Date := Now + 1;
    end
    else
    begin
      dtPrazo.Enabled := false;
      dtPrazo.Clear;
    end;
  end
  else
     edtValorPagar.Clear;
end;

procedure TFormPedidos.cxGridDBTableView2CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  if AViewInfo.GridRecord.Values[cxGridDBTableView2qtd_estoque.Index] <=
     AViewInfo.GridRecord.Values[cxGridDBTableView2qtd_estoque_minimo.Index] then
    ACanvas.Font.Color := clRed
  else
    ACanvas.Font.Color := clBlue;
end;

procedure TFormPedidos.cxGridDBTableView2DblClick(Sender: TObject);
begin
  inserirItemPedido;
end;


function TFormPedidos.deletePedidos(idPedido: String): boolean;
begin
  try
    DMPrincipal.ConPostgres.StartTransaction;
    deleteDetalhes.ParamByName('pid').AsGUID := StringToGUID(idPedido);
    deleteDetalhes.Execute;
    deletePedido.ParamByName('pid').AsGUID := StringToGUID(idPedido);
    deletePedido.Execute;
    DMPrincipal.ConPostgres.Commit;
    Result := true;
  except
     DMPrincipal.ConPostgres.Rollback;
     Result := false;
  end;
end;

procedure TFormPedidos.edtDescontoPropertiesEditValueChanged(Sender: TObject);
begin
  calcaularValoresPedido;
end;

procedure TFormPedidos.FormActivate(Sender: TObject);
begin
  if WindowState <> wsMaximized then
    WindowState := wsMaximized;
  btSalvar.Enabled := DMPrincipal.temPermissao(DMPrincipal.PEDIDO_SALVAR);
  btFecharPagar.Enabled := DMPrincipal.temPermissao(DMPrincipal.PEDIDO_SALVAR);
  btCancelar.Enabled := DMPrincipal.temPermissao(DMPrincipal.PEDIDO_SALVAR);
  btCancelarPedido.Enabled := DMPrincipal.temPermissao(DMPrincipal.PEDIDO_SALVAR);
end;

procedure TFormPedidos.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TFormPedidos.FormDestroy(Sender: TObject);
begin
  FormPedidos := nil;
end;

procedure TFormPedidos.FormShow(Sender: TObject);
begin
  QPesqCliente.Open;
  QPesqForn.Open;
  QPesqMarcas.Open;
  QPesqClienteFiltro.Open;
  QFormas.Open;
  QEmpresa.Open;
  calcaularValoresPedido;
  limparDados;
  dtInicio.Date := Now;
  dtFim.Date := Now;
  pcPrincipal.ActivePage := tsPedido;
end;

procedure TFormPedidos.grideTempqtdPropertiesEditValueChanged(Sender: TObject);
begin
  if tempProdutos.State = dsEdit then
    tempProdutos.Post;
end;

procedure TFormPedidos.gridTablePedidosCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Item = gridTablePedidosdescricao then
  begin
    if AViewInfo.GridRecord.Values[
      gridTablePedidosdescricao.Index] =  'Em aberto' then
       ACanvas.Font.Color := clBlue
    else if  AViewInfo.GridRecord.Values[
      gridTablePedidosdescricao.Index] =  'Aguardando pagamento' then
       ACanvas.Font.Color := clNavy
    else if  AViewInfo.GridRecord.Values[
      gridTablePedidosdescricao.Index] =  'Finalizado' then
       ACanvas.Font.Color := clGreen
    else
      ACanvas.Font.Color := clRed;
  end;
end;

procedure TFormPedidos.gridTablePedidosDblClick(Sender: TObject);
begin
  if (QPesqPedidos.Active) and (QPesqPedidos.RecordCount > 0) then
     carregarPedido(QPesqPedidos.FieldByName('id').Value);
end;

procedure TFormPedidos.inserirItemPedido;
begin
  if (QProdutos.Active) and (QProdutos.RecordCount > 0) then
  begin
    if not tempProdutos.Locate('produto_id', QProdutos.FieldByName('id').AsString, []) then
    begin
      if validaEstqoue(QProdutos.FieldByName('id').AsString, 1) then
      begin
        tempProdutos.Append;
        tempProdutos.FieldByName('produto_id').AsString := QProdutos.FieldByName('id').AsString;
        tempProdutos.FieldByName('descricao').AsString := QProdutos.FieldByName('descricao').AsString;
        tempProdutos.FieldByName('fornecedor').AsString := QProdutos.FieldByName('fornecedor').AsString;
        tempProdutos.FieldByName('marca').AsString := QProdutos.FieldByName('marca').AsString;
        tempProdutos.FieldByName('qtd').AsInteger := 1;
        tempProdutos.FieldByName('valor').AsFloat := QProdutos.FieldByName('preco_venda').AsFloat;
        tempProdutos.Post;
      end
      else
        MessageDlg('Estoque zerado, produto não pode ser adicionado!', mtWarning, [mbOK], 0);
    end;

  end;
end;

procedure TFormPedidos.limparDados;
begin
  cbCliente.Clear;
  cbPesqForn.Clear;
  cbPesqMarca.Clear;
  edtPesqDescricao.Clear;
  mmObservacao.Lines.Clear;
  edtDesconto.Clear;
  tempProdutos.EmptyDataSet;
  calcaularValoresPedido;
  uuidPedido := '';
  atualizarStatusPedido(uuidPedido, NOVO_PEDIDO);
  atualizarBotoes(NOVO_PEDIDO);
  QPedidoPagamento.Close;
end;

procedure TFormPedidos.pcPrincipalChange(Sender: TObject);
begin
  if (pcPrincipal.ActivePage = tsDetalhe) and (uuidPedido <> '') then
  begin
    qPedido.Close;
    qPedido.ParamByName('pid').Value := uuidPedido;
    qPedido.Open;
    QFormasPagtoPedido.Close;
    QFormasPagtoPedido.ParamByName('pid').Value := uuidPedido;
    QFormasPagtoPedido.Open;
  end
  else if pcPrincipal.ActivePage = tsListagem then
    QPesqPedidos.Close
  else
  begin
    qPedido.Close;
    QFormasPagtoPedido.Close;
  end;

end;

function TFormPedidos.pedidoComDados: boolean;
var
  resultado : boolean;
begin
  resultado := false;
  if (cbCliente.EditValue <> (Null)) and (tempProdutos.RecordCount > 0) then
    resultado := true;
  Result := resultado;
end;

procedure TFormPedidos.QPedidoPagamentoAfterOpen(DataSet: TDataSet);
begin
  lblStatusPedidoPagamento.Font.Color := clBlack;
 case QPedidoPagamento.FieldByName('status_id').AsInteger of
  1:
    lblStatusPedidoPagamento.Font.Color := clBlue;

  2:
    lblStatusPedidoPagamento.Font.Color := clNavy;

  3:
    lblStatusPedidoPagamento.Font.Color := clGreen;
else
   lblStatusPedidoPagamento.Font.Color := clRed;
end;


end;

procedure TFormPedidos.QPesqPedidosBeforeOpen(DataSet: TDataSet);
var
  sPedido : String;
begin
  QPesqPedidos.Params.ClearValues;
  if cbPesqCliente.EditValue <> (Null) then
    QPesqPedidos.ParamByName('pcliente_id').Value := cbPesqCliente.EditValue;
  if not (chIgnorarData.Checked) and (dtInicio.EditValue <> (Null)) then
    QPesqPedidos.ParamByName('pinicio').AsDate := dtInicio.Date;
  if not (chIgnorarData.Checked) and (dtFim.EditValue <> (Null)) then
    QPesqPedidos.ParamByName('pfim').AsDate := dtFim.Date;
  if edtPesqPedido.Text <> EmptyStr then
  begin
    sPedido := edtPesqPedido.Text;
    sPedido := sPedido.Replace('{', '').Replace('}', '');

    QPesqPedidos.ParamByName('pid').Value := '{' + sPedido + '}';
  end;

end;

procedure TFormPedidos.QProdutosBeforeOpen(DataSet: TDataSet);
begin
  QProdutos.Params.ClearValues;
  if cbPesqForn.EditValue <> (Null) then
    QProdutos.ParamByName('pfornid').Value := cbPesqForn.EditValue;
  if cbPesqMarca.EditValue <> (Null) then
    QProdutos.ParamByName('pmarcaid').Value := cbPesqMarca.EditValue;
  if Trim(edtPesqDescricao.Text) <> EmptyStr then
     QProdutos.ParamByName('pdescricao').AsString := '%' + edtPesqDescricao.Text + '%';
end;

function TFormPedidos.salvarPedido(idPedido: String; idStatus : Integer): boolean;
begin
  try
    DMPrincipal.ConPostgres.StartTransaction;
    insertPedido.ParamByName('PID').AsGUID := StringToGUID(idPedido);
    insertPedido.ParamByName('PDATA_PEDIDO').AsDate := Now;
    insertPedido.ParamByName('PCLIENTE_ID').Value := cbCliente.EditValue;
    insertPedido.ParamByName('PVALOR_TOTAL').Value := edtLiquido.Value;
    insertPedido.ParamByName('PDESCONTO').Value := edtDesconto.Value;
    if mmObservacao.Lines.Text <> '' then
      insertPedido.ParamByName('POBSERVACAO').Value := mmObservacao.Lines.Text;
    insertPedido.ParamByName('PSTATUS_ID').AsInteger := idStatus;
    insertPedido.ParamByName('PEMPRESA_ID').AsInteger := QEmpresa.FieldByName('id').AsInteger;
    insertPedido.ParamByName('PUSER_ID').AsInteger := DMPrincipal.userIdLoagado;
    insertPedido.Execute;
    tempProdutos.DisableControls;
    tempProdutos.First;
    while not tempProdutos.Eof do
    begin
      insertDetalhes.ParamByName('PPEDIDO_ID').AsGUID := StringToGUID(idPedido);
      insertDetalhes.ParamByName('PPRODUTO_ID').AsGUID := tempProdutosproduto_id.AsGuid;
      insertDetalhes.ParamByName('PQTD').AsInteger := tempProdutosqtd.AsInteger;
      insertDetalhes.ParamByName('PVALOR_ITEM').AsFloat := tempProdutosvalor.AsFloat;
      insertDetalhes.Execute;
      tempProdutos.Next;
    end;
    tempProdutos.EnableControls;
    DMPrincipal.ConPostgres.Commit;
    uuidPedido := idPedido;
    Result := true;
  except
    on E: Exception do
    begin
      if DMPrincipal.ConPostgres.InTransaction then
        DMPrincipal.ConPostgres.Rollback;

      MessageDlg('Erro ao salvar o pedido:' + sLineBreak + E.Message, mtError, [mbOK], 0);
      Result := false;
    end;
  end;
end;

procedure TFormPedidos.tempProdutosAfterDelete(DataSet: TDataSet);
begin
  calcaularValoresPedido;
end;

procedure TFormPedidos.tempProdutosAfterPost(DataSet: TDataSet);
begin
  calcaularValoresPedido;
end;

procedure TFormPedidos.tempProdutosBeforePost(DataSet: TDataSet);
begin
    if not validaEstqoue(tempProdutosproduto_id.AsString, tempProdutosqtd.AsInteger) then
    begin
       tempProdutos.Cancel;
       MessageDlg('Quantidade informada maior que o estoque atual, verifique a quantidade!', mtWarning, [mbOK], 0);
    end
end;

procedure TFormPedidos.tempProdutosCalcFields(DataSet: TDataSet);
begin
  tempProdutostotal.AsFloat := tempProdutosqtd.AsFLoat * tempProdutosvalor.AsFloat;
end;

function TFormPedidos.validaEstqoue(idProd : String; qtde: Integer): boolean;
var
  resultado : boolean;
begin
  QProdValidaEstoque.Close;
  QProdValidaEstoque.ParamByName('pid').AsGUID := StringToGUID(idProd);
  QProdValidaEstoque.Open;
  if QProdValidaEstoque.RecordCount = 0 then
    resultado := false
  else
    resultado := QProdValidaEstoque.FieldByName('qtd_estoque').AsInteger >= qtde;
  QProdValidaEstoque.Close;
  Result := resultado;

end;

procedure TFormPedidos.adicionarPagamento(idForma: Integer;
  valor: Double);
var
  valorJaRecebido, valorPedido, valorTroco : Double;
  sPedido : String;
begin
  valorJaRecebido := 0;
  valorPedido := QPedidoPagamentovalor_total.AsFloat;
  QPedidoPagamento.DisableControls;
  QPedidoPagamento.First;
  while not QPedidoPagamento.Eof do
  begin
    valorJaRecebido := valorJaRecebido + QPedidoPagamentovalor_pagar.AsFloat;
    QPedidoPagamento.Next;
  end;
  QPedidoPagamento.EnableControls;
  valorTroco := valorJaRecebido + valor - valorPedido;
  if valorTroco < 0 then
    valorTroco := 0;

  if (valorTroco > 0) and (idForma <> DINHEIRO) then
  begin
    MessageDlg('Somente dinheiro comporta troco, favor verificar forma de pagamento e valor informado', mtError, [mbOk], 0);
    edtValorPagar.SetFocus;
    Exit;
  end;

  insertPagamento.Params.ClearValues;
  insertPagamento.ParamByName('PPEDIDO_ID').Value := QPedidoPagamentoid.Value;
  insertPagamento.ParamByName('PPAGAMENTO_ID').AsInteger := idForma;
  insertPagamento.ParamByName('PVALOR_PAGAR').Value := valor;
  if QFormassolicitar_prazo.AsBoolean then
    insertPagamento.ParamByName('PDATA_PREVISTA').AsDate := dtPrazo.Date
  else
  begin
    insertPagamento.ParamByName('PDATA_PREVISTA').AsDate := now;
    insertPagamento.ParamByName('PDATA_PAGAMENTO').AsDate := now;
    insertPagamento.ParamByName('PVALOR_PAGO').Value := valor;
  end;
  insertPagamento.Execute;

  if (valorJaRecebido + valor) >= valorPedido then
  begin
    updateTrocoStatusPedido.ParamByName('STATUS_ID').Value := FINALIZADO;
    if valorTroco > 0 then
      updateTrocoStatusPedido.ParamByName('PTROCO').Value := valorTroco
    else
      updateTrocoStatusPedido.ParamByName('PTROCO').Clear;

    updateTrocoStatusPedido.ParamByName('pid').Value := QPedidoPagamentoid.Value;
    updateTrocoStatusPedido.Execute;
    atualizarEstoque(QPedidoPagamentoid.AsString);
    atualizarStatusPedido(QPedidoPagamentoid.Value, FINALIZADO);
  end;

  QPedidoPagamento.Refresh;
  atualizarBotoes(QPedidoPagamentostatus_id.AsInteger);
  if QPedidoPagamento.FieldByName('status_id').AsInteger = FINALIZADO then
  begin
    ShowMessage('Pedido finalizado!');
    qPedido.Close;
    qPedido.ParamByName('pid').Value := QPedidoPagamentoid.Value;
    qPedido.Open;
    sPedido := QPedidoPagamentoid.Value;
    QFormasPagtoPedido.Close;
    QFormasPagtoPedido.ParamByName('pid').Value := sPedido;
    QFormasPagtoPedido.Open;
    pcPrincipal.ActivePage := tsDetalhe;
  end;



end;

end.
