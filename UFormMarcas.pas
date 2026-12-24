unit UFormMarcas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Buttons,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error,
  FireDAC.Stan.Param, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations;

type
  TFormMarcas = class(TForm)
    Panel1: TPanel;
    btDelete: TBitBtn;
    btNovo: TBitBtn;
    BitBtn2: TBitBtn;
    Panel2: TPanel;
    Label1: TLabel;
    edtPesq: TEdit;
    insertSQL: TFDCommand;
    updaSQL: TFDCommand;
    QMarcas: TFDQuery;
    DSMarcas: TDataSource;
    dbGridMarcasDBTableView1: TcxGridDBTableView;
    dbGridMarcasLevel1: TcxGridLevel;
    dbGridMarcas: TcxGrid;
    dbGridMarcasDBTableView1descricao: TcxGridDBColumn;
    btSalvar: TBitBtn;
    deleteSQL: TFDCommand;
    Label2: TLabel;
    edtDescricao: TEdit;
    procedure FormShow(Sender: TObject);
    procedure DSMarcasDataChange(Sender: TObject; Field: TField);
    procedure btSalvarClick(Sender: TObject);
    procedure btNovoClick(Sender: TObject);
    procedure btDeleteClick(Sender: TObject);
    procedure edtPesqKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    procedure inserirMarca;
    procedure atualizarMarca;
    procedure novaMarca;
    procedure carregarMarca;
    procedure pesquisar;
  public
    { Public declarations }
  end;

var
  FormMarcas: TFormMarcas;
  sId : String;

implementation

{$R *.dfm}

uses UDMPrincipal, UUltils;

procedure TFormMarcas.atualizarMarca;
begin
  updaSQL.ParamByName('pid').AsGUID := StringToGUID(sId);
  updaSQL.ParamByName('pdescricao').AsString := edtDescricao.Text;
  updaSQL.Execute;
end;

procedure TFormMarcas.btSalvarClick(Sender: TObject);
begin
  if sId = '' then
  begin
    sId := GerarUUID;
    inserirMarca
  end
  else
    atualizarMarca;
  QMarcas.Refresh;
  if QMarcas.RecordCount > 0 then
    QMarcas.Locate('id', sId, []);

end;

procedure TFormMarcas.btNovoClick(Sender: TObject);
begin
  novaMarca;
end;

procedure TFormMarcas.btDeleteClick(Sender: TObject);
begin
  if sId <> '' then
  begin
    if MessageDlg('Deseja realmente excluir a marca ' + QMarcas.FieldByName('descricao').AsString + '?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
       deleteSQL.ParamByName('pid').AsGUID :=  StringToGUID(sId);
       deleteSQL.Execute;
       ShowMessage('Registro excluído com sucesso!');
       sId := '';
       QMarcas.Close;
       QMarcas.Open;
    end;
  end;
end;

procedure TFormMarcas.carregarMarca;
begin
  sId :=  GUIDToString(QMarcas.FieldByName('id').AsGuid);
  edtDescricao.Text := QMarcas.FieldByName('descricao').AsString;
end;

procedure TFormMarcas.DSMarcasDataChange(Sender: TObject; Field: TField);
begin
  carregarMarca;
end;

procedure TFormMarcas.edtPesqKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    Key := #0; // Evita o som de beep
    pesquisar;
  end;
end;

procedure TFormMarcas.FormShow(Sender: TObject);
begin
  QMarcas.Active := true;
  btSalvar.Enabled := DMPrincipal.temPermissao(DMPrincipal.MARCA_SALVAR);
  btDelete.Enabled := DMPrincipal.temPermissao(DMPrincipal.MARCA_EXCLUIR);
end;

procedure TFormMarcas.inserirMarca;
begin
  insertSQL.ParamByName('pid').AsGUID := StringToGUID(sId);
  insertSQL.ParamByName('pdescricao').AsString := edtDescricao.Text;
  insertSQL.Execute;

end;

procedure TFormMarcas.novaMarca;
begin
  edtDescricao.Clear;
  edtDescricao.SetFocus;
  sId := '';
end;

procedure TFormMarcas.pesquisar;
begin
  QMarcas.Close;
  QMarcas.ParamByName('pdescricao').AsString := trim('%' + edtPesq.Text + '%');
  QMarcas.Open;
end;

end.
