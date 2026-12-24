unit UFormPerfilPermissao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.Client, Vcl.Grids, Vcl.DBGrids, Vcl.StdCtrls, Vcl.DBCtrls,
  FireDAC.Comp.DataSet, Vcl.Buttons, Vcl.ExtCtrls;

type
  TFormPerfilPermissao = class(TForm)
    Panel1: TPanel;
    BitBtn2: TBitBtn;
    QPerfil: TFDQuery;
    DSPerfil: TDataSource;
    cbPerfil: TDBLookupComboBox;
    Label1: TLabel;
    qPermissoesDoPerfil: TFDQuery;
    dsPermissoesDoPerfil: TDataSource;
    DBGrid1: TDBGrid;
    DBGrid2: TDBGrid;
    dsPermissoes: TDataSource;
    qPermissoes: TFDQuery;
    btAddAll: TBitBtn;
    btAddOne: TBitBtn;
    btRemoveOne: TBitBtn;
    btRemoveAll: TBitBtn;
    insertSQL: TFDCommand;
    remveSQL: TFDCommand;
    qPermissoesid: TIntegerField;
    qPermissoespermissao: TWideStringField;
    qPermissoesDoPerfilperfil_id: TIntegerField;
    qPermissoesDoPerfilpermissao_id: TIntegerField;
    qPermissoesDoPerfilid: TIntegerField;
    qPermissoesDoPerfilpermissao: TWideStringField;
    procedure FormShow(Sender: TObject);
    procedure btAddAllClick(Sender: TObject);
    procedure btAddOneClick(Sender: TObject);
    procedure btRemoveOneClick(Sender: TObject);
    procedure btRemoveAllClick(Sender: TObject);
    procedure QPerfilAfterScroll(DataSet: TDataSet);
  private
    { Private declarations }
    procedure atualizarPermissoes;
    procedure inserirPermissao(iPerfil, iPermissao : Integer);
    procedure removerPermissao(iPerfil, iPermissao : Integer);
  public
    { Public declarations }
  end;

var
  FormPerfilPermissao: TFormPerfilPermissao;

implementation

{$R *.dfm}

uses UDMPrincipal;

procedure TFormPerfilPermissao.atualizarPermissoes;
begin
  qPermissoes.Close;
  qPermissoes.ParamByName('pperfil_id').Value := QPerfil.FieldByName('id').Value;
  qPermissoes.Open;
  qPermissoesDoPerfil.Close;
  qPermissoesDoPerfil.ParamByName('pperfil_id').Value := QPerfil.FieldByName('id').Value;
  qPermissoesDoPerfil.Open;
  DMPrincipal.carregarPermissoes(DMPrincipal.QUser.FieldByName('id').AsInteger);
end;

procedure TFormPerfilPermissao.btAddAllClick(Sender: TObject);
begin
  if (QPerfil.RecordCount > 0) and (qPermissoes.RecordCount > 0) then
  begin
    qPermissoes.DisableControls;
    qPermissoes.First;
    while not qPermissoes.Eof do
    begin
      inserirPermissao(QPerfil.FieldByName('id').AsInteger, qPermissoesid.AsInteger);
      qPermissoes.Next;
    end;
    qPermissoes.EnableControls;
    atualizarPermissoes;

  end;
end;

procedure TFormPerfilPermissao.btAddOneClick(Sender: TObject);
begin
  if (QPerfil.RecordCount > 0) and (qPermissoes.RecordCount > 0) then
  begin
    inserirPermissao(QPerfil.FieldByName('id').AsInteger, qPermissoesid.AsInteger);
    atualizarPermissoes;
  end;
end;

procedure TFormPerfilPermissao.btRemoveAllClick(Sender: TObject);
begin
  if (QPerfil.RecordCount > 0) and (qPermissoesDoPerfil.RecordCount > 0) then
  begin
    qPermissoesDoPerfil.DisableControls;
    qPermissoesDoPerfil.First;
    while not qPermissoesDoPerfil.Eof do
    begin
      removerPermissao(QPerfil.FieldByName('id').AsInteger, qPermissoesDoPerfilpermissao_id.AsInteger);
      qPermissoesDoPerfil.Next;
    end;
    qPermissoesDoPerfil.EnableControls;
    atualizarPermissoes;

  end;
end;

procedure TFormPerfilPermissao.btRemoveOneClick(Sender: TObject);
begin
  if (QPerfil.RecordCount > 0) and (qPermissoesDoPerfil.RecordCount > 0) then
  begin
    removerPermissao(QPerfil.FieldByName('id').AsInteger, qPermissoesDoPerfilpermissao_id.AsInteger);
    atualizarPermissoes;
  end;
end;

procedure TFormPerfilPermissao.FormShow(Sender: TObject);
begin
  QPerfil.Open;
  if QPerfil.RecordCount > 0 then
    cbPerfil.KeyValue := QPerfil.FieldByName('id').Value;

  btAddAll.Enabled := DMPrincipal.temPermissao(DMPrincipal.PERFIL_PERMISSAO_SALVAR);
  btAddOne.Enabled := DMPrincipal.temPermissao(DMPrincipal.PERFIL_PERMISSAO_SALVAR);
  btRemoveOne.Enabled := DMPrincipal.temPermissao(DMPrincipal.PERFIL_PERMISSAO_SALVAR);
  btRemoveAll.Enabled := DMPrincipal.temPermissao(DMPrincipal.PERFIL_PERMISSAO_SALVAR);
end;

procedure TFormPerfilPermissao.inserirPermissao(iPerfil, iPermissao: Integer);
begin
  insertSQL.ParamByName('pperfil_id').Value := iPerfil;
  insertSQL.ParamByName('ppermissao_id').Value := iPermissao;
  insertSQL.Execute;
end;

procedure TFormPerfilPermissao.QPerfilAfterScroll(DataSet: TDataSet);
begin
  atualizarPermissoes;
end;

procedure TFormPerfilPermissao.removerPermissao(iPerfil, iPermissao: Integer);
begin
  remveSQL.ParamByName('pperfil_id').Value := iPerfil;
  remveSQL.ParamByName('ppermissao_id').Value := iPermissao;
  remveSQL.Execute;
end;

end.
