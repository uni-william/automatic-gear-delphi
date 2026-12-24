unit UFormLancDespesa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxCore, cxDateUtils, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, Data.DB,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox;

type
  TFormLancDespesa = class(TForm)
    pcPrincipal: TPageControl;
    tsPesq: TTabSheet;
    tsCad: TTabSheet;
    Panel2: TPanel;
    btConsultar: TBitBtn;
    btnNovo: TBitBtn;
    BitBtn1: TBitBtn;
    Panel1: TPanel;
    Label1: TLabel;
    dtInicio: TcxDateEdit;
    Label3: TLabel;
    dtFim: TcxDateEdit;
    grid: TcxGrid;
    table: TcxGridDBTableView;
    level: TcxGridLevel;
    QLancDespesas: TFDQuery;
    DSLancDespesas: TDataSource;
    QLancDespesasid: TGuidField;
    QLancDespesasdata: TDateField;
    QLancDespesasdespesa: TWideStringField;
    QLancDespesasobs: TWideStringField;
    tableid: TcxGridDBColumn;
    tabledata: TcxGridDBColumn;
    tabledespesa: TcxGridDBColumn;
    tableobs: TcxGridDBColumn;
    Panel3: TPanel;
    BitBtn3: TBitBtn;
    btSalvar: TBitBtn;
    btNovo: TBitBtn;
    btVoltar: TBitBtn;
    Label5: TLabel;
    cbPesqDespesa: TcxLookupComboBox;
    QPesqDespesa: TFDQuery;
    DSPesqDespesa: TDataSource;
    QPesqDespesaid: TIntegerField;
    QPesqDespesadescricao: TWideStringField;
    btExcluir: TBitBtn;
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure QLancDespesasBeforeOpen(DataSet: TDataSet);
    procedure btConsultarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    uuidProduto : String;
  end;

var
  FormLancDespesa: TFormLancDespesa;

implementation

{$R *.dfm}

uses UDMPrincipal;

procedure TFormLancDespesa.btConsultarClick(Sender: TObject);
begin
  QLancDespesas.Close;
  QLancDespesas.Open;
end;

procedure TFormLancDespesa.FormActivate(Sender: TObject);
begin
  if WindowState <> wsMaximized then
    WindowState := wsMaximized;
  btSalvar.Enabled := DMPrincipal.temPermissao(DMPrincipal.LANCAMENTO_DESPESA_SALVAR);
  btExcluir.Enabled := DMPrincipal.temPermissao(DMPrincipal.LANCAMENTO_DESPESA_SALVAR);
end;

procedure TFormLancDespesa.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TFormLancDespesa.FormDestroy(Sender: TObject);
begin
  FormLancDespesa := nil;
end;

procedure TFormLancDespesa.FormShow(Sender: TObject);
begin
    dtInicio.Date := Now;
    dtFim.Date := Now;
    pcPrincipal.ActivePage := tsPesq;
    QPesqDespesa.Open;
    QLancDespesas.Close;
    QLancDespesas.Open;
end;

procedure TFormLancDespesa.QLancDespesasBeforeOpen(DataSet: TDataSet);
begin
  QLancDespesas.Params.ClearValues;
  if dtInicio.Text <> EmptyStr then
    QLancDespesas.ParamByName('pdataini').AsDate := dtInicio.Date;
  if dtFim.Text <> EmptyStr then
    QLancDespesas.ParamByName('pdatafim').AsDate := dtFim.Date;
  if cbPesqDespesa.Text <> EmptyStr then
    QLancDespesas.ParamByName('pdespesa_id').Value := cbPesqDespesa.EditValue;
end;

end.
