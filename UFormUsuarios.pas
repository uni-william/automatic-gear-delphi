unit UFormUsuarios;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  Vcl.ComCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.Mask, cxLabel, cxCheckBox, BCrypt;

type
  TFormUsuarios = class(TForm)
    pcPrincipal: TPageControl;
    tsListagem: TTabSheet;
    tsCadastro: TTabSheet;
    Panel2: TPanel;
    BitBtn1: TBitBtn;
    Panel1: TPanel;
    BitBtn2: TBitBtn;
    Panel3: TPanel;
    QUsuarios: TFDQuery;
    DSUsuarios: TDataSource;
    gridUsuarios: TcxGrid;
    tableUsuarios: TcxGridDBTableView;
    levelUsuarios: TcxGridLevel;
    tableUsuariosnome: TcxGridDBColumn;
    tableUsuariosemail: TcxGridDBColumn;
    tableUsuariosativo: TcxGridDBColumn;
    tableUsuarioscpf: TcxGridDBColumn;
    QUsuariosid: TIntegerField;
    QUsuariosnome: TWideStringField;
    QUsuariosemail: TWideStringField;
    QUsuariossenha: TWideStringField;
    QUsuariosativo: TBooleanField;
    QUsuariostrocar_senha: TBooleanField;
    QUsuarioscpf: TWideStringField;
    edtFiltro: TEdit;
    Label1: TLabel;
    btConsultar: TBitBtn;
    Label2: TLabel;
    edtNome: TEdit;
    Label3: TLabel;
    edtCpf: TMaskEdit;
    Label4: TLabel;
    edtEmail: TEdit;
    chkAtivo: TCheckBox;
    chkTrocarSenha: TCheckBox;
    btSalvar: TBitBtn;
    btNovo: TBitBtn;
    btVoltar: TBitBtn;
    btnNovo: TBitBtn;
    insertSQL: TFDCommand;
    updaSQL: TFDCommand;
    updateSenha: TFDCommand;
    Bevel1: TBevel;
    btResetSenha: TBitBtn;
    Bevel2: TBevel;
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure QUsuariosBeforeOpen(DataSet: TDataSet);
    procedure tableUsuariosDblClick(Sender: TObject);
    procedure btNovoClick(Sender: TObject);
    procedure btnNovoClick(Sender: TObject);
    procedure btConsultarClick(Sender: TObject);
    procedure btVoltarClick(Sender: TObject);
    procedure btSalvarClick(Sender: TObject);
    procedure btResetSenhaClick(Sender: TObject);
  private
    { Private declarations }
    iUsuario : Integer;
    cpfUsuario : String;
  public
    { Public declarations }
    procedure carregarUsuario;
    procedure limparUsuario;
    procedure salvarUsuario;
    procedure atualizarUsuario;
    procedure resetarSenha(idUsuario : Integer; sNovaSenha : String; bTrocarSenha : Boolean);
    function validarCampos : Boolean;
  end;

var
  FormUsuarios: TFormUsuarios;

implementation

{$R *.dfm}

uses UDMPrincipal;

procedure TFormUsuarios.atualizarUsuario;
begin
  updaSQL.ParamByName('pnome').AsString := edtNome.Text;
  updaSQL.ParamByName('pcpf').AsString := edtCpf.Text;
  updaSQL.ParamByName('pemail').AsString := edtEmail.Text;
  updaSQL.ParamByName('pativo').AsBoolean := chkAtivo.Checked;
  updaSQL.ParamByName('ptrocar_senha').AsBoolean := chkTrocarSenha.Checked;
  updaSQL.ParamByName('pid').AsInteger := iUsuario;
  updaSQL.Execute;
  ShowMessage('Registro atualizado com sucesso!')
end;

procedure TFormUsuarios.btConsultarClick(Sender: TObject);
begin
  QUsuarios.Close;
  QUsuarios.Open;
end;

procedure TFormUsuarios.btnNovoClick(Sender: TObject);
begin
  limparUsuario;
  pcPrincipal.ActivePage := tsCadastro;
end;

procedure TFormUsuarios.btNovoClick(Sender: TObject);
begin
  limparUsuario;
end;

procedure TFormUsuarios.btResetSenhaClick(Sender: TObject);
begin
  resetarSenha(iUsuario, cpfUsuario, True);
  ShowMessage('Senha resetada com sucesso');
  pcPrincipal.ActivePage := tsListagem;
end;

procedure TFormUsuarios.btSalvarClick(Sender: TObject);
begin
  if validarCampos then
  begin
    if iUsuario = 0 then
      salvarUsuario
    else
      atualizarUsuario;
    if QUsuarios.Active then
      QUsuarios.Refresh;
    pcPrincipal.ActivePage := tsListagem
  end;
end;

procedure TFormUsuarios.btVoltarClick(Sender: TObject);
begin
  pcPrincipal.ActivePage := tsListagem;
end;

procedure TFormUsuarios.carregarUsuario;
begin
  iUsuario := QUsuarios.FieldByName('id').AsInteger;
  cpfUsuario := QUsuarios.FieldByName('cpf').AsString;
  edtNome.Text :=  QUsuarios.FieldByName('nome').AsString;
  edtCpf.Text := QUsuarios.FieldByName('cpf').AsString;
  edtEmail.Text := QUsuarios.FieldByName('email').AsString;
  chkAtivo.Checked := QUsuarios.FieldByName('ativo').AsBoolean;
  chkTrocarSenha.Checked := QUsuarios.FieldByName('trocar_senha').AsBoolean;
  chkAtivo.Enabled := true;
  chkTrocarSenha.Enabled := true;
  btResetSenha.Enabled := (True) and (DMPrincipal.temPermissao(DMPrincipal.USUARIO_SALVAR));
end;

procedure TFormUsuarios.FormActivate(Sender: TObject);
begin
  if WindowState <> wsMaximized then
    WindowState := wsMaximized;
  btSalvar.Enabled := DMPrincipal.temPermissao(DMPrincipal.USUARIO_SALVAR);
  btResetSenha.Enabled := DMPrincipal.temPermissao(DMPrincipal.USUARIO_SALVAR);
end;

procedure TFormUsuarios.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TFormUsuarios.FormDestroy(Sender: TObject);
begin
  FormUsuarios := nil;
end;

procedure TFormUsuarios.FormShow(Sender: TObject);
begin
  QUsuarios.Open;
  limparUsuario;
  pcPrincipal.ActivePage := tsListagem;
end;

procedure TFormUsuarios.limparUsuario;
begin
  iUsuario := 0;
  cpfUsuario := '';
  edtNome.Clear;
  edtCpf.Clear;
  edtEmail.Clear;
  chkAtivo.Checked := true;
  chkAtivo.Enabled := false;
  chkTrocarSenha.Checked := true;
  chkTrocarSenha.Enabled := false;
  btResetSenha.Enabled := False;
end;

procedure TFormUsuarios.QUsuariosBeforeOpen(DataSet: TDataSet);
begin
  if edtFiltro.Text <> EmptyStr then
    QUsuarios.ParamByName('pnome').AsString := '%' + edtFiltro.Text + '%'
  else
    QUsuarios.ParamByName('pnome').Clear;
end;

procedure TFormUsuarios.resetarSenha(idUsuario : Integer; sNovaSenha : String; bTrocarSenha : Boolean);
var
  HashSenha: string;
begin
  HashSenha := TBCrypt.GenerateHash(sNovaSenha, 12);
  updateSenha.ParamByName('psenha').AsString := HashSenha;
  updateSenha.ParamByName('ptrocar_senha').AsBoolean := bTrocarSenha;
  updateSenha.ParamByName('pid').AsInteger := idUsuario;
  updateSenha.Execute;
end;

procedure TFormUsuarios.salvarUsuario;
var
  HashSenha: string;
begin
  insertSQL.ParamByName('pnome').AsString := edtNome.Text;
  insertSQL.ParamByName('pemail').AsString := edtEmail.Text;
  insertSQL.ParamByName('pcpf').AsString := edtCpf.Text;
  HashSenha := TBCrypt.GenerateHash(edtCpf.Text);
  insertSQL.ParamByName('psenha').AsString := HashSenha;
  insertSQL.Execute;
  ShowMessage('Registro salvo com sucesso!');

end;

procedure TFormUsuarios.tableUsuariosDblClick(Sender: TObject);
begin
  if (QUsuarios.Active = True) and (QUsuarios.RecordCount > 0)  then
  begin
    carregarUsuario;
    pcPrincipal.ActivePage := tsCadastro;
  end;
end;

function TFormUsuarios.validarCampos: Boolean;
var
  defaultMsg, campos : String;
begin
  defaultMsg := 'Campo(s) obrigatório(s)' + #13#13;
  campos := '';
  if edtNome.Text = EmptyStr then
    campos := campos + 'Nome' +  #13;

  if edtCpf.Text = EmptyStr then
    campos := campos + 'CPF' +  #13;

  if edtEmail.Text = EmptyStr then
    campos := campos + 'E-mail' +  #13;

  if edtNome.Text = EmptyStr then
    edtNome.SetFocus
  else if edtCpf.Text = EmptyStr then
    edtCpf.SetFocus
  else if edtEmail.Text = EmptyStr then
    edtEmail.SetFocus;

  if campos <> EmptyStr then
    MessageDlg(defaultMsg + campos, mtWarning, [mbOk], 0);


  Result := campos = EmptyStr;
end;

end.
