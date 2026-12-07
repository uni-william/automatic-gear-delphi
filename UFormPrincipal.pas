unit UFormPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Menus, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Vcl.Imaging.jpeg, Vcl.Imaging.pngimage;

type
  TFormPrincipal = class(TForm)
    MainMenu1: TMainMenu;
    Cadastro1: TMenuItem;
    Clientes1: TMenuItem;
    N1: TMenuItem;
    N2: TMenuItem;
    Produtos1: TMenuItem;
    Operaes1: TMenuItem;
    Pedidos1: TMenuItem;
    Panel1: TPanel;
    btclientes: TBitBtn;
    btprodutos: TBitBtn;
    btforncedores: TBitBtn;
    btpedidos: TBitBtn;
    btfinanceiro: TBitBtn;
    Marcas1: TMenuItem;
    Fornecedores1: TMenuItem;
    Entradadeprodutos1: TMenuItem;
    Inventrio1: TMenuItem;
    btInventario: TBitBtn;
    imPrincipal: TImage;
    procedure Clientes1Click(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure Marcas1Click(Sender: TObject);
    procedure Fornecedores1Click(Sender: TObject);
    procedure Produtos1Click(Sender: TObject);
    procedure Inventrio1Click(Sender: TObject);
    procedure Pedidos1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormPrincipal: TFormPrincipal;

implementation

{$R *.dfm}

uses UFormClientes, UDMPrincipal, UFormMarcas, UFormFornecedores, UFormProdutos,
  UFormInventarios, UFormPedidos;

procedure TFormPrincipal.Clientes1Click(Sender: TObject);
begin
  if not Assigned(FormClientes) then
    FormClientes := TFormClientes.Create(Self);

  FormClientes.Show;
  FormClientes.BringToFront;
  FormClientes.SetFocus;
end;

procedure TFormPrincipal.Fornecedores1Click(Sender: TObject);
begin
  if not Assigned(FormFornecedores) then
    FormFornecedores := TFormFornecedores.Create(Self);

  FormFornecedores.Show;
  FormFornecedores.BringToFront;
  FormFornecedores.SetFocus;
end;

procedure TFormPrincipal.Inventrio1Click(Sender: TObject);
begin
  if not Assigned(FormInventarios) then
    FormInventarios := TFormInventarios.Create(Self);
  FormInventarios.uuidProduto := '';
  FormInventarios.Show;
  FormInventarios.BringToFront;
  FormInventarios.SetFocus;
end;

procedure TFormPrincipal.Marcas1Click(Sender: TObject);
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

procedure TFormPrincipal.Pedidos1Click(Sender: TObject);
begin
  if not Assigned(FormPedidos) then
    FormPedidos := TFormPedidos.Create(Self);

  FormPedidos.Show;
  FormPedidos.BringToFront;
  FormPedidos.SetFocus;
end;

procedure TFormPrincipal.Produtos1Click(Sender: TObject);
begin
  if not Assigned(FormProdutos) then
    FormProdutos := TFormProdutos.Create(Self);

  FormProdutos.Show;
  FormProdutos.BringToFront;
  FormProdutos.SetFocus;
end;

end.
