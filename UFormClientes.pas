unit UFormClientes;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.Buttons, Data.DB, Vcl.Grids, Vcl.DBGrids, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.Mask, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxCheckBox, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxLabel;

type
  TFormClientes = class(TForm)
    pcPrincipal: TPageControl;
    tsListagem: TTabSheet;
    tsCadastro: TTabSheet;
    Panel1: TPanel;
    Label1: TLabel;
    rgFiltro: TRadioGroup;
    edtFiltro: TEdit;
    DSClientes: TDataSource;
    QClientes: TFDQuery;
    Panel4: TPanel;
    Label2: TLabel;
    lblId: TLabel;
    Label3: TLabel;
    edtDocumento: TMaskEdit;
    Label4: TLabel;
    edtNome: TEdit;
    Label5: TLabel;
    edtLog: TEdit;
    Label6: TLabel;
    edtNumero: TEdit;
    Label7: TLabel;
    edtBairro: TEdit;
    Label8: TLabel;
    edtCep: TMaskEdit;
    Label9: TLabel;
    edtCidade: TEdit;
    Label10: TLabel;
    cbEstado: TComboBox;
    Label11: TLabel;
    edtDataCadastro: TDateTimePicker;
    chAtivo: TCheckBox;
    insertSQL: TFDCommand;
    updaSQL: TFDCommand;
    Label12: TLabel;
    edtEmail: TEdit;
    Label13: TLabel;
    edtTelefone: TEdit;
    chAtivos: TCheckBox;
    Label16: TLabel;
    rbFisica: TRadioButton;
    rbJuridica: TRadioButton;
    Panel5: TPanel;
    btSalvar: TBitBtn;
    btVoltar: TBitBtn;
    btNovo: TBitBtn;
    BitBtn2: TBitBtn;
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
    procedure btConsultarClick(Sender: TObject);
    procedure btnNovoClick(Sender: TObject);
    procedure btVoltarClick(Sender: TObject);
    procedure btSalvarClick(Sender: TObject);
    procedure btNovoClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure rbFisicaClick(Sender: TObject);
    procedure rbJuridicaClick(Sender: TObject);
    procedure cxGrid1DBTableView1DblClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
    procedure novoCliente;
    function validarCampos : boolean;
    procedure inserirCliente;
    procedure atualizarCliente;
    procedure carregarCliente;
    function validarDocumento(documento : String) : String;
  public
    { Public declarations }
  end;

var
  FormClientes: TFormClientes;

implementation

{$R *.dfm}

uses UDMPrincipal, UUltils;


procedure TFormClientes.btConsultarClick(Sender: TObject);
begin
  QClientes.Close;
  QClientes.ParamByName('pdocumento').Clear;
  QClientes.ParamByName('pnome').Clear;
  QClientes.ParamByName('pativo').Clear;

  if trim(edtFiltro.Text) <> EmptyStr then
  begin
    if rgFiltro.ItemIndex = 0 then
      QClientes.ParamByName('pdocumento').AsString := edtFiltro.Text
    else
      QClientes.ParamByName('pnome').AsString := '%' + edtFiltro.Text + '%';
  end;
  if chAtivos.Checked = true then
    QClientes.ParamByName('pativo').AsBoolean := True;

  QClientes.Open;

end;

procedure TFormClientes.btnNovoClick(Sender: TObject);
begin
  pcPrincipal.ActivePage := tsCadastro;
  novoCliente;
end;

procedure TFormClientes.btNovoClick(Sender: TObject);
begin
  novoCliente;
end;

procedure TFormClientes.btSalvarClick(Sender: TObject);
begin
  if validarCampos then
    if lblId.Caption = EmptyStr then
      inserirCliente
    else
      atualizarCliente;
end;

procedure TFormClientes.btVoltarClick(Sender: TObject);
begin
  QClientes.Close;
  pcPrincipal.ActivePage := tsListagem;
  novoCliente;
end;

procedure TFormClientes.carregarCliente;
begin
  if QClientes.Active and (QClientes.RecordCount > 0) then
  begin
    lblId.Caption := Copy(GUIDToString(QClientes.FieldByName('id').AsGuid), 2, 36);

    if  QClientes.FieldByName('tipo_pessoa').AsString = 'F' then
    begin
      rbFisica.Checked := true;
      edtDocumento.EditMask := '999.999.999-99;0;_';
    end
    else
    begin
      rbJuridica.Checked := true;
      edtDocumento.EditMask := '99.999.999/9999-99;0;_';
    end;

    edtDocumento.Text := QClientes.FieldByName('documento').AsString;
    edtNome.Text := QClientes.FieldByName('nome').AsString;
    edtLog.Text := QClientes.FieldByName('logradouro').AsString;
    edtNumero.Text := QClientes.FieldByName('numero').AsString;
    edtBairro.Text := QClientes.FieldByName('bairro').AsString;
    edtCep.Text := QClientes.FieldByName('cep').AsString;
    edtCidade.Text := QClientes.FieldByName('cidade').AsString;
    cbEstado.Text :=  QClientes.FieldByName('estado').AsString;
    edtDataCadastro.DateTime := QClientes.FieldByName('data_cadastro').AsDateTime;
    chAtivo.Checked := QClientes.FieldByName('ativo').AsBoolean;
    edtEmail.Text := QClientes.FieldByName('email').AsString;
    edtTelefone.Text := QClientes.FieldByName('telefone').AsString;
    pcPrincipal.ActivePage := tsCadastro;
  end;
end;

procedure TFormClientes.cxGrid1DBTableView1DblClick(Sender: TObject);
begin
  carregarCliente;
end;

procedure TFormClientes.FormActivate(Sender: TObject);
begin
  if WindowState <> wsMaximized then
    WindowState := wsMaximized;
  btSalvar.Enabled := DMPrincipal.temPermissao(DMPrincipal.CLIENTE_SALVAR);
end;

procedure TFormClientes.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TFormClientes.FormDestroy(Sender: TObject);
begin
  FormClientes := nil;
end;

procedure TFormClientes.FormShow(Sender: TObject);
begin
  novoCliente;
end;

procedure TFormClientes.inserirCliente;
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
  ShowMessage('Cliente salvo com sucesso!');

end;

procedure TFormClientes.atualizarCliente;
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
  ShowMessage('Cliente atualizado com sucesso!');
end;

procedure TFormClientes.novoCliente;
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

procedure TFormClientes.rbFisicaClick(Sender: TObject);
begin
  edtDocumento.EditMask := '999.999.999-99;0;_';
end;

procedure TFormClientes.rbJuridicaClick(Sender: TObject);
begin
  edtDocumento.EditMask := '99.999.999/9999-99;0;_';
end;

function TFormClientes.validarCampos: Boolean;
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

function TFormClientes.validarDocumento(documento: String): String;
var
  newDoc : String;
begin
   newDoc := documento.Replace('.', '');
   newDoc := newDoc.Replace('-', '');
   newDoc := newDoc.Replace('/', '');
   Result := newDoc;

end;

end.
