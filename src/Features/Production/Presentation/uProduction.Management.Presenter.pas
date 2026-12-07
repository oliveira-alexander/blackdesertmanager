unit uProduction.Management.Presenter;

interface

uses
  VCLTee.TeCanvas,
  FireDac.Comp.Client,
  Data.DB,
  System.Generics.Collections,
  uRecipe,
  uProduction,
  uProductionItem,
  uIProduction.Service,
  uIRecipe.Service;

type
  TProductionManagementPresenter = class
    private
      FService: IProductionService;
      FRecipeService: IRecipeService;
      FDatasetItems: TFDMemTable;
      FDatasourceItems: TDataSource;

      constructor Create(aService: IProductionService; aRecipeService: IRecipeService);
      destructor destroy;

      procedure CreateDatasetFields;
    public
      class function New(aService: IProductionService; aRecipeService: IRecipeService): TProductionManagementPresenter;

      property Datasource: TDataSource read FDatasourceItems write FDatasourceItems;
      procedure FillRecipeCombobox(var aCombobox: TComboFlat);
      procedure GetRecipeItems(aRecipeDescription: String; aProductionQuantity: Integer);
  end;

implementation

{ TProductionManagementPresenter }

class function TProductionManagementPresenter.New(
  aService: IProductionService; aRecipeService: IRecipeService): TProductionManagementPresenter;
begin
  Result := Self.Create(aService, aRecipeService);
end;

constructor TProductionManagementPresenter.Create(aService: IProductionService; aRecipeService: IRecipeService);
begin
  FService := aService;
  FRecipeService := aRecipeService;

  FDatasetItems := TFDMemTable.Create(nil);
  CreateDatasetFields;
  FDatasetItems.CreateDataSet;

  FDatasourceItems := TDataSource.Create(nil);
  FDatasourceItems.DataSet := FDatasetItems;
end;

procedure TProductionManagementPresenter.CreateDatasetFields;
begin
  FDatasetItems.FieldDefs.Add('Item', ftString, 50, false);
  FDatasetItems.FieldDefs.Add('QtdBase', ftInteger, 0, false);
  FDatasetItems.FieldDefs.Add('QtdProducao', ftInteger, 0, false);
  FDatasetItems.FieldDefs.Add('CustoUnitario', ftInteger, 0, false);
  FDatasetItems.FieldDefs.Add('CustoProducao', ftInteger, 0, false);
end;

destructor TProductionManagementPresenter.destroy;
begin
  FDatasetItems.Free;
  FDatasourceItems.Free;
end;

procedure TProductionManagementPresenter.FillRecipeCombobox(
  var aCombobox: TComboFlat);
var
  lRecipes: TList<TRecipe>;
  lRecipe: TRecipe;
begin
  lRecipes := FRecipeService.GetRecipes;

  aCombobox.Items.Clear;

  for lRecipe in lRecipes do
    aComboBox.AddItem(lRecipe.Description, lRecipe);
end;

procedure TProductionManagementPresenter.GetRecipeItems(aRecipeDescription: String; aProductionQuantity : Integer);
var
  lProduction: TProduction;
  lProductionItem: TProductionItem;
  lRecipe: TRecipe;
begin
  lRecipe := FRecipeService.GetRecipeByDescription(aRecipeDescription);
  lProduction := FService.GetProductionByRecipeId(lRecipe.Id);

  FDatasetItems.Close;
  FDataSetItems.Open;

  for lProductionItem in lProduction.Items do
    begin
      FDatasetItems.Append;

      FDatasetItems.FieldByName('Item').AsString := lProductionItem.Description;
      FDatasetItems.FieldByName('QtdBase').AsInteger := lProductionItem.RecipeQuantity;
      FDatasetItems.FieldByName('QtdProducao').AsInteger := lProductionItem.RecipeQuantity * aProductionQuantity;
      FDatasetItems.FieldByName('CustoUnitario').AsInteger := lProductionItem.MarketPrice;
      FDatasetItems.FieldByName('CustoProducao').AsInteger := lProductionItem.ProductionCoast * aProductionQuantity;

      FDatasetItems.Post;
    end;
end;

end.
