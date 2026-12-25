unit UFormPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Menus, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Vcl.Imaging.jpeg, Vcl.Imaging.pngimage, Vcl.ComCtrls;

type
  TFormPrincipal = class(TForm)
    MainMenu1: TMainMenu;
    Cadastro1: TMenuItem;
    mnuCliente: TMenuItem;
    N1: TMenuItem;
    N2: TMenuItem;
    mnuProdutos: TMenuItem;
    Operaes1: TMenuItem;
    mnuPedidos: TMenuItem;
    Panel1: TPanel;
    btclientes: TBitBtn;
    btprodutos: TBitBtn;
    btforncedores: TBitBtn;
    btpedidos: TBitBtn;
    btfinanceiro: TBitBtn;
    mnuMarcas: TMenuItem;
    mnuFonrcedores: TMenuItem;
    mnuEntradaProdutos: TMenuItem;
    mnuInventrio: TMenuItem;
    btInventario: TBitBtn;
    imPrincipal: TImage;
    mnuDashBoard: TMenuItem;
    btEntrada: TBitBtn;
    Financeiro1: TMenuItem;
    mnuContasaReceber: TMenuItem;
    mnuEmpresa: TMenuItem;
    mnuConfig: TMenuItem;
    mnuUsuario: TMenuItem;
    mnuPerfis: TMenuItem;
    mnuPermissoes: TMenuItem;
    mnuUsuarioPerfil: TMenuItem;
    mnuPerfisPermissoes: TMenuItem;
    mnuDespsas: TMenuItem;
    stPrincipal: TStatusBar;
    mnuLogout: TMenuItem;
    mnuLancDespesas: TMenuItem;
    btLancDespesa: TBitBtn;
    mnuFluxoCaixa: TMenuItem;
    btFluxoCaixa: TBitBtn;
    mnuTrocarSenha: TMenuItem;
    procedure mnuClienteClick(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure mnuMarcasClick(Sender: TObject);
    procedure mnuFonrcedoresClick(Sender: TObject);
    procedure mnuProdutosClick(Sender: TObject);
    procedure mnuInventrioClick(Sender: TObject);
    procedure mnuPedidosClick(Sender: TObject);
    procedure mnuDashBoardClick(Sender: TObject);
    procedure mnuContasaReceberClick(Sender: TObject);
    procedure mnuEntradaProdutosClick(Sender: TObject);
    procedure mnuEmpresaClick(Sender: TObject);
    procedure mnuUsuarioClick(Sender: TObject);
    procedure mnuPerfisClick(Sender: TObject);
    procedure mnuPermissoesClick(Sender: TObject);
    procedure mnuUsuarioPerfilClick(Sender: TObject);
    procedure mnuPerfisPermissoesClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure mnuDespsasClick(Sender: TObject);
    procedure mnuLogoutClick(Sender: TObject);
    procedure mnuLancDespesasClick(Sender: TObject);
    procedure mnuFluxoCaixaClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure mnuTrocarSenhaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure habiliarBotoesPermissao;
  end;

var
  FormPrincipal: TFormPrincipal;

implementation

{$R *.dfm}

uses UFormClientes, UDMPrincipal, UFormMarcas, UFormFornecedores, UFormProdutos,
  UFormInventarios, UFormPedidos, UDashBoard, UFormEntrada,
  UFormPedidosAReceber, UFormEmpresa, UFormUsuarios, UFormPerfis,
  UFormPermissoes, UFormUsuarioPerfil, UFormPerfilPermissao, UFormLogin,
  UFormDespsas, UFormLancDespesa, UFormFluxoCaixa;

procedure TFormPrincipal.FormActivate(Sender: TObject);
begin
  mnuTrocarSenha.Enabled := DMPrincipal.userIdLoagado <> 0;
end;

procedure TFormPrincipal.FormShow(Sender: TObject);
begin
  FormLogin := TFormLogin.Create(nil);
  try
    FormLogin.ShowModal;
  finally
    FormLogin.Free;
    FormLogin := nil;
  end;
  if DMPrincipal.temPermissao(DMPrincipal.DASHBOARD_VISUALIZAR) then
  begin
    if not Assigned(FormDashBoard) then
      FormDashBoard := TFormDashBoard.Create(Self);

    FormDashBoard.Show;
    FormDashBoard.BringToFront;
    FormDashBoard.SetFocus;
  end;
end;

procedure TFormPrincipal.habiliarBotoesPermissao;
begin
  mnuCliente.Enabled := DMPrincipal.temPermissao(DMPrincipal.CLIENTE_VISUALIZAR);
  btclientes.Enabled := DMPrincipal.temPermissao(DMPrincipal.CLIENTE_VISUALIZAR);
  mnuFonrcedores.Enabled := DMPrincipal.temPermissao(DMPrincipal.FORNECEDOR_VISUALIZAR);
  btforncedores.Enabled := DMPrincipal.temPermissao(DMPrincipal.FORNECEDOR_VISUALIZAR);
  mnuMarcas.Enabled := DMPrincipal.temPermissao(DMPrincipal.MARCA_VISUALIZAR);
  mnuProdutos.Enabled := DMPrincipal.temPermissao(DMPrincipal.PRODUTO_VISUALIZAR);
  btprodutos.Enabled := DMPrincipal.temPermissao(DMPrincipal.PRODUTO_VISUALIZAR);
  mnuEmpresa.Enabled := DMPrincipal.temPermissao(DMPrincipal.EMPRESA_VISUALIZAR);
  mnuPedidos.Enabled := DMPrincipal.temPermissao(DMPrincipal.PEDIDO_VISUALIZAR);
  mnuEntradaProdutos.Enabled := DMPrincipal.temPermissao(DMPrincipal.EMPRESA_VISUALIZAR);
  mnuInventrio.Enabled := DMPrincipal.temPermissao(DMPrincipal.INVENTARIO_VISUALIZAR);
  btpedidos.Enabled := DMPrincipal.temPermissao(DMPrincipal.PEDIDO_VISUALIZAR);
  mnuDashBoard.Enabled := DMPrincipal.temPermissao(DMPrincipal.DASHBOARD_VISUALIZAR);
  mnuDespsas.Enabled := DMPrincipal.temPermissao(DMPrincipal.DESPESA_VISUALIZAR);
  mnuContasaReceber.Enabled := DMPrincipal.temPermissao(DMPrincipal.CONTAS_RECEBER_VISUALIZAR);
  mnuUsuario.Enabled := DMPrincipal.temPermissao(DMPrincipal.USUARIO_VISUALIZAR);
  mnuPerfis.Enabled := DMPrincipal.temPermissao(DMPrincipal.PERFIL_VISUALIZAR);
  mnuPermissoes.Enabled := DMPrincipal.temPermissao(DMPrincipal.PERMISSAO_VISUALIZAR);
  mnuUsuarioPerfil.Enabled := DMPrincipal.temPermissao(DMPrincipal.USUARIO_PERFIL_SALVAR);
  mnuPerfisPermissoes.Enabled := DMPrincipal.temPermissao(DMPrincipal.PERFIL_PERMISSAO_SALVAR);
  btInventario.Enabled := DMPrincipal.temPermissao(DMPrincipal.INVENTARIO_VISUALIZAR);
  btEntrada.Enabled := DMPrincipal.temPermissao(DMPrincipal.ENTRADA_VISUALIZAR);
  btfinanceiro.Enabled := DMPrincipal.temPermissao(DMPrincipal.CONTAS_RECEBER_VISUALIZAR);
  mnuLancDespesas.Enabled := DMPrincipal.temPermissao(DMPrincipal.LANCAMENTO_DESPESA_VISUALIZAR);
  btLancDespesa.Enabled := DMPrincipal.temPermissao(DMPrincipal.LANCAMENTO_DESPESA_VISUALIZAR);
  mnuFluxoCaixa.Enabled := DMPrincipal.temPermissao(DMPrincipal.FLUXO_CAIXA_VISUALIZAR);
  btFluxoCaixa.Enabled := DMPrincipal.temPermissao(DMPrincipal.FLUXO_CAIXA_VISUALIZAR);
end;

procedure TFormPrincipal.mnuClienteClick(Sender: TObject);
begin
  if not Assigned(FormClientes) then
    FormClientes := TFormClientes.Create(Self);

  FormClientes.Show;
  FormClientes.BringToFront;
  FormClientes.SetFocus;
end;

procedure TFormPrincipal.mnuContasaReceberClick(Sender: TObject);
begin
  if not Assigned(FormPedidosAReceber) then
    FormPedidosAReceber := TFormPedidosAReceber.Create(Self);

  FormPedidosAReceber.Show;
  FormPedidosAReceber.BringToFront;
  FormPedidosAReceber.SetFocus;
end;

procedure TFormPrincipal.mnuDashBoardClick(Sender: TObject);
begin
  if not Assigned(FormDashBoard) then
    FormDashBoard := TFormDashBoard.Create(Self);

  FormDashBoard.Show;
  FormDashBoard.BringToFront;
  FormDashBoard.SetFocus;
end;

procedure TFormPrincipal.mnuDespsasClick(Sender: TObject);
begin
  if not Assigned(FormDespsas) then
    FormDespsas := TFormDespsas.Create(Self);

  FormDespsas.Show;
  FormDespsas.BringToFront;
  FormDespsas.SetFocus;
end;

procedure TFormPrincipal.mnuEmpresaClick(Sender: TObject);
begin
  if not Assigned(FormEmpresa) then
    FormEmpresa := TFormEmpresa.Create(Self);

  FormEmpresa.Show;
  FormEmpresa.BringToFront;
  FormEmpresa.SetFocus;
end;

procedure TFormPrincipal.mnuEntradaProdutosClick(Sender: TObject);
begin
  if not Assigned(FormEntrada) then
    FormEntrada := TFormEntrada.Create(Self);

  FormEntrada.Show;
  FormEntrada.BringToFront;
  FormEntrada.SetFocus;
end;

procedure TFormPrincipal.mnuFluxoCaixaClick(Sender: TObject);
begin
  if not Assigned(FormFluxoCaixa) then
    FormFluxoCaixa := TFormFluxoCaixa.Create(Self);

  FormFluxoCaixa.Show;
  FormFluxoCaixa.BringToFront;
  FormFluxoCaixa.SetFocus;
end;

procedure TFormPrincipal.mnuFonrcedoresClick(Sender: TObject);
begin
  if not Assigned(FormFornecedores) then
    FormFornecedores := TFormFornecedores.Create(Self);

  FormFornecedores.Show;
  FormFornecedores.BringToFront;
  FormFornecedores.SetFocus;
end;

procedure TFormPrincipal.mnuInventrioClick(Sender: TObject);
begin
  if not Assigned(FormInventarios) then
    FormInventarios := TFormInventarios.Create(Self);
  FormInventarios.uuidProduto := '';
  FormInventarios.Show;
  FormInventarios.BringToFront;
  FormInventarios.SetFocus;
end;

procedure TFormPrincipal.mnuLancDespesasClick(Sender: TObject);
begin
  if not Assigned(FormLancDespesa) then
    FormLancDespesa := TFormLancDespesa.Create(Self);
  FormLancDespesa.uuidLancamento := '';
  FormLancDespesa.Show;
  FormLancDespesa.BringToFront;
  FormLancDespesa.SetFocus;
end;

procedure TFormPrincipal.mnuLogoutClick(Sender: TObject);
begin
  if Assigned(FormDashBoard) then
    FormDashBoard.Close;

  FormPrincipal.stPrincipal.Panels[1].Text := '';
  DMPrincipal.userIdLoagado := 0;

  FormLogin := TFormLogin.Create(nil);
  try
    FormLogin.ShowModal;
  finally
    FormLogin.Free;
    FormLogin := nil;
  end;
  if DMPrincipal.temPermissao(DMPrincipal.DASHBOARD_VISUALIZAR) then
  begin
    if not Assigned(FormDashBoard) then
      FormDashBoard := TFormDashBoard.Create(Self);

    FormDashBoard.Show;
    FormDashBoard.BringToFront;
    FormDashBoard.SetFocus;
  end;


end;

procedure TFormPrincipal.mnuMarcasClick(Sender: TObject);
begin
FormMarcas := TFormMarcas.Create(nil);
try
  FormMarcas.ShowModal;
finally
  FormMarcas.Free;
  FormMarcas := nil;
end;
end;

procedure TFormPrincipal.N2Click(Sender: TObject);
begin
Application.Terminate;
end;

procedure TFormPrincipal.mnuPedidosClick(Sender: TObject);
begin
  if not Assigned(FormPedidos) then
    FormPedidos := TFormPedidos.Create(Self);

  FormPedidos.Show;
  FormPedidos.BringToFront;
  FormPedidos.SetFocus;
end;

procedure TFormPrincipal.mnuPerfisClick(Sender: TObject);
begin
  FormPerfis := TFormPerfis.Create(nil);
  try
    FormPerfis.ShowModal;
  finally
    FormPerfis.Free;
    FormPerfis := nil;
  end;
end;

procedure TFormPrincipal.mnuPerfisPermissoesClick(Sender: TObject);
begin
  FormPerfilPermissao := TFormPerfilPermissao.Create(nil);
  try
    FormPerfilPermissao.ShowModal;
  finally
    FormPerfilPermissao.Free;
    FormPerfilPermissao := nil;
  end;
end;

procedure TFormPrincipal.mnuPermissoesClick(Sender: TObject);
begin
  FormPermissoes := TFormPermissoes.Create(nil);
  try
    FormPermissoes.ShowModal;
  finally
    FormPermissoes.Free;
    FormPermissoes := nil;
  end;
end;

procedure TFormPrincipal.mnuProdutosClick(Sender: TObject);
begin
  if not Assigned(FormProdutos) then
    FormProdutos := TFormProdutos.Create(Self);

  FormProdutos.Show;
  FormProdutos.BringToFront;
  FormProdutos.SetFocus;
end;

procedure TFormPrincipal.mnuTrocarSenhaClick(Sender: TObject);
begin
  FormLogin := TFormLogin.Create(nil);
  try
    FormLogin.bVoltarLogin := false;
    FormLogin.pcPrincipal.ActivePageIndex := 1;
    FormLogin.ShowModal;
  finally
    FormLogin.Free;
    FormLogin := nil;
  end;
end;

procedure TFormPrincipal.mnuUsuarioClick(Sender: TObject);
begin
  if not Assigned(FormUsuarios) then
    FormUsuarios := TFormUsuarios.Create(Self);

  FormUsuarios.Show;
  FormUsuarios.BringToFront;
  FormUsuarios.SetFocus;
end;

procedure TFormPrincipal.mnuUsuarioPerfilClick(Sender: TObject);
begin
  FormUsuarioPerfil := TFormUsuarioPerfil.Create(nil);
  try
    FormUsuarioPerfil.ShowModal;
  finally
    FormUsuarioPerfil.Free;
    FormUsuarioPerfil := nil;
  end;
end;

end.
