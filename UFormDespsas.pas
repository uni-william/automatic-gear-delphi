unit UFormDespsas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.Buttons, Vcl.DBCtrls,
  Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Mask, Vcl.Grids, Vcl.DBGrids;

type
  TFormDespsas = class(TForm)
    Panel2: TPanel;
    BitBtn1: TBitBtn;
    Panel1: TPanel;
    btNovo: TBitBtn;
    btSalvar: TBitBtn;
    btExcluir: TBitBtn;
    Label1: TLabel;
    edtDescricao: TEdit;
    insertSQL: TFDCommand;
    updaSQL: TFDCommand;
    qDespesas: TFDQuery;
    dsDespesas: TDataSource;
    qDespesasid: TIntegerField;
    qDespesasdescricao: TWideStringField;
    DBGrid1: TDBGrid;
    deleteSQL: TFDCommand;
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure btSalvarClick(Sender: TObject);
    procedure btNovoClick(Sender: TObject);
    procedure qDespesasAfterScroll(DataSet: TDataSet);
    procedure btExcluirClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure qDespesasAfterRefresh(DataSet: TDataSet);
  private
    { Private declarations }
    iDespsa : Integer;
    procedure novaDespesa;
    procedure inserirDespesa(sDespesa : String);
    procedure updateDespesa(sDespesa : String; iId : Integer);
    procedure carregarDespesa;
    procedure habiliarBotoesSalvar;

  public
    { Public declarations }
  end;

var
  FormDespsas: TFormDespsas;

implementation

{$R *.dfm}

uses UDMPrincipal;

procedure TFormDespsas.btExcluirClick(Sender: TObject);
begin
  if MessageDlg('Confirmar exclusão da despesa ' + qDespesasdescricao.AsString + '?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    deleteSQL.ParamByName('pid').AsInteger := iDespsa;
    deleteSQL.Execute;
    qDespesas.Refresh;
  end;
end;

procedure TFormDespsas.btNovoClick(Sender: TObject);
begin
  novaDespesa;
end;

procedure TFormDespsas.btSalvarClick(Sender: TObject);
begin
  if edtDescricao.Text <> EmptyStr then
  begin
    if iDespsa = 0 then
      inserirDespesa(edtDescricao.Text)
    else
      updateDespesa(edtDescricao.Text, iDespsa);
    qDespesas.Refresh;
    ShowMessage('Registro salvo com sucesso!');
  end
  else
    MessageDlg('Descrição é obrigatório!', mtWarning, [mbOk], 0);

end;

procedure TFormDespsas.carregarDespesa;
begin
  edtDescricao.Text := qDespesas.FieldByName('descricao').AsString;
  iDespsa := qDespesas.FieldByName('id').AsInteger;
end;

procedure TFormDespsas.FormActivate(Sender: TObject);
begin
  if WindowState <> wsMaximized then
    WindowState := wsMaximized;
  btSalvar.Enabled := DMPrincipal.temPermissao(DMPrincipal.DESPESA_SALVAR);
  btExcluir.Enabled := DMPrincipal.temPermissao(DMPrincipal.DESPESA_SALVAR);
end;

procedure TFormDespsas.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TFormDespsas.FormDestroy(Sender: TObject);
begin
  FormDespsas := nil;
end;

procedure TFormDespsas.FormShow(Sender: TObject);
begin
  qDespesas.Open;
end;

procedure TFormDespsas.habiliarBotoesSalvar;
begin
  btSalvar.Enabled := DMPrincipal.temPermissao(DMPrincipal.DESPESA_SALVAR);
  btExcluir.Enabled := DMPrincipal.temPermissao(DMPrincipal.DESPESA_SALVAR);
end;

procedure TFormDespsas.inserirDespesa(sDespesa: String);
begin
  insertSQL.ParamByName('pdescricao').AsString := sDespesa;
  insertSQL.Execute;
end;

procedure TFormDespsas.novaDespesa;
begin
  iDespsa := 0;
  edtDescricao.Text := '';
end;

procedure TFormDespsas.qDespesasAfterRefresh(DataSet: TDataSet);
begin
  carregarDespesa;
end;

procedure TFormDespsas.qDespesasAfterScroll(DataSet: TDataSet);
begin
  carregarDespesa;
end;

procedure TFormDespsas.updateDespesa(sDespesa: String; iId: Integer);
begin
  updaSQL.ParamByName('pdescricao').AsString := sDespesa;
  updaSQL.ParamByName('pid').AsInteger := iId;
  updaSQL.Execute;
end;

end.
