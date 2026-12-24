unit UFormFornecedores;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, Data.DB, cxDBData, cxCheckBox, cxLabel,
  Vcl.StdCtrls, Vcl.ComCtrls, Vcl.Mask, Vcl.Buttons, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, Vcl.ExtCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.Stan.Param, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations;

type
  TFormFornecedores = class(TForm)
    pcPrincipal: TPageControl;
    tsListagem: TTabSheet;
    Panel1: TPanel;
    Label1: TLabel;
    rgFiltro: TRadioGroup;
    edtFiltro: TEdit;
    chAtivos: TCheckBox;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1ativo: TcxGridDBColumn;
    cxGrid1DBTableView1documento: TcxGridDBColumn;
    cxGrid1DBTableView1nome: TcxGridDBColumn;
    cxGrid1DBTableView1logradouro: TcxGridDBColumn;
    cxGrid1DBTableView1numero: TcxGridDBColumn;
    cxGrid1DBTableView1bairro: TcxGridDBColumn;
    cxGrid1DBTableView1cep: TcxGridDBColumn;
    cxGrid1DBTableView1email: TcxGridDBColumn;
    cxGrid1DBTableView1telefone: TcxGridDBColumn;
    cxGrid1DBTableView1tipo_pessoa: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    Panel2: TPanel;
    btConsultar: TBitBtn;
    btnNovo: TBitBtn;
    BitBtn1: TBitBtn;
    tsCadastro: TTabSheet;
    Panel4: TPanel;
    Label2: TLabel;
    lblId: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label16: TLabel;
    edtDocumento: TMaskEdit;
    edtNome: TEdit;
    edtLog: TEdit;
    edtNumero: TEdit;
    edtBairro: TEdit;
    edtCep: TMaskEdit;
    edtCidade: TEdit;
    cbEstado: TComboBox;
    edtDataCadastro: TDateTimePicker;
    chAtivo: TCheckBox;
    edtEmail: TEdit;
    edtTelefone: TEdit;
    rbFisica: TRadioButton;
    rbJuridica: TRadioButton;
    Panel5: TPanel;
    btSalvar: TBitBtn;
    btVoltar: TBitBtn;
    btNovo: TBitBtn;
    BitBtn2: TBitBtn;
    insertSQL: TFDCommand;
    updaSQL: TFDCommand;
    QFornecedores: TFDQuery;
    DSFornecedore: TDataSource;
    procedure btConsultarClick(Sender: TObject);
    procedure btnNovoClick(Sender: TObject);
    procedure cxGrid1DBTableView1DblClick(Sender: TObject);
    procedure rbFisicaClick(Sender: TObject);
    procedure rbJuridicaClick(Sender: TObject);
    procedure btSalvarClick(Sender: TObject);
    procedure btNovoClick(Sender: TObject);
    procedure btVoltarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
    procedure novoFornecedor;
    function validarCampos : boolean;
    procedure inserirFornecedor;
    procedure atualizarFornecedor;
    procedure carregarFornecedor;
    function validarDocumento(documento : String) : String;
  public
    { Public declarations }
  end;

var
  FormFornecedores: TFormFornecedores;

implementation

{$R *.dfm}

uses UDMPrincipal, UUltils;

{ TFormFornecedores }

procedure TFormFornecedores.atualizarFornecedor;
begin
  updaSQL.ParamByName('pid').AsGUID := StringToGUID('{' + lblId.Caption + '}');
  updaSQL.ParamByName('pdocumento').AsString := edtDocumento.Text;
  updaSQL.ParamByName('pnome').AsString := edtNome.Text;
  updaSQL.ParamByName('plogradouro').AsString := edtLog.Text;
  updaSQL.ParamByName('pnumero').AsString := edtNumero.Text;
  updaSQL.ParamByName('pbairro').AsString := edtBairro.Text;
  updaSQL.ParamByName('pcep').AsString := edtCep.Text;
  updaSQL.ParamByName('pcidade').AsString := edtCidade.Text;
  updaSQL.ParamByName('pestado').AsString := cbEstado.Text;
  updaSQL.ParamByName('pativo').AsBoolean := chAtivo.Checked;
  updaSQL.ParamByName('pemail').AsString := edtEmail.Text;
  updaSQL.ParamByName('ptelefone').AsString := edtTelefone.Text;
  if rbFisica.Checked then
    updaSQL.ParamByName('ppessoa').AsString := 'F'
  else
    updaSQL.ParamByName('ppessoa').AsString := 'J';
  updaSQL.Execute;
  ShowMessage('Fornecedor atualizado com sucesso!');
end;

procedure TFormFornecedores.btConsultarClick(Sender: TObject);
begin
  QFornecedores.Close;
  QFornecedores.ParamByName('pdocumento').Clear;
  QFornecedores.ParamByName('pnome').Clear;
  QFornecedores.ParamByName('pativo').Clear;

  if trim(edtFiltro.Text) <> EmptyStr then
  begin
    if rgFiltro.ItemIndex = 0 then
      QFornecedores.ParamByName('pdocumento').AsString := edtFiltro.Text
    else
      QFornecedores.ParamByName('pnome').AsString := '%' + edtFiltro.Text + '%';
  end;
  if chAtivos.Checked = true then
    QFornecedores.ParamByName('pativo').AsBoolean := True;

  QFornecedores.Open;
end;

procedure TFormFornecedores.btnNovoClick(Sender: TObject);
begin
  pcPrincipal.ActivePage := tsCadastro;
  novoFornecedor;
end;

procedure TFormFornecedores.btNovoClick(Sender: TObject);
begin
  novoFornecedor;
end;

procedure TFormFornecedores.btSalvarClick(Sender: TObject);
begin
  if validarCampos then
    if lblId.Caption = EmptyStr then
      inserirFornecedor
    else
      atualizarFornecedor;
end;

procedure TFormFornecedores.btVoltarClick(Sender: TObject);
begin
  QFornecedores.Close;
  pcPrincipal.ActivePage := tsListagem;
  novoFornecedor;
end;

procedure TFormFornecedores.carregarFornecedor;
begin
  if QFornecedores.Active and (QFornecedores.RecordCount > 0) then
  begin
    lblId.Caption := Copy(GUIDToString(QFornecedores.FieldByName('id').AsGuid), 2, 36);

    if  QFornecedores.FieldByName('tipo_pessoa').AsString = 'F' then
    begin
      rbFisica.Checked := true;
      edtDocumento.EditMask := '999.999.999-99;0;_';
    end
    else
    begin
      rbJuridica.Checked := true;
      edtDocumento.EditMask := '99.999.999/9999-99;0;_';
    end;

    edtDocumento.Text := QFornecedores.FieldByName('documento').AsString;
    edtNome.Text := QFornecedores.FieldByName('nome').AsString;
    edtLog.Text := QFornecedores.FieldByName('logradouro').AsString;
    edtNumero.Text := QFornecedores.FieldByName('numero').AsString;
    edtBairro.Text := QFornecedores.FieldByName('bairro').AsString;
    edtCep.Text := QFornecedores.FieldByName('cep').AsString;
    edtCidade.Text := QFornecedores.FieldByName('cidade').AsString;
    cbEstado.Text :=  QFornecedores.FieldByName('estado').AsString;
    edtDataCadastro.DateTime := QFornecedores.FieldByName('data_cadastro').AsDateTime;
    chAtivo.Checked := QFornecedores.FieldByName('ativo').AsBoolean;
    edtEmail.Text := QFornecedores.FieldByName('email').AsString;
    edtTelefone.Text := QFornecedores.FieldByName('telefone').AsString;
    pcPrincipal.ActivePage := tsCadastro;
  end;

end;

procedure TFormFornecedores.cxGrid1DBTableView1DblClick(Sender: TObject);
begin
  carregarFornecedor;
end;

procedure TFormFornecedores.FormActivate(Sender: TObject);
begin
  if WindowState <> wsMaximized then
    WindowState := wsMaximized;
  btSalvar.Enabled := DMPrincipal.temPermissao(DMPrincipal.FORNECEDOR_SALVAR);
end;

procedure TFormFornecedores.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TFormFornecedores.FormDestroy(Sender: TObject);
begin
  FormFornecedores := nil;
end;

procedure TFormFornecedores.inserirFornecedor;
var
 uuid : String;
begin
  uuid := GerarUUID;
  insertSQL.ParamByName('pid').AsGUID := StringToGUID(uuid);
  insertSQL.ParamByName('pdocumento').AsString := edtDocumento.Text;
  insertSQL.ParamByName('pnome').AsString := edtNome.Text;
  insertSQL.ParamByName('plogradouro').AsString := edtLog.Text;
  insertSQL.ParamByName('pnumero').AsString := edtNumero.Text;
  insertSQL.ParamByName('pbairro').AsString := edtBairro.Text;
  insertSQL.ParamByName('pcep').AsString := edtCep.Text;
  insertSQL.ParamByName('pcidade').AsString := edtCidade.Text;
  insertSQL.ParamByName('pestado').AsString := cbEstado.Text;
  edtDataCadastro.DateTime := Now;
  insertSQL.ParamByName('pativo').AsBoolean := chAtivo.Checked;
  insertSQL.ParamByName('pemail').AsString := edtEmail.Text;
  insertSQL.ParamByName('ptelefone').AsString := edtTelefone.Text;
  if rbFisica.Checked then
    insertSQL.ParamByName('ppessoa').AsString := 'F'
  else
    insertSQL.ParamByName('ppessoa').AsString := 'J';
  insertSQL.Execute;
  lblId.Caption := Copy(uuid, 2, 36);
  ShowMessage('Fornecedor salvo com sucesso!');

end;

procedure TFormFornecedores.novoFornecedor;
begin
  lblId.Caption := '';
  rbFisica.Checked := true;
  edtDocumento.Clear;
  edtDocumento.EditMask := '999.999.999-99;0;_';
  edtNome.Clear;
  edtLog.Clear;
  edtNumero.Clear;
  edtBairro.Clear;
  edtCep.Clear;
  edtCidade.Clear;
  cbEstado.ItemIndex := 3;
  chAtivo.Checked := true;
  edtDataCadastro.DateTime := Now;
  edtEmail.Clear;
  edtTelefone.Clear;
end;

procedure TFormFornecedores.rbFisicaClick(Sender: TObject);
begin
  edtDocumento.EditMask := '999.999.999-99;0;_';
end;

procedure TFormFornecedores.rbJuridicaClick(Sender: TObject);
begin
  edtDocumento.EditMask := '99.999.999/9999-99;0;_';
end;

function TFormFornecedores.validarCampos: boolean;
var
  resultado : Boolean;
  defalutMsg, camposMsg: String;
begin
  defalutMsg := 'Os seguintes campos são obrigatórios: ' + #13 + #13;
  camposMsg := '';
  resultado := true;
  if trim(validarDocumento(edtDocumento.Text)) = EmptyStr then
  begin
    camposMsg := camposMsg + 'CPF/CNPJ' + #13;
    resultado := false;
  end;

  if trim(edtNome.Text) = EmptyStr then
  begin
    camposMsg := camposMsg + 'Nome' + #13;
    resultado := false;
  end;

  if trim(edtDocumento.Text) = EmptyStr then
    edtDocumento.SetFocus
  else if trim(edtNome.Text) = EmptyStr then
    edtNome.SetFocus;

  if camposMsg <> '' then
  begin
      MessageDlg(defalutMsg + camposMsg, mtWarning, [mbOK], 0);
  end;

  Result := resultado;

end;

function TFormFornecedores.validarDocumento(documento: String): String;
var
  newDoc : String;
begin
   newDoc := documento.Replace('.', '');
   newDoc := newDoc.Replace('-', '');
   newDoc := newDoc.Replace('/', '');
   Result := newDoc;
end;

end.
