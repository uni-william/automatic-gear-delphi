unit UDMPrincipal;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.PG,
  FireDAC.Phys.PGDef, FireDAC.VCLUI.Wait, Data.DB, FireDAC.Comp.Client,
  System.ImageList, Vcl.ImgList, Vcl.Controls, FireDAC.Stan.Param, FireDAC.DatS,
  FireDAC.DApt.Intf, FireDAC.DApt, FireDAC.Comp.DataSet, BCrypt;

type
  TDMPrincipal = class(TDataModule)
    ConPostgres: TFDConnection;
    FDPhysPgDriverLink1: TFDPhysPgDriverLink;
    ImageList: TImageList;
    QUser: TFDQuery;
    updateSenha: TFDCommand;
    QPermissoesUsuario: TFDQuery;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    userIdLoagado : Integer;
    const
      CLIENTE_VISUALIZAR = 1;
      CLIENTE_SALVAR = 2;
      FORNECEDOR_VISUALIZAR = 3;
      FORNECEDOR_SALVAR = 4;
      MARCA_VISUALIZAR = 5;
      MARCA_SALVAR = 6;
      MARCA_EXCLUIR = 7;
      PRODUTO_VISUALIZAR = 8;
      PRODUTO_SALVAR = 9;
      INVENTARIO_VISUALIZAR = 10;
      INVENTARIO_SALVAR = 11;
      ENTRADA_VISUALIZAR = 12;
      ENTRADA_SALVAR = 13;
      PEDIDO_VISUALIZAR = 14;
      PEDIDO_SALVAR = 15;
      CONTAS_RECEBER_VISUALIZAR = 16;
      CONTAS_RECEBER_SALVAR = 17;
      USUARIO_VISUALIZAR = 18;
      USUARIO_SALVAR = 19;
      PERFIL_VISUALIZAR = 20;
      PERFIL_SALVAR = 21;
      PERMISSAO_VISUALIZAR = 22;
      PERMISSAO_SALVAR = 23;
      USUARIO_PERFIL_SALVAR = 24;
      PERFIL_PERMISSAO_SALVAR = 25;
      EMPRESA_VISUALIZAR = 26;
      DASHBOARD_VISUALIZAR = 27;
      DESPESA_VISUALIZAR = 28;
      DESPESA_SALVAR = 29;
      LANCAMENTO_DESPESA_VISUALIZAR = 30;
      LANCAMENTO_DESPESA_SALVAR = 31;
      FLUXO_CAIXA_VISUALIZAR = 32;

    function login(sEmail, sPassword : String) : Integer;
    procedure carregarPermissoes(iUser : Integer);
    function temPermissao(idPermissao : Integer) : Boolean;
  end;

var
  DMPrincipal: TDMPrincipal;



implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

{ TDMPrincipal }

procedure TDMPrincipal.carregarPermissoes(iUser: Integer);
begin
  QPermissoesUsuario.Close;
  QPermissoesUsuario.ParamByName('pusuario_id').AsInteger := iUser;
  QPermissoesUsuario.Open;
end;

procedure TDMPrincipal.DataModuleCreate(Sender: TObject);
begin
  userIdLoagado := 0;
end;

function TDMPrincipal.login(sEmail, sPassword: String): Integer;
var
  resultado : Integer;
begin
{
  Função usada para login o retorno indica o caminho atomar, login, trocar senha, erro
  0 - OK
  1 - Trocar senha
  2 - Erro - Usuario ou senha invalidos
}
  QUser.Close;
  QUser.ParamByName('pemail').AsString := sEmail;
  QUser.Open;
  if QUser.RecordCount = 0 then
    resultado := 2
  else if not TBCrypt.CompareHash(sPassword, QUser.FieldByName('senha').AsString) then
    resultado := 2
  else if QUser.FieldByName('trocar_senha').AsBoolean then
     resultado := 1
  else  resultado := 0;

  Result := resultado;
end;

function TDMPrincipal.temPermissao(idPermissao: Integer): Boolean;
begin
  if QPermissoesUsuario.Active then
    Result := QPermissoesUsuario.Locate('id', idPermissao, []);
end;

end.
