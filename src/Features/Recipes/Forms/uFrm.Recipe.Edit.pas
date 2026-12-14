unit uFrm.Recipe.Edit;

interface

uses
  System.Generics.Collections,
  Lib.Management.Forms,
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Variants,
  System.Classes,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.Imaging.pngimage,
  Vcl.ExtCtrls,
  Vcl.StdCtrls,
  Vcl.ButtonStylesAttributes,
  VCLTee.TeCanvas,
  Vcl.StyledButton,
  uItem,
  uRecipe,
  uRecipeItem;

type
  TFrmRecipeEdit = class(TForm)
    pnlBackground: TPanel;
    pnlEditRecipe: TPanel;
    Label1: TLabel;
    Image1: TImage;
    Panel2: TPanel;
    pnlAddRecipe: TPanel;
    Label2: TLabel;
    Image2: TImage;
    pnlRecipeContent: TPanel;
    Panel1: TPanel;
    Label3: TLabel;
    Image3: TImage;
    Panel3: TPanel;
    pnlRecipe: TPanel;
    pnlRecipeItems: TPanel;
    pnlButtons: TPanel;
    btnCancelar: TStyledButton;
    btnSalvar: TStyledButton;
    pnlItem1: TPanel;
    Label4: TLabel;
    cbItem3: TComboFlat;
    Label5: TLabel;
    edtQuantidadeItem3: TEdit;
    Label6: TLabel;
    Panel5: TPanel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    cbItem4: TComboFlat;
    edtQuantidadeItem4: TEdit;
    Panel6: TPanel;
    Panel7: TPanel;
    Panel8: TPanel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    cbItem1: TComboFlat;
    edtQuantidadeItem1: TEdit;
    Panel10: TPanel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    cbItem2: TComboFlat;
    edtQuantidadeItem2: TEdit;
    Panel4: TPanel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    cbItem5: TComboFlat;
    edtQuantidadeItem5: TEdit;
    pnlId: TPanel;
    Label17: TLabel;
    Edit5: TEdit;
    Label16: TLabel;
    cbReceita: TComboFlat;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnSalvarClick(Sender: TObject);
  private
    { Private declarations }
    FTypeChange: TTypeChange;
    FRecipe: TRecipe;
    FItemsList: TList<TItem>;

    procedure ChangeVisibilityByTypeChange;
    procedure AddRecipe;
    procedure AddRecipeItem(aItemCombo: TComboFlat; aQuantityEdit: TEdit);
    procedure FillRecipeFields;
    procedure EditRecipe;
  public
    { Public declarations }
    constructor Create(aTypeChange: TTypeChange; aItemsList: TList<TItem>; aRecipe: TRecipe = nil);
    procedure FillItemComboBoxes(aItems: TList<TItem>);

    property Recipe: TRecipe read FRecipe write FRecipe;
  end;

var
  FrmRecipeEdit: TFrmRecipeEdit;

implementation

{$R *.dfm}

procedure TFrmRecipeEdit.AddRecipe;
begin
  FRecipe.Description := Trim(cbReceita.Text);

  AddRecipeItem(cbItem1, edtQuantidadeItem1);
  AddRecipeItem(cbItem2, edtQuantidadeItem2);
  AddRecipeItem(cbItem3, edtQuantidadeItem3);
  AddRecipeItem(cbItem4, edtQuantidadeItem4);
  AddRecipeItem(cbItem5, edtQuantidadeItem5);
end;

procedure TFrmRecipeEdit.AddRecipeItem(aItemCombo: TComboFlat;
  aQuantityEdit: TEdit);
var
  lRecipeItem: TRecipeItem;
begin
  if (aItemCombo.SelectedObject = nil) or (Trim(aQuantityEdit.Text) = EmptyStr) then
    Exit;

  lRecipeItem := TRecipeItem.Create;

  lRecipeItem.Item := TItem(aItemCombo.SelectedObject);
  lRecipeItem.Quantity := StrToInt(Trim(aQuantityEdit.Text));

  FRecipe.Items.Add(lRecipeItem);
end;

{ TForm1 }

procedure TFrmRecipeEdit.btnCancelarClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TFrmRecipeEdit.btnSalvarClick(Sender: TObject);
var
  lQuantity: Integer;
begin
  if Trim(cbReceita.Text) = EmptyStr then
  begin
    MessageDlg('Informe a descrição da receita.', mtWarning, [mbOK], 0);
    cbReceita.SetFocus;
    Exit;
  end;

  if ((cbItem1.SelectedObject <> nil) and
      (not TryStrToInt(Trim(edtQuantidadeItem1.Text), lQuantity) or (lQuantity <= 0))) or
     ((cbItem2.SelectedObject <> nil) and
      (not TryStrToInt(Trim(edtQuantidadeItem2.Text), lQuantity) or (lQuantity <= 0))) or
     ((cbItem3.SelectedObject <> nil) and
      (not TryStrToInt(Trim(edtQuantidadeItem3.Text), lQuantity) or (lQuantity <= 0))) or
     ((cbItem4.SelectedObject <> nil) and
      (not TryStrToInt(Trim(edtQuantidadeItem4.Text), lQuantity) or (lQuantity <= 0))) or
     ((cbItem5.SelectedObject <> nil) and
      (not TryStrToInt(Trim(edtQuantidadeItem5.Text), lQuantity) or (lQuantity <= 0))) then
  begin
    MessageDlg('Informe uma quantidade inteira maior que zero para cada item selecionado.', mtWarning, [mbOK], 0);
    Exit;
  end;

  if FTypeChange = tpAdd then
    AddRecipe
  else
    EditRecipe;

  ModalResult := mrOk;
end;

procedure TFrmRecipeEdit.ChangeVisibilityByTypeChange;
begin
  if FTypeChange = tpAdd then
    begin
      pnlAddRecipe.Visible := True;
      pnlEditRecipe.Visible := False;
      pnlId.Visible := False;
    end
  else
    begin
      pnlAddRecipe.Visible := False;
      pnlEditRecipe.Visible := True;
      pnlId.Visible := True;
    end;
end;

constructor TFrmRecipeEdit.Create(aTypeChange: TTypeChange; aItemsList: TList<TItem>; aRecipe: TRecipe = nil);
begin
  inherited Create(nil);

  FTypeChange := aTypeChange;
  FItemsList := aItemsList;

  FillItemComboBoxes(FItemsList);

  if aRecipe = nil then
    FRecipe := TRecipe.Create
  else
    FRecipe := aRecipe;

  if FTypeChange = tpEdit then
    FillRecipeFields;

  ChangeVisibilityByTypeChange;
end;

procedure TFrmRecipeEdit.EditRecipe;
begin
  FRecipe.Description := Trim(cbReceita.Text);

  FRecipe.Items.Clear;

  AddRecipeItem(cbItem1, edtQuantidadeItem1);
  AddRecipeItem(cbItem2, edtQuantidadeItem2);
  AddRecipeItem(cbItem3, edtQuantidadeItem3);
  AddRecipeItem(cbItem4, edtQuantidadeItem4);
  AddRecipeItem(cbItem5, edtQuantidadeItem5);
end;

procedure TFrmRecipeEdit.FillItemComboBoxes(aItems: TList<TItem>);
var
  i: Integer;
  lItem: TItem;
begin
  for I := 0 to Self.ComponentCount -1 do
    if Self.Components[i].ClassType = TComboFlat then
      begin
        TComboFlat(Self.Components[i]).Clear;

        for lItem in aItems do
          TComboFlat(Self.Components[i]).AddItem(lItem.Description, lItem);
      end;
end;

procedure TFrmRecipeEdit.FillRecipeFields;
begin
  edit5.Text := FRecipe.Id.ToString;
  cbReceita.Text := FRecipe.Description;

  if FRecipe.Items.Count >= 1 then
  begin
     cbItem1.Text := FRecipe.Items[0].Item.Description;
     cbItem1.ItemIndex := cbItem1.Items.IndexOf(cbItem1.Text);
     edtQuantidadeItem1.Text := FRecipe.Items[0].Quantity.ToString;
  end;

  if FRecipe.Items.Count >= 2 then
  begin
     cbItem2.Text := FRecipe.Items[1].Item.Description;
     cbItem2.ItemIndex := cbItem2.Items.IndexOf(cbItem2.Text);
     edtQuantidadeItem2.Text := FRecipe.Items[1].Quantity.ToString;
  end;

  if FRecipe.Items.Count >= 3 then
  begin
     cbItem3.Text := FRecipe.Items[2].Item.Description;
     cbItem3.ItemIndex := cbItem3.Items.IndexOf(cbItem3.Text);
     edtQuantidadeItem3.Text := FRecipe.Items[2].Quantity.ToString;
  end;

  if FRecipe.Items.Count >= 4 then
  begin
     cbItem4.Text := FRecipe.Items[3].Item.Description;
     cbItem4.ItemIndex := cbItem4.Items.IndexOf(cbItem4.Text);
     edtQuantidadeItem4.Text := FRecipe.Items[3].Quantity.ToString;
  end;

  if FRecipe.Items.Count >= 5 then
  begin
     cbItem5.Text := FRecipe.Items[4].Item.Description;
     cbItem5.ItemIndex := cbItem5.Items.IndexOf(cbItem5.Text);
     edtQuantidadeItem5.Text := FRecipe.Items[4].Quantity.ToString;
  end;

end;

end.
