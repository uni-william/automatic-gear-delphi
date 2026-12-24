unit UFormUsuarioPerfil;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.DBCtrls, Vcl.Grids, Vcl.DBGrids;

type
  TFormUsuarioPerfil = class(TForm)
    Panel1: TPanel;
    BitBtn2: TBitBtn;
    QUsuario: TFDQuery;
    DSUsuario: TDataSource;
    cbUsuario: TDBLookupComboBox;
    Label1: TLabel;
    qPerfisDoUsuario: TFDQuery;
    dsPerfisDoUsuario: TDataSource;
    DBGrid1: TDBGrid;
    DBGrid2: TDBGrid;
    dsPerfis: TDataSource;
    qPerfis: TFDQuery;
    qPerfisid: TIntegerField;
    qPerfisperfil: TWideStringField;
    qPerfisDoUsuariousuario_id: TIntegerField;
    qPerfisDoUsuarioperfil_id: TIntegerField;
    qPerfisDoUsuarioid: TIntegerField;
    qPerfisDoUsuarioperfil: TWideStringField;
    btAddAll: TBitBtn;
    btAddOne: TBitBtn;
    btRemoveOne: TBitBtn;
    btRemoveAll: TBitBtn;
    insertSQL: TFDCommand;
    remveSQL: TFDCommand;
    procedure FormShow(Sender: TObject);
    procedure QUsuarioAfterScroll(DataSet: TDataSet);
    procedure btAddAllClick(Sender: TObject);
    procedure btAddOneClick(Sender: TObject);
    procedure btRemoveOneClick(Sender: TObject);
    procedure btRemoveAllClick(Sender: TObject);
  private
    { Private declarations }
    procedure atualizarPerfis;
    procedure inserirPerfil(iUsuario, iPerfil : Integer);
    procedure removerPerfil(iUsuario, iPerfil : Integer);
  public
    { Public declarations }
  end;

var
  FormUsuarioPerfil: TFormUsuarioPerfil;

implementation

{$R *.dfm}

uses UDMPrincipal;

procedure TFormUsuarioPerfil.atualizarPerfis;
begin
  qPerfis.Close;
  qPerfis.ParamByName('pusuario_id').Value := QUsuario.FieldByName('id').Value;
  qPerfis.Open;
  qPerfisDoUsuario.Close;
  qPerfisDoUsuario.ParamByName('pusuario_id').Value := QUsuario.FieldByName('id').Value;
  qPerfisDoUsuario.Open;
end;

procedure TFormUsuarioPerfil.btAddAllClick(Sender: TObject);
begin
  if (QUsuario.RecordCount > 0) and (qPerfis.RecordCount > 0) then
  begin
    qPerfis.DisableControls;
    qPerfis.First;
    while not qPerfis.Eof do
    begin
      inserirPerfil(QUsuario.FieldByName('id').AsInteger, qPerfisid.AsInteger);
      qPerfis.Next;
    end;
    qPerfis.EnableControls;
    atualizarPerfis;

  end;
end;

procedure TFormUsuarioPerfil.btAddOneClick(Sender: TObject);
begin
  if (QUsuario.RecordCount > 0) and (qPerfis.RecordCount > 0) then
  begin
    inserirPerfil(QUsuario.FieldByName('id').AsInteger, qPerfisid.AsInteger);
    atualizarPerfis;
  end;
end;

procedure TFormUsuarioPerfil.btRemoveAllClick(Sender: TObject);
begin
  if (QUsuario.RecordCount > 0) and (qPerfisDoUsuario.RecordCount > 0) then
  begin
    qPerfisDoUsuario.DisableControls;
    qPerfisDoUsuario.First;
    while not qPerfisDoUsuario.Eof do
    begin
      removerPerfil(QUsuario.FieldByName('id').AsInteger, qPerfisDoUsuarioperfil_id.AsInteger);
      qPerfisDoUsuario.Next;
    end;
    qPerfisDoUsuario.EnableControls;
    atualizarPerfis;

  end;
end;

procedure TFormUsuarioPerfil.btRemoveOneClick(Sender: TObject);
begin
  if (QUsuario.RecordCount > 0) and (qPerfisDoUsuario.RecordCount > 0) then
  begin
    removerPerfil(QUsuario.FieldByName('id').AsInteger, qPerfisDoUsuarioperfil_id.AsInteger);
    atualizarPerfis;
  end;
end;

procedure TFormUsuarioPerfil.FormShow(Sender: TObject);
begin
  QUsuario.Open;
  if QUsuario.RecordCount > 0 then
    cbUsuario.KeyValue := QUsuario.FieldByName('id').Value;

  btAddAll.Enabled := DMPrincipal.temPermissao(DMPrincipal.USUARIO_PERFIL_SALVAR);
  btAddOne.Enabled := DMPrincipal.temPermissao(DMPrincipal.USUARIO_PERFIL_SALVAR);
  btRemoveOne.Enabled := DMPrincipal.temPermissao(DMPrincipal.USUARIO_PERFIL_SALVAR);
  btRemoveAll.Enabled := DMPrincipal.temPermissao(DMPrincipal.USUARIO_PERFIL_SALVAR);
end;

procedure TFormUsuarioPerfil.inserirPerfil(iUsuario, iPerfil: Integer);
begin
  insertSQL.ParamByName('pusuario_id').Value := iUsuario;
  insertSQL.ParamByName('pperfil_id').Value := iPerfil;
  insertSQL.Execute;
end;

procedure TFormUsuarioPerfil.QUsuarioAfterScroll(DataSet: TDataSet);
begin
  atualizarPerfis;
end;

procedure TFormUsuarioPerfil.removerPerfil(iUsuario, iPerfil: Integer);
begin
  remveSQL.ParamByName('pusuario_id').Value := iUsuario;
  remveSQL.ParamByName('pperfil_id').Value := iPerfil;
  remveSQL.Execute;
end;

end.
