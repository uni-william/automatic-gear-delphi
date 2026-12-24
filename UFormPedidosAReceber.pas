unit UFormPedidosAReceber;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  Vcl.ComCtrls, dxCore, cxDateUtils, cxCalendar, cxStyles, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, Vcl.DBCtrls,
  Vcl.Mask;

type
  TFormPedidosAReceber = class(TForm)
    Panel2: TPanel;
    btConsultar: TBitBtn;
    BitBtn1: TBitBtn;
    QContasReceber: TFDQuery;
    DSContasReceber: TDataSource;
    Panel3: TPanel;
    Panel8: TPanel;
    Label1: TLabel;
    cbCliente: TcxLookupComboBox;
    Label11: TLabel;
    dtInicio: TcxDateEdit;
    Label12: TLabel;
    dtFim: TcxDateEdit;
    QPesqClienteFiltro: TFDQuery;
    GuidField1: TGuidField;
    WideStringField1: TWideStringField;
    DSClienteFiltro: TDataSource;
    gridPedidos: TcxGrid;
    gridTablePedidos: TcxGridDBTableView;
    gridLevelPedidos: TcxGridLevel;
    QContasRecebernome: TWideStringField;
    QContasReceberid: TGuidField;
    QContasReceberdata_pedido: TDateField;
    QContasRecebervalor_total: TBCDField;
    QContasReceberdesconto: TBCDField;
    QContasReceberpedido_id: TGuidField;
    QContasReceberpagamento_id: TIntegerField;
    QContasReceberdescricao: TWideStringField;
    QContasReceberdata_prevista: TDateField;
    QContasRecebervalor_pagar: TBCDField;
    gridTablePedidosnome: TcxGridDBColumn;
    gridTablePedidosid: TcxGridDBColumn;
    gridTablePedidosdata_pedido: TcxGridDBColumn;
    gridTablePedidosvalor_total: TcxGridDBColumn;
    gridTablePedidosdesconto: TcxGridDBColumn;
    gridTablePedidosdescricao: TcxGridDBColumn;
    gridTablePedidosdata_prevista: TcxGridDBColumn;
    gridTablePedidosvalor_pagar: TcxGridDBColumn;
    QContasRecebersituacao: TWideMemoField;
    gridTablePedidossituacao: TcxGridDBColumn;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    DBMemo1: TDBMemo;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    DBEdit4: TDBEdit;
    DBEdit5: TDBEdit;
    DBEdit6: TDBEdit;
    updaSQL: TFDCommand;
    btConfirma: TBitBtn;
    chkApagar: TCheckBox;
    QContasReceberdata_pagamento: TDateField;
    QContasRecebervalor_pago: TBCDField;
    gridTablePedidosdata_pagamento: TcxGridDBColumn;
    gridTablePedidosvalor_pago: TcxGridDBColumn;
    Label9: TLabel;
    DBEdit7: TDBEdit;
    Label10: TLabel;
    DBEdit8: TDBEdit;
    rgData: TRadioGroup;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btConsultarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure QContasReceberBeforeOpen(DataSet: TDataSet);
    procedure gridTablePedidosCustomDrawCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableDataCellViewInfo;
      var ADone: Boolean);
    procedure QContasReceberAfterScroll(DataSet: TDataSet);
    procedure QContasReceberAfterRefresh(DataSet: TDataSet);
    procedure btConfirmaClick(Sender: TObject);
    procedure QContasReceberAfterOpen(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormPedidosAReceber: TFormPedidosAReceber;

implementation

{$R *.dfm}

uses UDMPrincipal;

procedure TFormPedidosAReceber.btConfirmaClick(Sender: TObject);
begin
  if MessageDlg('Confirma pagamento do pedido selecionado?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    updaSQL.ParamByName('PPEDIDOID').Value := QContasReceberpedido_id.Value;
    updaSQL.ParamByName('PPAGAMENTOID').Value := QContasReceberpagamento_id.Value;
    updaSQL.Execute;
    QContasReceber.Refresh;
  end;
end;

procedure TFormPedidosAReceber.btConsultarClick(Sender: TObject);
begin
  QContasReceber.Close;
  QContasReceber.Open;
end;

procedure TFormPedidosAReceber.FormActivate(Sender: TObject);
begin
  if WindowState <> wsMaximized then
    WindowState := wsMaximized;
end;

procedure TFormPedidosAReceber.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TFormPedidosAReceber.FormDestroy(Sender: TObject);
begin
  FormPedidosAReceber := nil;
end;

procedure TFormPedidosAReceber.FormShow(Sender: TObject);
begin
  QPesqClienteFiltro.Open;
  dtInicio.Date := Now;
  dtFim.Date := Now;
  QContasReceber.Open;
end;

procedure TFormPedidosAReceber.gridTablePedidosCustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Item = gridTablePedidossituacao then
  begin
    if AViewInfo.GridRecord.Values[gridTablePedidossituacao.Index] = 'Vencida' then
      ACanvas.Font.Color := clRed
    else if AViewInfo.GridRecord.Values[gridTablePedidossituacao.Index] = 'Vencendo hoje' then
      ACanvas.Font.Color := $000045FF
    else if AViewInfo.GridRecord.Values[gridTablePedidossituacao.Index] = 'A vencer' then
      ACanvas.Font.Color := clBlue
    else
     ACanvas.Font.Color := clGreen;
  end;
end;

procedure TFormPedidosAReceber.QContasReceberAfterOpen(DataSet: TDataSet);
begin
  btConfirma.Enabled := (QContasReceber.RecordCount > 0) and DMPrincipal.temPermissao(DMPrincipal.CONTAS_RECEBER_SALVAR);
end;

procedure TFormPedidosAReceber.QContasReceberAfterRefresh(DataSet: TDataSet);
begin
  btConfirma.Enabled := (QContasRecebersituacao.AsString <> 'Pago') and DMPrincipal.temPermissao(DMPrincipal.CONTAS_RECEBER_SALVAR);
end;

procedure TFormPedidosAReceber.QContasReceberAfterScroll(DataSet: TDataSet);
begin
  btConfirma.Enabled := (QContasRecebersituacao.AsString <> 'Pago') and DMPrincipal.temPermissao(DMPrincipal.CONTAS_RECEBER_SALVAR);
end;

procedure TFormPedidosAReceber.QContasReceberBeforeOpen(DataSet: TDataSet);
begin
  QContasReceber.Params.ClearValues;
  if cbCliente.EditValue <> (Null) then
    QContasReceber.ParamByName('pid').Value := cbCliente.EditValue;
  if dtInicio.Text <> EmptyStr then
  begin
    if rgData.ItemIndex = 0 then
      QContasReceber.ParamByName('pdtinipre').AsDate := dtInicio.Date
    else
      QContasReceber.ParamByName('pdtinipag').AsDate := dtInicio.Date;
  end;
  if dtFim.Text <> EmptyStr then
  begin
    if rgData.ItemIndex = 0 then
      QContasReceber.ParamByName('pdtfimpre').AsDate := dtFim.Date
    else
      QContasReceber.ParamByName('pdtfimpag').AsDate := dtFim.Date;
  end;
  if chkApagar.Checked then
    QContasReceber.ParamByName('PAPAGAR').AsBoolean := True;
end;

end.
