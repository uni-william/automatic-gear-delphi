unit UFormFluxoCaixa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, Vcl.ComCtrls, dxCore, cxDateUtils, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid;

type
  TFormFluxoCaixa = class(TForm)
    Panel2: TPanel;
    BitBtn1: TBitBtn;
    Panel1: TPanel;
    Label11: TLabel;
    dtInicio: TcxDateEdit;
    Label12: TLabel;
    dtFim: TcxDateEdit;
    QPedidosRecebidos: TFDQuery;
    DSPedidosRecebidos: TDataSource;
    QEntradas: TFDQuery;
    DSEnrtradas: TDataSource;
    QDespesas: TFDQuery;
    DSDespesas: TDataSource;
    Panel3: TPanel;
    QPedidosRecebidosdata_pagamento: TDateField;
    QPedidosRecebidosvalor_pago: TFMTBCDField;
    QEntradasdata_entrada: TDateField;
    QEntradasvalor: TFMTBCDField;
    QDespesasdata: TDateField;
    QDespesasvalor: TFMTBCDField;
    btnConsultarProdutos: TBitBtn;
    Panel4: TPanel;
    Panel5: TPanel;
    Panel6: TPanel;
    Panel7: TPanel;
    Panel8: TPanel;
    gridReceitas: TcxGrid;
    tableReceitas: TcxGridDBTableView;
    tableReceitasdata_pagamento: TcxGridDBColumn;
    tableReceitasvalor_pago: TcxGridDBColumn;
    levelReceitas: TcxGridLevel;
    gridEntradas: TcxGrid;
    tableEntradas: TcxGridDBTableView;
    tableEntradasdata_entrada: TcxGridDBColumn;
    tableEntradasvalor: TcxGridDBColumn;
    levelEntradas: TcxGridLevel;
    gridDespesas: TcxGrid;
    tableDespesas: TcxGridDBTableView;
    tableDespesasdata: TcxGridDBColumn;
    tableDespesasvalor: TcxGridDBColumn;
    levelDespesas: TcxGridLevel;
    Label1: TLabel;
    lblSaldo: TLabel;
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure QPedidosRecebidosBeforeOpen(DataSet: TDataSet);
    procedure QEntradasBeforeOpen(DataSet: TDataSet);
    procedure QDespesasBeforeOpen(DataSet: TDataSet);
    procedure btnConsultarProdutosClick(Sender: TObject);
  private
    { Private declarations }
     procedure consultar;
     procedure calcularSaldo;
  public
    { Public declarations }
  end;

var
  FormFluxoCaixa: TFormFluxoCaixa;

implementation

{$R *.dfm}

procedure TFormFluxoCaixa.btnConsultarProdutosClick(Sender: TObject);
begin
  consultar;
end;

procedure TFormFluxoCaixa.calcularSaldo;
var
  receitas, entradas, despesas : Double;
begin
  receitas := 0; entradas := 0; despesas := 0;
  QPedidosRecebidos.DisableControls;
  QPedidosRecebidos.First;
  while not QPedidosRecebidos.Eof do
  begin
    receitas := receitas + QPedidosRecebidos.FieldByName('valor_pago').AsFloat;
    QPedidosRecebidos.Next;
  end;
  QPedidosRecebidos.EnableControls;

  QEntradas.DisableControls;
  QEntradas.First;
  while not QEntradas.Eof do
  begin
    entradas := entradas + QEntradas.FieldByName('valor').AsFloat;
    QEntradas.Next;
  end;
  QEntradas.EnableControls;

  QDespesas.DisableControls;
  QDespesas.First;
  while not QDespesas.Eof do
  begin
    despesas := despesas + QDespesas.FieldByName('valor').AsFloat;
    QDespesas.Next;
  end;
  QDespesas.EnableControls;

  lblSaldo.Caption := FormatCurr('"R$" #,##0.00', receitas - (entradas + despesas));


end;

procedure TFormFluxoCaixa.consultar;
begin
  QPedidosRecebidos.Close;
  QPedidosRecebidos.Open;
  QEntradas.Close;
  QEntradas.Open;
  QDespesas.Close;
  QDespesas.Open;
  calcularSaldo;
end;

procedure TFormFluxoCaixa.FormActivate(Sender: TObject);
begin
  if WindowState <> wsMaximized then
    WindowState := wsMaximized;
end;

procedure TFormFluxoCaixa.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TFormFluxoCaixa.FormDestroy(Sender: TObject);
begin
  FormFluxoCaixa := nil;
end;

procedure TFormFluxoCaixa.FormShow(Sender: TObject);
begin
  dtInicio.Date := Now;
  dtFim.Date := Now;
  consultar;
end;

procedure TFormFluxoCaixa.QDespesasBeforeOpen(DataSet: TDataSet);
begin
  if dtInicio.Text <> EmptyStr then
    QDespesas.ParamByName('pdtini').AsDate := dtInicio.Date
  else
    QDespesas.ParamByName('pdtini').Clear;

  if dtFim.Text <> EmptyStr then
    QDespesas.ParamByName('pdtfim').AsDate := dtFim.Date
  else
    QDespesas.ParamByName('pdtini').Clear;
end;

procedure TFormFluxoCaixa.QEntradasBeforeOpen(DataSet: TDataSet);
begin
  if dtInicio.Text <> EmptyStr then
    QEntradas.ParamByName('pdtini').AsDate := dtInicio.Date
  else
    QEntradas.ParamByName('pdtini').Clear;

  if dtFim.Text <> EmptyStr then
    QEntradas.ParamByName('pdtfim').AsDate := dtFim.Date
  else
    QEntradas.ParamByName('pdtini').Clear;
end;

procedure TFormFluxoCaixa.QPedidosRecebidosBeforeOpen(DataSet: TDataSet);
begin
  if dtInicio.Text <> EmptyStr then
    QPedidosRecebidos.ParamByName('pdtini').AsDate := dtInicio.Date
  else
    QPedidosRecebidos.ParamByName('pdtini').Clear;

  if dtFim.Text <> EmptyStr then
    QPedidosRecebidos.ParamByName('pdtfim').AsDate := dtFim.Date
  else
    QPedidosRecebidos.ParamByName('pdtini').Clear;
end;

end.
