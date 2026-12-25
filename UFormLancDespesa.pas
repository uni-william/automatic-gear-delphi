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
  cxDBLookupComboBox, Vcl.DBCtrls, cxMemo, cxCurrencyEdit;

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
    QDespesas: TFDQuery;
    IntegerField1: TIntegerField;
    WideStringField1: TWideStringField;
    DSDespesas: TDataSource;
    Label2: TLabel;
    cbDespesa: TDBLookupComboBox;
    QLancDespesasvalor: TBCDField;
    tablevalor: TcxGridDBColumn;
    Label4: TLabel;
    dtData: TcxDateEdit;
    Label6: TLabel;
    edtValor: TcxCurrencyEdit;
    Label7: TLabel;
    mmObs: TcxMemo;
    insertSQL: TFDCommand;
    updateSQL: TFDCommand;
    QLancDespesasdespesa_id: TIntegerField;
    deleteSQL: TFDCommand;
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure QLancDespesasBeforeOpen(DataSet: TDataSet);
    procedure btConsultarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btSalvarClick(Sender: TObject);
    procedure btNovoClick(Sender: TObject);
    procedure btVoltarClick(Sender: TObject);
    procedure btnNovoClick(Sender: TObject);
    procedure tableDblClick(Sender: TObject);
    procedure btExcluirClick(Sender: TObject);
  private
    { Private declarations }
    procedure limparCampos;
    function validarCampos : boolean;
    procedure inserirLancDespesa(sUuid : String; iDespesaId : Integer; dData : TDate; fValor : Double; sObs : String);
    procedure atualizarLancDespesa(sUuid : String; iDespesaId : Integer; dData : TDate; fValor : Double; sObs : String);
    procedure carregarLancamento;
  public
    { Public declarations }
    uuidLancamento : String;
  end;

var
  FormLancDespesa: TFormLancDespesa;

implementation

{$R *.dfm}

uses UDMPrincipal, UUltils;

procedure TFormLancDespesa.atualizarLancDespesa(sUuid: String;
  iDespesaId: Integer; dData: TDate; fValor: Double; sObs: String);
begin
  updateSQL.ParamByName('pid').Value := sUuid;
  updateSQL.ParamByName('pdespesa_id').AsInteger := iDespesaId;
  updateSQL.ParamByName('pdata').AsDate := dData;
  updateSQL.ParamByName('pvalor').AsFloat := fValor;
  if sObs <> EmptyStr then
    updateSQL.ParamByName('pobs').AsString := sObs
  else
    updateSQL.ParamByName('pobs').Clear;
  updateSQL.ParamByName('puser_id').AsInteger := DMPrincipal.userIdLoagado;
  updateSQL.Execute;
end;

procedure TFormLancDespesa.btConsultarClick(Sender: TObject);
begin
  QLancDespesas.Close;
  QLancDespesas.Open;
end;

procedure TFormLancDespesa.btExcluirClick(Sender: TObject);
begin
  if MessageDlg('Confirmar exlusão de despesa?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    deleteSQL.ParamByName('pid').Value := uuidLancamento;
    deleteSQL.Execute;
    ShowMessage('Registro excuído com sucesso!');
    limparCampos;
    if QLancDespesas.Active then
      QLancDespesas.Refresh;
  end;
end;

procedure TFormLancDespesa.btnNovoClick(Sender: TObject);
begin
  limparCampos;
  pcPrincipal.ActivePage := tsCad;
end;

procedure TFormLancDespesa.btNovoClick(Sender: TObject);
begin
  limparCampos;
end;

procedure TFormLancDespesa.btSalvarClick(Sender: TObject);
begin
  if validarCampos then
  begin
    if uuidLancamento = EmptyStr then
    begin
      uuidLancamento := GerarUUID;
      inserirLancDespesa(uuidLancamento, cbDespesa.KeyValue, dtData.Date, edtValor.Value, mmObs.Lines.Text);
    end
    else
      atualizarLancDespesa(uuidLancamento, cbDespesa.KeyValue, dtData.Date, edtValor.Value, mmObs.Lines.Text);
    ShowMessage('Registro salvo com sucesso!');
    btExcluir.Enabled := DMPrincipal.temPermissao(DMPrincipal.LANCAMENTO_DESPESA_SALVAR);
    if QLancDespesas.Active then
      QLancDespesas.Refresh;
  end;
end;

procedure TFormLancDespesa.btVoltarClick(Sender: TObject);
begin
  pcPrincipal.ActivePage := tsPesq;
end;

procedure TFormLancDespesa.carregarLancamento;
begin
  if (QLancDespesas.Active = true) and (QLancDespesas.RecordCount > 0) then
  begin
    uuidLancamento := QLancDespesasid.AsString;
    cbDespesa.KeyValue := QLancDespesasdespesa_id.Value;
    dtData.Date := QLancDespesasdata.Value;
    edtValor.Value := QLancDespesasvalor.AsFloat;
    mmObs.Lines.Text := QLancDespesasobs.Text;
    pcPrincipal.ActivePage := tsCad;
    btSalvar.Enabled := DMPrincipal.temPermissao(DMPrincipal.LANCAMENTO_DESPESA_SALVAR);
    btExcluir.Enabled := DMPrincipal.temPermissao(DMPrincipal.LANCAMENTO_DESPESA_SALVAR);
  end;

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
    QDespesas.Open;
    QLancDespesas.Close;
    QLancDespesas.Open;
    limparCampos;
end;

procedure TFormLancDespesa.inserirLancDespesa(sUuid: String;
  iDespesaId: Integer; dData: TDate; fValor: Double; sObs: String);
begin
  insertSQL.ParamByName('pid').Value := sUuid;
  insertSQL.ParamByName('pdespesa_id').AsInteger := iDespesaId;
  insertSQL.ParamByName('pdata').AsDate := dData;
  insertSQL.ParamByName('pvalor').AsFloat := fValor;
  if sObs <> EmptyStr then
    insertSQL.ParamByName('pobs').AsString := sObs
  else
    insertSQL.ParamByName('pobs').Clear;
  insertSQL.ParamByName('puser_id').AsInteger := DMPrincipal.userIdLoagado;
  insertSQL.Execute;

end;

procedure TFormLancDespesa.limparCampos;
begin
  uuidLancamento := '';
  QDespesas.First;
  cbDespesa.KeyValue := QDespesas.FieldByName('id').Value;
  edtValor.Clear;
  mmObs.Lines.Clear;
  dtData.Date := Now;
  btExcluir.Enabled := False;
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

procedure TFormLancDespesa.tableDblClick(Sender: TObject);
begin
  carregarLancamento;
end;

function TFormLancDespesa.validarCampos: boolean;
begin
  if dtData.Text = EmptyStr then
  begin
    MessageDlg('Campo data é obrigatório!', mtWarning, [mbOk], 0);
    dtData.SetFocus;
    Result := false;
  end
  else if edtValor.Text = EmptyStr then
  begin
    MessageDlg('Campo valor é obrigatório!', mtWarning, [mbOk], 0);
    edtValor.SetFocus;
    Result := false;
  end
  else if edtValor.Value < 0 then
  begin
    MessageDlg('O valor não pode ser negativo!', mtWarning, [mbOk], 0);
    edtValor.SetFocus;
    Result := false;
  end
  else
    Result := true;
end;

end.
