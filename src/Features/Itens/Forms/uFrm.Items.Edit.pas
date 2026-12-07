unit uFrm.Items.Edit;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls,
  Vcl.Imaging.pngimage, Vcl.ButtonStylesAttributes, Vcl.StyledButton,
  Lib.Management.Forms, uItem;

type
  TFrmItemsEdit = class(TForm)
    pnlBackground: TPanel;
    pnlEdit: TPanel;
    Image1: TImage;
    Label1: TLabel;
    Panel2: TPanel;
    pnlAdd: TPanel;
    Image2: TImage;
    Label2: TLabel;
    Panel3: TPanel;
    pnlContent: TPanel;
    pnlButtons: TPanel;
    btnCancelar: TStyledButton;
    btnSalvar: TStyledButton;
    pnlId: TPanel;
    Label6: TLabel;
    edtId: TEdit;
    edtDescricao: TEdit;
    edtCustoProducao: TEdit;
    Label3: TLabel;
    edtValorMercado: TEdit;
    Label4: TLabel;
    Label5: TLabel;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnSalvarClick(Sender: TObject);
  private
    { Private declarations }
    FTypeChange: TTypeChange;
    FItem: TItem;
    procedure ChangeVisibilityByTypeChange;
    procedure FillItemValuesOnEdit;
  public
    { Public declarations }
    constructor New(aTypeChange: TTypeChange; aItem: TItem = nil);

    property Item: TItem read FItem write FItem;
  end;

var
  FrmItemsEdit: TFrmItemsEdit;

implementation

{$R *.dfm}

{ TFrmItemsEdit }

procedure TFrmItemsEdit.btnSalvarClick(Sender: TObject);
begin
  FItem.Description := edtDescricao.Text;
  FItem.MarketPrice := StrToInt(edtValorMercado.Text);
  FItem.ProductionCoast := StrToInt(edtCustoProducao.Text);

  ModalResult := mrOk;
end;

procedure TFrmItemsEdit.ChangeVisibilityByTypeChange;
begin
  if FTypeChange = tpAdd then
    begin
      pnlAdd.Visible := True;
      pnlEdit.Visible := False;
      pnlId.Visible := False;

    end
  else
    begin
      pnlAdd.Visible := False;
      pnlEdit.Visible := True;
      pnlId.Visible := True;
    end;
end;

procedure TFrmItemsEdit.FillItemValuesOnEdit;
begin
  edtId.Text := FItem.ID.ToString;
  edtDescricao.Text := FItem.Description;
  edtValorMercado.Text := FItem.MarketPrice.ToString;
  edtCustoProducao.Text := FItem.ProductionCoast.ToString;
end;

constructor TFrmItemsEdit.New(aTypeChange: TTypeChange; aItem: TItem = nil);
begin
  inherited Create(nil);

  FTypeChange := aTypeChange;
  FItem := aItem;

  if FItem = nil then
    FItem := TItem.Create;

  if FTypeChange = tpEdit then
    FillItemValuesOnEdit;

  ChangeVisibilityByTypeChange;
end;

procedure TFrmItemsEdit.btnCancelarClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

end.
