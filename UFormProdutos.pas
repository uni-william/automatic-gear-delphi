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
  cxDBLookupEdit, cxDBLookupComboBox, cxCurrencyEdit, cxLabel, cxCheckBox;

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
    Label11: TLabel;
    Label13: TLabel;
    edtDescricao: TEdit;
    edtDataCadastro: TDateTimePicker;
    chAtivo: TCheckBox;
    edtTelefone: TEdit;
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
    procedure FormActivate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure QProdutosBeforeOpen(DataSet: TDataSet);
    procedure btConsultarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure edtPrecoCompraPropertiesEditValueChanged(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormProdutos: TFormProdutos;

implementation

{$R *.dfm}

uses UDMPrincipal, UUltils;

procedure TFormProdutos.btConsultarClick(Sender: TObject);
begin
  QProdutos.Close;
  QProdutos.Open;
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

procedure TFormProdutos.QProdutosBeforeOpen(DataSet: TDataSet);
begin
  QProdutos.Params.ClearValues;
  if cbPesqForn.EditValue <> (Null) then
    QProdutos.ParamByName('pfornid').Value := cbPesqForn.EditValue;
  if cbPesqMarca.EditValue <> (Null) then
    QProdutos.ParamByName('pmarcaid').Value := cbPesqMarca.EditValue;
  if Trim(edtPesqDescricao.Text) <> EmptyStr then
     QProdutos.ParamByName('pdescricao').AsString := '%' + edtDescricao.Text + '%';
  if chPesqAtivos.Checked then
    QProdutos.ParamByName('pativo').AsBoolean := True;


end;

end.
