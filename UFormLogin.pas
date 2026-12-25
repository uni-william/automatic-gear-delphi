unit UFormLogin;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.Imaging.pngimage, Vcl.ExtCtrls, BCrypt;

type
  TFormLogin = class(TForm)
    pcPrincipal: TPageControl;
    tsLogin: TTabSheet;
    tsTrocaSenha: TTabSheet;
    Label1: TLabel;
    edtEmail: TEdit;
    Label2: TLabel;
    edtPass: TEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    Label3: TLabel;
    edtOldSenha: TEdit;
    Label4: TLabel;
    edtNewSenha: TEdit;
    Label5: TLabel;
    edtRepet: TEdit;
    BitBtn4: TBitBtn;
    BitBtn5: TBitBtn;
    Image1: TImage;
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    bVoltarLogin : boolean;
  end;

var
  FormLogin: TFormLogin;

implementation

{$R *.dfm}

uses UDMPrincipal, UUltils, UFormPrincipal;

procedure TFormLogin.BitBtn1Click(Sender: TObject);
var
  resultado : Integer;
begin
  resultado := DMPrincipal.login(edtEmail.Text, edtPass.Text);
  if resultado = 2 then
    MessageDlg('Usuário os senha inválidos!', mtError, [mbOk], 0)
  else if resultado = 1 then       
  begin
    bVoltarLogin := true;
    pcPrincipal.ActivePage := tsTrocaSenha;
  end
  else
  begin
    DMPrincipal.carregarPermissoes(DMPrincipal.QUser.FieldByName('id').AsInteger);
    FormPrincipal.habiliarBotoesPermissao;
    FormPrincipal.stPrincipal.Panels[1].Text := DMPrincipal.QUser.FieldByName('nome').AsString;
    DMPrincipal.userIdLoagado := DMPrincipal.QUser.FieldByName('id').AsInteger;
    FormPrincipal.habiliarBotoesPermissao;
    Close;
  end;
  
end;

procedure TFormLogin.BitBtn2Click(Sender: TObject);
begin
  Application.Terminate;
end;

procedure TFormLogin.BitBtn3Click(Sender: TObject);
var
  HashSenha: string;
begin
  if edtEmail.Text = EmptyStr then
    MessageDlg('Campo E-mail obrigatório!', mtError, [mbOk], 0)
  else
  begin
    DMPrincipal.QUser.Close;
    DMPrincipal.QUser.ParamByName('pemail').AsString := edtEmail.Text;
    DMPrincipal.QUser.Open;
    if DMPrincipal.QUser.RecordCount > 0 then
    begin
      HashSenha := TBCrypt.GenerateHash(DMPrincipal.QUser.FieldByName('cpf').asString, 12);
      DMPrincipal.updateSenha.ParamByName('psenha').AsString := HashSenha;
      DMPrincipal.updateSenha.ParamByName('ptrocar_senha').AsBoolean := true;
      DMPrincipal.updateSenha.ParamByName('pid').Value := DMPrincipal.QUser.FieldByName('id').Value;
      DMPrincipal.updateSenha.Execute;
      ShowMessage('Senha trocada com sucesso!');
    end
    else
      MessageDlg('E-mail inválido!', mtError, [mbOk], 0)
  end;
end;

procedure TFormLogin.BitBtn4Click(Sender: TObject);
var
  HashSenha: string;
begin
  if not TBCrypt.CompareHash(edtOldSenha.Text, DMPrincipal.QUser.FieldByName('senha').AsString) then
  begin
    MessageDlg('Senha antiga inválida!', mtError, [mbOk], 0);
    edtOldSenha.SetFocus;
  end
  else if edtNewSenha.Text <> edtRepet.Text then
  begin
    MessageDlg('Senhas não confere!', mtError, [mbOk], 0);
    edtNewSenha.SetFocus;
  end
  else
  begin
    HashSenha := TBCrypt.GenerateHash(edtNewSenha.Text, 12);
    DMPrincipal.updateSenha.ParamByName('psenha').AsString := HashSenha;
    DMPrincipal.updateSenha.ParamByName('ptrocar_senha').AsBoolean := false;
    DMPrincipal.updateSenha.ParamByName('pid').Value := DMPrincipal.QUser.FieldByName('id').Value;
    DMPrincipal.updateSenha.Execute;
    ShowMessage('Senha trocada com sucesso!');
    if bVoltarLogin then
      pcPrincipal.ActivePage := tsLogin
    else
      Close;


  end;

end;

procedure TFormLogin.BitBtn5Click(Sender: TObject);
begin
  if bVoltarLogin then
    Application.Terminate
  else
    Close;
end;

end.
