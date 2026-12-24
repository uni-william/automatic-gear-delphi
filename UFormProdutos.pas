unit UFormProdutos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, Data.DB, cxDBData, Vcl.StdCtrls, Vcl.Buttons,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.ExtCtrls, Vcl.ComCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxCurrencyEdit, cxLabel, cxCheckBox,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations;

type
  TFormProdutos = class(TForm)
    pcPrincipal: TPageControl;
    tsListagem: TTabSheet;
    gridProdutos: TcxGrid;
    gridProdutosDBTableView1: TcxGridDBTableView;
    gridProdutosLevel1: TcxGridLevel;
    Panel2: TPanel;
    btConsultar: TBitBtn;
    btnNovo: TBitBtn;
    BitBtn1: TBitBtn;
    tsCadastro: TTabSheet;
    Panel5: TPanel;
    btSalvar: TBitBtn;
    btVoltar: TBitBtn;
    btNovo: TBitBtn;
    BitBtn2: TBitBtn;
    Panel4: TPanel;
    Label2: TLabel;
    lblId: TLabel;
    Label4: TLabel;
    edtDescricao: TEdit;
    chAtivo: TCheckBox;
    QPesqForn: TFDQuery;
    Panel1: TPanel;
    Panel3: TPanel;
    DSPesqForn: TDataSource;
    Label1: TLabel;
    cbPesqForn: TcxLookupComboBox;
    QPesqMarcas: TFDQuery;
    DSPesMarcas: TDataSource;
    Label3: TLabel;
    cbPesqMarca: TcxLookupComboBox;
    Label5: TLabel;
    edtPesqDescricao: TEdit;
    QProdutos: TFDQuery;
    DSProdutos: TDataSource;
    gridProdutosDBTableView1descricao: TcxGridDBColumn;
    gridProdutosDBTableView1forncedor: TcxGridDBColumn;
    gridProdutosDBTableView1marca: TcxGridDBColumn;
    gridProdutosDBTableView1preco_compra: TcxGridDBColumn;
    gridProdutosDBTableView1markup: TcxGridDBColumn;
    gridProdutosDBTableView1preco_venda: TcxGridDBColumn;
    gridProdutosDBTableView1qtd_estoque: TcxGridDBColumn;
    gridProdutosDBTableView1qtd_estoque_minimo: TcxGridDBColumn;
    gridProdutosDBTableView1ativo: TcxGridDBColumn;
    chPesqAtivos: TCheckBox;
    Label6: TLabel;
    cbFornecedor: TcxLookupComboBox;
    Label7: TLabel;
    cbMarca: TcxLookupComboBox;
    Label8: TLabel;
    edtPrecoCompra: TcxCurrencyEdit;
    Label9: TLabel;
    edtMarkup: TcxCurrencyEdit;
    Label10: TLabel;
    edtPrecoVenda: TcxCurrencyEdit;
    Label12: TLabel;
    edtEstoqueMinimo: TEdit;
    Label14: TLabel;
    lblEstoque: TLabel;
    QFornecedor: TFDQuery;
    DSFornecedor: TDataSource;
    QMarca: TFDQuery;
    DSMarca: TDataSource;
    QFornecedorid: TGuidField;
    QFornecedornome: TWideStringField;
    QMarcaid: TGuidField;
    QMarcadescricao: TWideStringField;
    QPesqFornid: TGuidField;
    QPesqFornnome: TWideStringField;
    QPesqMarcasid: TGuidField;
    QPesqMarcasdescricao: TWideStringField;
    insertSQL: TFDCommand;
    updaSQL: TFDCommand;
    procedure FormActivate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure QProdutosBeforeOpen(DataSet: TDataSet);
    procedure btConsultarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure edtPrecoCompraPropertiesEditValueChanged(Sender: TObject);
    procedure btnNovoClick(Sender: TObject);
    procedure btNovoClick(Sender: TObject);
    procedure btVoltarClick(Sender: TObject);
    procedure gridProdutosDBTableView1DblClick(Sender: TObject);
    procedure btSalvarClick(Sender: TObject);
    procedure gridProdutosDBTableView1CustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
  private
    { Private declarations }
    procedure novoProduto;
    function validarCampos : boolean;
    procedure inserirProduto;
    procedure atualizarProduto;
    procedure carregarProduto;
    procedure alterarCorQtdEstoque;
    function validaQtdEstoqueParaMinimo(estoque, minimo : Integer) : Boolean;
  public
    { Public declarations }
  end;

var
  FormProdutos: TFormProdutos;

implementation

{$R *.dfm}

uses UDMPrincipal, UUltils, UFormInventarios;



procedure TFormProdutos.btConsultarClick(Sender: TObject);
begin
  QProdutos.Close;
  QProdutos.Open;
end;

procedure TFormProdutos.btnNovoClick(Sender: TObject);
begin
  novoProduto;
  pcPrincipal.ActivePage := tsCadastro;
end;

procedure TFormProdutos.btNovoClick(Sender: TObject);
begin
  novoProduto;
end;

procedure TFormProdutos.btSalvarClick(Sender: TObject);
begin
  if validarCampos then
    if lblId.Caption = EmptyStr then
      inserirProduto
    else
      atualizarProduto;
end;

procedure TFormProdutos.btVoltarClick(Sender: TObject);
begin
  QProdutos.Close;
  pcPrincipal.ActivePage := tsListagem;
  novoProduto;
end;

procedure TFormProdutos.edtPrecoCompraPropertiesEditValueChanged(
  Sender: TObject);
begin
  if edtPrecoCompra.EditValue <> (Null) and edtMarkup.EditValue <> (Null) then
    edtPrecoVenda.Value := edtPrecoCompra.Value + (edtPrecoCompra.Value * edtMarkup.Value /100);

end;

procedure TFormProdutos.FormActivate(Sender: TObject);
begin
  if WindowState <> wsMaximized then
    WindowState := wsMaximized;
  btSalvar.Enabled := DMPrincipal.temPermissao(DMPrincipal.PRODUTO_SALVAR);
end;

procedure TFormProdutos.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TFormProdutos.FormDestroy(Sender: TObject);
begin
  FormProdutos := nil;
end;

procedure TFormProdutos.FormShow(Sender: TObject);
begin
  QPesqForn.Open;
  QPesqMarcas.Open;
  QFornecedor.Open;
  QMarca.Open;
end;

procedure TFormProdutos.gridProdutosDBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Item = gridProdutosDBTableView1qtd_estoque then
  begin
    if AViewInfo.GridRecord.Values[gridProdutosDBTableView1qtd_estoque.Index] <=
       AViewInfo.GridRecord.Values[gridProdutosDBTableView1qtd_estoque_minimo.Index] then
      ACanvas.Font.Color := clRed
    else
      ACanvas.Font.Color := clBlue;
  end;
end;

procedure TFormProdutos.gridProdutosDBTableView1DblClick(Sender: TObject);
begin
  carregarProduto;
end;

procedure TFormProdutos.QProdutosBeforeOpen(DataSet: TDataSet);
begin
  QProdutos.Params.ClearValues;
  if cbPesqForn.EditValue <> (Null) then
    QProdutos.ParamByName('pfornid').Value := cbPesqForn.EditValue;
  if cbPesqMarca.EditValue <> (Null) then
    QProdutos.ParamByName('pmarcaid').Value := cbPesqMarca.EditValue;
  if Trim(edtPesqDescricao.Text) <> EmptyStr then
     QProdutos.ParamByName('pdescricao').AsString := '%' + edtPesqDescricao.Text + '%';
  if chPesqAtivos.Checked then
    QProdutos.ParamByName('pativo').AsBoolean := True;


end;

procedure TFormProdutos.novoProduto;
begin
  lblId.Caption := '';
  cbFornecedor.EditValue := (Null);
  cbMarca.EditValue := (Null);
  edtDescricao.Clear;
  edtPrecoCompra.Clear;
  edtMarkup.Clear;
  edtPrecoVenda.Clear;
  edtEstoqueMinimo.Clear;
  lblEstoque.Caption := '0';
  chAtivo.Checked := True;
  lblEstoque.Font.Color := clBtnFace;
end;

procedure TFormProdutos.carregarProduto;
begin
  if QProdutos.Active and (QProdutos.RecordCount > 0) then
  begin
    lblId.Caption := Copy(GUIDToString(QProdutos.FieldByName('id').AsGuid), 2, 36);
    cbFornecedor.EditValue := QProdutos.FieldByName('fornecedor_id').Value;
    cbMarca.EditValue := QProdutos.FieldByName('marca_id').Value;
    edtDescricao.Text := QProdutos.FieldByName('descricao').AsString;
    edtPrecoCompra.Value := QProdutos.FieldByName('preco_compra').AsFloat;
    edtMarkup.Value := QProdutos.FieldByName('markup').AsFloat;
    edtPrecoVenda.Value := QProdutos.FieldByName('preco_venda').AsFloat;
    edtEstoqueMinimo.Text := QProdutos.FieldByName('qtd_estoque_minimo').AsString;
    lblEstoque.Caption := QProdutos.FieldByName('qtd_estoque').AsString;
    chAtivo.Checked := QProdutos.FieldByName('ativo').AsBoolean;
    alterarCorQtdEstoque;
    pcPrincipal.ActivePage := tsCadastro;

  end;
end;

procedure TFormProdutos.alterarCorQtdEstoque;
begin
  if validaQtdEstoqueParaMinimo(StrToInt(lblEstoque.Caption), StrToInt(edtEstoqueMinimo.Text)) then
    lblEstoque.Font.Color := clBlue
  else
    lblEstoque.Font.Color := clRed;
end;

procedure TFormProdutos.atualizarProduto;
begin
  updaSQL.ParamByName('PID').AsGUID := StringToGUID('{' + lblId.Caption + '}');
  updaSQL.ParamByName('PMARCA_ID').Value := cbMarca.EditValue;
  updaSQL.ParamByName('PFORNECEDOR_ID').Value := cbFornecedor.EditValue;
  updaSQL.ParamByName('PDESCRICAO').AsString := edtDescricao.Text;
  updaSQL.ParamByName('PPRECO_COMPRA').AsFloat := edtPrecoCompra.Value;
  updaSQL.ParamByName('PMARKUP').AsFloat := edtMarkup.Value;
  updaSQL.ParamByName('PQTD_ESTOQUE_MINIMO').AsInteger := StrToInt(edtEstoqueMinimo.Text);
  updaSQL.ParamByName('PATIVO').AsBoolean := chAtivo.Checked;
  updaSQL.Execute;
  alterarCorQtdEstoque;
  ShowMessage('Produto atualizado com sucesso!');
end;

procedure TFormProdutos.inserirProduto;
var
 uuid : String;
begin
  uuid := GerarUUID;
  insertSQL.ParamByName('PID').AsGUID := StringToGUID(uuid);
  insertSQL.ParamByName('PMARCA_ID').Value := cbMarca.EditValue;
  insertSQL.ParamByName('PFORNECEDOR_ID').Value := cbFornecedor.EditValue;
  insertSQL.ParamByName('PDESCRICAO').AsString := edtDescricao.Text;
  insertSQL.ParamByName('PPRECO_COMPRA').AsFloat := edtPrecoCompra.Value;
  insertSQL.ParamByName('PMARKUP').AsFloat := edtMarkup.Value;
  insertSQL.ParamByName('PQTD_ESTOQUE_MINIMO').AsInteger := StrToInt(edtEstoqueMinimo.Text);
  insertSQL.ParamByName('PATIVO').AsBoolean := chAtivo.Checked;
  insertSQL.Execute;
  lblId.Caption := Copy(uuid, 2, 36);
  alterarCorQtdEstoque;
  ShowMessage('Produto salvo com sucesso!');
  if MessageDlg('Quando um produto novo é criado, o mesmo não possui estoque. É recomendado que se faça um inventário para ajustar o estoque inicial. Você deseja fazer esse invetário?', mtWarning, [mbYes, mbNo], 0) = mrYes then
  begin
    if not Assigned(FormInventarios) then
      FormInventarios := TFormInventarios.Create(Self);
    FormInventarios.Show;
    FormInventarios.uuidProduto := uuid;
    FormInventarios.QProdutos.Close;
    FormInventarios.QProdutos.Open;
    FormInventarios.inserirItemInventario;
    FormInventarios.uuidProduto := '';
    FormInventarios.pcPrincipal.ActivePage := FormInventarios.tsMovo;
    FormInventarios.BringToFront;
    FormInventarios.SetFocus;

  end;


end;



function TFormProdutos.validaQtdEstoqueParaMinimo(estoque,
  minimo: Integer): Boolean;
begin
  Result := estoque > minimo;
end;

function TFormProdutos.validarCampos: boolean;
var
  resultado : Boolean;
  defalutMsg, camposMsg: String;
begin
  defalutMsg := 'Os seguintes campos são obrigatórios: ' + #13 + #13;
  camposMsg := '';
  resultado := true;

  if cbFornecedor.EditValue = (Null) then
  begin
    camposMsg := camposMsg + 'Fornecedor' + #13;
    resultado := false;
  end;

  if cbMarca.EditValue = (Null) then
  begin
    camposMsg := camposMsg + 'Marca' + #13;
    resultado := false;
  end;

  if trim(edtDescricao.Text) = EmptyStr then
  begin
    camposMsg := camposMsg + 'Descrição' + #13;
    resultado := false;
  end;

  if cbFornecedor.EditValue = (Null) then
    cbFornecedor.SetFocus
  else if cbMarca.EditValue = (Null) then
    cbMarca.SetFocus
  else if trim(edtDescricao.Text) = EmptyStr then
    edtDescricao.SetFocus;

  if camposMsg <> '' then
  begin
      MessageDlg(defalutMsg + camposMsg, mtWarning, [mbOK], 0);
  end;

  Result := resultado;

end;

end.
