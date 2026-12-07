unit uItem.Management.Presenter;

interface

uses
  System.SysUtils,
  Vcl.Forms,
  Vcl.StdCtrls,
  Vcl.Controls,
  System.Generics.Collections,
  Data.db,
  FireDac.Comp.Client,
  uItem,
  uIItem.Service,
  uFrm.Items.Edit,
  Lib.Management.Forms;

type
  TItemManagementPreseanter = class
    private
      FService: IItemService;
      FMemoryTable: TFDMemTable;
      FDatasource: TDataSource;

      constructor Create(aService: IItemService);
      procedure CriarComponentes;
      procedure CriarFieldsMemoryTable;
    public
      class function New(aService: IItemService): TItemManagementPreseanter;
      destructor Destroy; override;

      property Datasource: TDataSource read FDatasource;

      procedure Add;
      procedure Edit;
      procedure Delete(aId: Integer);

      procedure GetAll;
  end;

implementation

{ TItemManagementPreseanter }

class function TItemManagementPreseanter.New(aService: IItemService): TItemManagementPreseanter;
begin
  Result := Self.Create(aService);
end;

procedure TItemManagementPreseanter.Add;
var
  oFormItemsEdit: TFrmItemsEdit;
begin
  oFormItemsEdit := TFrmItemsEdit.New(tpAdd);
  try
    oFormItemsEdit.ShowModal;

    if oFormItemsEdit.ModalResult = mrOk  then
      begin
        FService.Add(oFormItemsEdit.Item);
      end;
  finally
    oFormItemsEdit.Free;
    GetAll;
  end;
end;

constructor TItemManagementPreseanter.Create(aService: IItemService);
begin
  FService := aService;

  CriarComponentes;
  CriarFieldsMemoryTable;
  FMemoryTable.CreateDataSet;
end;

procedure TItemManagementPreseanter.CriarComponentes;
begin
  FMemoryTable := TFDMemTable.Create(nil);
  FDatasource := TDataSource.Create(nil);
  FDatasource.DataSet := FMemoryTable;
end;

procedure TItemManagementPreseanter.CriarFieldsMemoryTable;
begin
  FMemoryTable.FieldDefs.Add('ID', ftInteger, 0, True);
  FMemoryTable.FieldDefs.Add('DESCRIPTION', ftString, 50, True);
  FMemoryTable.FieldDefs.Add('MARKET_PRICE', ftInteger, 0, True);
  FMemoryTable.FieldDefs.Add('PRODUCTION_COAST', ftInteger, 0, True);
end;

procedure TItemManagementPreseanter.Delete(aId: Integer);
begin
  FService.Delete(aId);
  GetAll;
end;

destructor TItemManagementPreseanter.Destroy;
begin
  FDatasource.Free;
  FMemoryTable.Free;
  inherited;
end;

procedure TItemManagementPreseanter.Edit;
var
  oFormItemsEdit: TFrmItemsEdit;
  oItem: TItem;
begin
  oItem := FService.GetById(FMemoryTable.FieldByName('ID').AsInteger);
  oFormItemsEdit := TFrmItemsEdit.New(tpEdit, oItem);
  try
    oFormItemsEdit.ShowModal;

    if oFormItemsEdit.ModalResult = mrOk  then
      FService.Edit(oFormItemsEdit.Item);
  finally
    oFormItemsEdit.Free;
    GetAll;
  end;
end;

procedure TItemManagementPreseanter.GetAll;
var
  LItems: TList<TItem>;
  LItem: TItem;
begin
  LItems := FService.GetAll;
  if LItems = nil then
    Exit;

  try
    if not FMemoryTable.Active then
      FMemoryTable.CreateDataSet;

    FMemoryTable.DisableControls;
    try
      FMemoryTable.EmptyDataSet;

      for LItem in LItems do
      begin
        FMemoryTable.Append;
        FMemoryTable.FieldByName('ID').AsInteger := LItem.ID;
        FMemoryTable.FieldByName('DESCRIPTION').AsString := LItem.Description;
        FMemoryTable.FieldByName('MARKET_PRICE').AsInteger := LItem.MarketPrice;
        FMemoryTable.FieldByName('PRODUCTION_COAST').AsInteger := LItem.ProductionCoast;
        FMemoryTable.Post;
      end;
    finally
      FMemoryTable.EnableControls;
    end;
  finally
    LItems.Free;
  end;
end;

end.

