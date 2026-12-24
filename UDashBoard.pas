unit UDashBoard;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, Vcl.DBCtrls, Vcl.StdCtrls, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations;

type
  TFormDashBoard = class(TForm)
    GridPanel1: TGridPanel;
    Panel1: TPanel;
    Panel2: TPanel;
    QEstoqueBaixo: TFDQuery;
    DSEstoqueBaixo: TDataSource;
    gridEstoqueBaixo: TcxGrid;
    tableEstoqueBaixo: TcxGridDBTableView;
    levelEstoqueBaixo: TcxGridLevel;
    tableEstoqueBaixodescricao: TcxGridDBColumn;
    tableEstoqueBaixoforncedor: TcxGridDBColumn;
    tableEstoqueBaixoqtd_estoque: TcxGridDBColumn;
    tableEstoqueBaixoqtd_estoque_minimo: TcxGridDBColumn;
    Panel3: TPanel;
    Panel4: TPanel;
    QVendasDoDia: TFDQuery;
    DSVendasDoDia: TDataSource;
    QVendasDoDiatotal: TFMTBCDField;
    QVendasDoDiaqtd: TLargeintField;
    Label1: TLabel;
    Label2: TLabel;
    DBText1: TDBText;
    DBText2: TDBText;
    QContasReceber: TFDQuery;
    DSContasReceber: TDataSource;
    Panel5: TPanel;
    Panel6: TPanel;
    gridContasReceber: TcxGrid;
    tableContasReceber: TcxGridDBTableView;
    levelContasReceber: TcxGridLevel;
    tableContasRecebernome: TcxGridDBColumn;
    tableContasReceberid: TcxGridDBColumn;
    tableContasReceberdata_prevista: TcxGridDBColumn;
    tableContasRecebervalor_pagar: TcxGridDBColumn;
    tableContasRecebersituacao: TcxGridDBColumn;
    QContasRecebernome: TWideStringField;
    QContasReceberid: TGuidField;
    QContasReceberdata_prevista: TDateField;
    QContasRecebervalor_pagar: TBCDField;
    QContasRecebersituacao: TWideMemoField;
    Panel7: TPanel;
    Panel8: TPanel;
    QReceitas: TFDQuery;
    DSReceitas: TDataSource;
    QDespesas: TFDQuery;
    DSDespesas: TDataSource;
    Label3: TLabel;
    DBText3: TDBText;
    Label4: TLabel;
    DBText4: TDBText;
    QReceitasdescricao: TWideMemoField;
    QReceitasvalor: TFMTBCDField;
    QDespesasdescricao: TWideMemoField;
    QDespesasvalor: TFMTBCDField;
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure Panel1Click(Sender: TObject);
    procedure GridPanel1DblClick(Sender: TObject);
    procedure QVendasDoDiaBeforeOpen(DataSet: TDataSet);
    procedure tableContasReceberCustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormDashBoard: TFormDashBoard;

implementation

{$R *.dfm}

uses UDMPrincipal;

procedure TFormDashBoard.FormActivate(Sender: TObject);
begin
  if WindowState <> wsMaximized then
    WindowState := wsMaximized;
  QEstoqueBaixo.Close;
  QEstoqueBaixo.Open;
  QVendasDoDia.Close;
  QVendasDoDia.Open;
  QContasReceber.Close;
  QContasReceber.Open;
  QReceitas.Close;
  QReceitas.Open;
  QDespesas.Close;
  QDespesas.Open;

end;

procedure TFormDashBoard.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TFormDashBoard.FormDestroy(Sender: TObject);
begin
  FormDashBoard := nil;
end;

procedure TFormDashBoard.GridPanel1DblClick(Sender: TObject);
begin
  Close;
end;

procedure TFormDashBoard.Panel1Click(Sender: TObject);
begin
  Close;
end;

procedure TFormDashBoard.QVendasDoDiaBeforeOpen(DataSet: TDataSet);
begin
  QVendasDoDia.ParamByName('pdata').AsDate := Now;
end;

procedure TFormDashBoard.tableContasReceberCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  if AViewInfo.GridRecord.Values[tableContasRecebersituacao.Index] = 'Vencida' then
    ACanvas.Font.Color := clRed
  else if AViewInfo.GridRecord.Values[tableContasRecebersituacao.Index] = 'Vencendo hoje' then
    ACanvas.Font.Color := clBlue
  else
   ACanvas.Font.Color := clGreen;
end;

end.
