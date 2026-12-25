unit UFormInventarios;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, Data.DB, cxDBData, cxContainer, cxEdit,
  cxCurrencyEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.ComCtrls, dxCore, cxDateUtils,
  cxCalendar, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxLabel, cxDBLabel, cxDBEdit, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations;

type
  TFormInventarios = class(TForm)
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
    tsDetalhes: TTabSheet;
    Panel5: TPanel;
    BitBtn2: TBitBtn;
    Panel4: TPanel;
    lblId: TLabel;
    dtInicio: TcxDateEdit;
    Label1: TLabel;
    Label3: TLabel;
    dtFim: TcxDateEdit;
    QInventarios: TFDQuery;
    DSInventarios: TDataSource;
    QInventariosid: TGuidField;
    QInventariosdata_inventario: TDateField;
    gridInventariosDBTableView1id: TcxGridDBColumn;
    gridInventariosDBTableView1data_inventario: TcxGridDBColumn;
    tsMovo: TTabSheet;
    Panel1: TPanel;
    BitBtn3: TBitBtn;
    btSalvar: TBitBtn;
    btNovo: TBitBtn;
    btVoltar: TBitBtn;
    BitBtn4: TBitBtn;
    QInventarioDetalhe: TFDQuery;
    DSInventarioDetalhe: TDataSource;
    QInventarioDetalheid: TGuidField;
    QInventarioDetalhedata_inventario: TDateField;
    QInventarioDetalheproduto: TWideStringField;
    QInventarioDetalhefornecedor: TWideStringField;
    QInventarioDetalhemarca: TWideStringField;
    QInventarioDetalheqtd: TIntegerField;
    Panel6: TPanel;
    cxDBDateEdit1: TcxDBDateEdit;
    Label4: TLabel;
    cxDBLabel1: TcxDBLabel;
    Label2: TLabel;
    grideProdutos: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    QInventarioDetalhecodigo_produto: TGuidField;
    cxGridDBTableView1codigo_produto: TcxGridDBColumn;
    cxGridDBTableView1produto: TcxGridDBColumn;
    cxGridDBTableView1fornecedor: TcxGridDBColumn;
    cxGridDBTableView1marca: TcxGridDBColumn;
    cxGridDBTableView1qtd: TcxGridDBColumn;
    Panel7: TPanel;
    Label5: TLabel;
    cbPesqForn: TcxLookupComboBox;
    Label6: TLabel;
    cbPesqMarca: TcxLookupComboBox;
    Label7: TLabel;
    edtPesqDescricao: TEdit;
    Panel8: TPanel;
    gridTemp: TcxGrid;
    grideTemp: TcxGridDBTableView;
    gridTempLevel1: TcxGridLevel;
    tempProdutos: TFDMemTable;
    dstempProdutos: TDataSource;
    tempProdutosproduto_id: TGuidField;
    tempProdutosdescricao: TStringField;
    tempProdutosfornecedor: TStringField;
    tempProdutosmarca: TStringField;
    tempProdutosqtd: TIntegerField;
    Panel9: TPanel;
    gridProdutos: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridLevel2: TcxGridLevel;
    QProdutos: TFDQuery;
    DSProdutos: TDataSource;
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
    cxGridDBTableView2id: TcxGridDBColumn;
    cxGridDBTableView2descricao: TcxGridDBColumn;
    cxGridDBTableView2forncedor: TcxGridDBColumn;
    cxGridDBTableView2marca: TcxGridDBColumn;
    cxGridDBTableView2qtd_estoque: TcxGridDBColumn;
    cxGridDBTableView2qtd_estoque_minimo: TcxGridDBColumn;
    grideTempproduto_id: TcxGridDBColumn;
    grideTempdescricao: TcxGridDBColumn;
    grideTempfornecedor: TcxGridDBColumn;
    grideTempmarca: TcxGridDBColumn;
    grideTempqtd: TcxGridDBColumn;
    btnConsultarProdutosInventario: TBitBtn;
    QPesqForn: TFDQuery;
    QPesqFornid: TGuidField;
    QPesqFornnome: TWideStringField;
    DSPesqForn: TDataSource;
    QPesqMarcas: TFDQuery;
    QPesqMarcasid: TGuidField;
    QPesqMarcasdescricao: TWideStringField;
    DSPesMarcas: TDataSource;
    QProdutosfornecedor: TWideStringField;
    insertInventarioSQL: TFDCommand;
    insertItensSQL: TFDCommand;
    Label8: TLabel;
    updateQtdProdutosSQL: TFDCommand;
    BitBtn5: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormActivate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure QInventariosBeforeOpen(DataSet: TDataSet);
    procedure QInventariosAfterOpen(DataSet: TDataSet);
    procedure btConsultarClick(Sender: TObject);
    procedure btnNovoClick(Sender: TObject);
    procedure btNovoClick(Sender: TObject);
    procedure btnConsultarProdutosInventarioClick(Sender: TObject);
    procedure QProdutosBeforeOpen(DataSet: TDataSet);
    procedure cxGridDBTableView2DblClick(Sender: TObject);
    procedure grideTempCustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure btSalvarClick(Sender: TObject);
    procedure btVoltarClick(Sender: TObject);
    procedure QInventarioDetalheBeforeOpen(DataSet: TDataSet);
    procedure gridInventariosDBTableView1DblClick(Sender: TObject);
    procedure QInventarioDetalheAfterOpen(DataSet: TDataSet);
  private
    { Private declarations }
    function validarItensParaSalvar : Boolean;
    function validarItemsQuantidadeZero : boolean;
    procedure salvarInventario;
  public
    { Public declarations }
     uuidProduto : String;
     procedure inserirItemInventario;
  end;

var
  FormInventarios: TFormInventarios;

implementation

{$R *.dfm}

uses UDMPrincipal, UUltils;

procedure TFormInventarios.btnConsultarProdutosInventarioClick(Sender: TObject);
begin
  QProdutos.Close;
  QProdutos.Open;
end;

procedure TFormInventarios.btConsultarClick(Sender: TObject);
begin
  QInventarios.Close;
  QInventarios.Open;
end;

procedure TFormInventarios.btnNovoClick(Sender: TObject);
begin
  pcPrincipal.ActivePage := tsMovo;
  cbPesqForn.SetFocus;
end;

procedure TFormInventarios.btNovoClick(Sender: TObject);
begin
  if tempProdutos.RecordCount > 0 then
  begin
    if MessageDlg('Confirma abandonar invetário em andamento e recomeçar? Lembrando o que já  foi feito será perdido!' , mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      tempProdutos.EmptyDataSet;
  end;
end;

procedure TFormInventarios.btSalvarClick(Sender: TObject);
begin
  if not validarItensParaSalvar then
    MessageDlg('O invetário está vazio, informe pelo menos um item para criar o inventário', mtError, [mbok], 0)
  else
  begin
    if not validarItemsQuantidadeZero then
    begin
      if MessageDlg('Exite itens no inventário com a quantidade 0, deseja continuar com a criação do inventário?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
        salvarInventario;
    end
    else
    if MessageDlg('Confirma fechamento de inventário? Após essa operação o estoque dos produtos relacionados neste inventário serão atualizados conforme esse dados!', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      salvarInventario;

  end;
end;

procedure TFormInventarios.btVoltarClick(Sender: TObject);
begin
  dtInicio.Date := Now;
  dtFim.Date := Now;
  pcPrincipal.ActivePage := tsListagem;
  QInventarios.Close;
  QInventarios.Open;
end;

procedure TFormInventarios.cxGridDBTableView2DblClick(Sender: TObject);
begin
  inserirItemInventario;
end;

procedure TFormInventarios.FormActivate(Sender: TObject);
begin
  if WindowState <> wsMaximized then
    WindowState := wsMaximized;
  btSalvar.Enabled := DMPrincipal.temPermissao(DMPrincipal.INVENTARIO_SALVAR);
end;

procedure TFormInventarios.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TFormInventarios.FormDestroy(Sender: TObject);
begin
  FormInventarios := nil;
end;

procedure TFormInventarios.FormShow(Sender: TObject);
begin
    dtInicio.Date := Now;
    dtFim.Date := Now;
    tsDetalhes.TabVisible := false;
    pcPrincipal.ActivePage := tsListagem;
    QPesqForn.Open;
    QPesqMarcas.Open;
    QInventarios.Close;
    QInventarios.Open;
end;

procedure TFormInventarios.grideTempCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Item = grideTempqtd then
  begin
    if AViewInfo.GridRecord.Values[
      grideTempqtd.Index] > 0 then
      ACanvas.Font.Color := clBlue
    else
      ACanvas.Font.Color := clRed;
  end;
end;

procedure TFormInventarios.gridInventariosDBTableView1DblClick(Sender: TObject);
begin
  if (QInventarios.Active) and (QInventarios.RecordCount > 0) then
  begin
    QInventarioDetalhe.Close;
    QInventarioDetalhe.Open;
    pcPrincipal.ActivePage := tsDetalhes;
  end;
end;

procedure TFormInventarios.inserirItemInventario;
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
      tempProdutos.FieldByName('qtd').AsInteger := 0;
      tempProdutos.Post;
    end;

  end;
end;

procedure TFormInventarios.QInventarioDetalheAfterOpen(DataSet: TDataSet);
begin
  tsDetalhes.TabVisible := QInventarios.RecordCount > 0;
end;

procedure TFormInventarios.QInventarioDetalheBeforeOpen(DataSet: TDataSet);
begin
  QInventarioDetalhe.ParamByName('pid').AsGUID := QInventariosid.AsGuid;
end;

procedure TFormInventarios.QInventariosAfterOpen(DataSet: TDataSet);
begin
  tsDetalhes.TabVisible := QInventarios.RecordCount > 0;

end;

procedure TFormInventarios.QInventariosBeforeOpen(DataSet: TDataSet);
begin
  QInventarios.Params.ClearValues;
  if dtInicio.Text <> EmptyStr then
    QInventarios.ParamByName('pdataini').AsDate := dtInicio.Date;
  if dtFim.Text <> EmptyStr then
    QInventarios.ParamByName('pdatafim').AsDate := dtFim.Date;
end;

procedure TFormInventarios.QProdutosBeforeOpen(DataSet: TDataSet);
begin
  QProdutos.Params.ClearValues;
  if cbPesqForn.EditValue <> (Null) then
    QProdutos.ParamByName('pfornid').Value := cbPesqForn.EditValue;
  if cbPesqMarca.EditValue <> (Null) then
    QProdutos.ParamByName('pmarcaid').Value := cbPesqMarca.EditValue;
  if Trim(edtPesqDescricao.Text) <> EmptyStr then
     QProdutos.ParamByName('pdescricao').AsString := '%' + edtPesqDescricao.Text + '%';
  if uuidProduto <> EmptyStr then
     QProdutos.ParamByName('pid').AsGUID := StringToGUID(uuidProduto);
end;

procedure TFormInventarios.salvarInventario;
var
 uuid : String;
begin
  uuid := GerarUUID;
  try
    DMPrincipal.ConPostgres.StartTransaction;
    insertInventarioSQL.ParamByName('pid').AsGUID := StringToGUID(uuid);
    insertInventarioSQL.ParamByName('pdata_inventario').AsDate := Now;
    insertInventarioSQL.ParamByName('puser_id').AsInteger := DMPrincipal.userIdLoagado;
    insertInventarioSQL.Execute;
    tempProdutos.First;
    while not tempProdutos.Eof do
    begin
      insertItensSQL.ParamByName('pinventario_id').AsGUID := StringToGUID(uuid);
      insertItensSQL.ParamByName('pproduto_id').AsGUID := tempProdutosproduto_id.AsGuid;
      insertItensSQL.ParamByName('pqtd').AsInteger := tempProdutosqtd.AsInteger;
      insertItensSQL.Execute;
      updateQtdProdutosSQL.ParamByName('pqtd_estoque').AsInteger := tempProdutosqtd.AsInteger;
      updateQtdProdutosSQL.ParamByName('pid').AsGUID := tempProdutosproduto_id.AsGuid;
      updateQtdProdutosSQL.Execute;
      tempProdutos.Next;
    end;
    DMPrincipal.ConPostgres.Commit;
    ShowMessage('Invertário salvo com sucesso!');
    tempProdutos.EmptyDataSet;

  except
      on E: Exception do
    begin
      if DMPrincipal.ConPostgres.InTransaction then
        DMPrincipal.ConPostgres.Rollback;

      MessageDlg('Erro ao salvar o inventário:' + sLineBreak + E.Message, mtError, [mbOK], 0);
    end;
  end;

end;

function TFormInventarios.validarItemsQuantidadeZero: boolean;
begin
   Result := not tempProdutos.Locate('qtd', '0', []);
end;

function TFormInventarios.validarItensParaSalvar: Boolean;
var
  resultado : boolean;
begin
  resultado := true;
  if tempProdutos.RecordCount = 0 then
    resultado := false;
  Result := resultado;
end;

end.
