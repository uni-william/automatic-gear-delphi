unit UFormPerfis;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.DBCtrls, Vcl.Mask, Vcl.Grids, Vcl.DBGrids;

type
  TFormPerfis = class(TForm)
    Panel2: TPanel;
    BitBtn1: TBitBtn;
    tbPerfis: TFDTable;
    dsPerfis: TDataSource;
    tbPerfisid: TIntegerField;
    tbPerfisperfil: TWideStringField;
    Label1: TLabel;
    DBEdit1: TDBEdit;
    navPerfis: TDBNavigator;
    DBGrid1: TDBGrid;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormPerfis: TFormPerfis;

implementation

{$R *.dfm}

uses UDMPrincipal;

procedure TFormPerfis.FormShow(Sender: TObject);
begin
  tbPerfis.Open;
  if DMPrincipal.temPermissao(DMPrincipal.PERFIL_SALVAR) then
    navPerfis.VisibleButtons := [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbEdit, nbPost, nbDelete, nbCancel, nbRefresh]
  else
    navPerfis.VisibleButtons := [ nbFirst, nbPrior, nbNext, nbLast, nbRefresh]

end;

end.
