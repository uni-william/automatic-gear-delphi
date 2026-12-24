unit UFormEmpresa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Vcl.StdCtrls, Vcl.Mask,
  Vcl.ExtCtrls, Vcl.DBCtrls, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  Vcl.Buttons;

type
  TFormEmpresa = class(TForm)
    tbEmpresa: TFDTable;
    tbEmpresaid: TIntegerField;
    tbEmpresacnpj: TWideStringField;
    tbEmpresarazao_social: TWideStringField;
    tbEmpresanome_fantasia: TWideStringField;
    tbEmpresalogradouro: TWideStringField;
    tbEmpresanumero: TWideStringField;
    tbEmpresabairro: TWideStringField;
    tbEmpresacep: TWideStringField;
    tbEmpresacidade: TWideStringField;
    tbEmpresaestado: TWideStringField;
    tbEmpresatelefone: TWideStringField;
    tbEmpresaemail: TWideStringField;
    dsEmpresa: TDataSource;
    Label1: TLabel;
    DBEdit1: TDBEdit;
    Label2: TLabel;
    DBEdit2: TDBEdit;
    Label3: TLabel;
    DBEdit3: TDBEdit;
    Label4: TLabel;
    DBEdit4: TDBEdit;
    Label5: TLabel;
    DBEdit5: TDBEdit;
    Label6: TLabel;
    DBEdit6: TDBEdit;
    Label7: TLabel;
    DBEdit7: TDBEdit;
    Label8: TLabel;
    DBEdit8: TDBEdit;
    Label9: TLabel;
    DBEdit9: TDBEdit;
    Label10: TLabel;
    DBEdit10: TDBEdit;
    Label11: TLabel;
    DBEdit11: TDBEdit;
    Panel2: TPanel;
    BitBtn1: TBitBtn;
    DBNavigator1: TDBNavigator;
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormEmpresa: TFormEmpresa;

implementation

{$R *.dfm}

uses UDMPrincipal;

procedure TFormEmpresa.FormActivate(Sender: TObject);
begin
  if WindowState <> wsMaximized then
    WindowState := wsMaximized;
end;

procedure TFormEmpresa.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TFormEmpresa.FormDestroy(Sender: TObject);
begin
  FormEmpresa := nil;
end;

procedure TFormEmpresa.FormShow(Sender: TObject);
begin
  tbEmpresa.Open;
end;

end.
