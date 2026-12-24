program AutomaticGearApp;

uses
  Vcl.Forms,
  UFormPrincipal in 'UFormPrincipal.pas' {FormPrincipal},
  UDMPrincipal in 'UDMPrincipal.pas' {DMPrincipal: TDataModule},
  UFormClientes in 'UFormClientes.pas' {FormClientes},
  UUltils in 'UUltils.pas',
  UFormMarcas in 'UFormMarcas.pas' {FormMarcas},
  UFormFornecedores in 'UFormFornecedores.pas' {FormFornecedores},
  UFormProdutos in 'UFormProdutos.pas' {FormProdutos},
  UFormInventarios in 'UFormInventarios.pas' {FormInventarios},
  UFormPedidos in 'UFormPedidos.pas' {FormPedidos},
  UDashBoard in 'UDashBoard.pas' {FormDashBoard},
  UFormEntrada in 'UFormEntrada.pas' {FormEntrada},
  UFormPedidosAReceber in 'UFormPedidosAReceber.pas' {FormPedidosAReceber},
  UFormEmpresa in 'UFormEmpresa.pas' {FormEmpresa},
  UFormUsuarios in 'UFormUsuarios.pas' {FormUsuarios},
  UFormPerfis in 'UFormPerfis.pas' {FormPerfis},
  UFormPermissoes in 'UFormPermissoes.pas' {FormPermissoes},
  UFormUsuarioPerfil in 'UFormUsuarioPerfil.pas' {FormUsuarioPerfil},
  UFormPerfilPermissao in 'UFormPerfilPermissao.pas' {FormPerfilPermissao},
  UFormLogin in 'UFormLogin.pas' {FormLogin},
  UFormDespsas in 'UFormDespsas.pas' {FormDespsas},
  UFormLancDespesa in 'UFormLancDespesa.pas' {FormLancDespesa},
  UFormFluxoCaixa in 'UFormFluxoCaixa.pas' {FormFluxoCaixa};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TDMPrincipal, DMPrincipal);
  Application.CreateForm(TFormPrincipal, FormPrincipal);
  Application.Run;
end.
