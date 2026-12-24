unit UFormPermissoes;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Buttons, Vcl.DBCtrls, Vcl.StdCtrls,
  Vcl.ExtCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.Grids, Vcl.DBGrids, Vcl.Mask;

type
  TFormPermissoes = class(TForm)
    Panel1: TPanel;
    BitBtn2: TBitBtn;
    navPermissoes: TDBNavigator;
    tbPermissoes: TFDTable;
    dsPermissoes: TDataSource;
    Label1: TLabel;
    DBEdit1: TDBEdit;
    DBGrid1: TDBGrid;
    tbPermissoesid: TIntegerField;
    tbPermissoespermissao: TWideStringField;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormPermissoes: TFormPermissoes;

implementation

{$R *.dfm}

uses UDMPrincipal;

procedure TFormPermissoes.FormShow(Sender: TObject);
begin
  tbPermissoes.Open;
  if DMPrincipal.temPermissao(DMPrincipal.PERMISSAO_SALVAR) then
    navPermissoes.VisibleButtons := [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbEdit, nbPost, nbDelete, nbCancel, nbRefresh]
  else
    navPermissoes.VisibleButtons := [ nbFirst, nbPrior, nbNext, nbLast, nbRefresh]
end;

end.
