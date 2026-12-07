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
  UFormPedidos in 'UFormPedidos.pas' {FormPedidos};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFormPrincipal, FormPrincipal);
  Application.CreateForm(TDMPrincipal, DMPrincipal);
  Application.Run;
end.
