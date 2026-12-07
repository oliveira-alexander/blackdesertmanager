unit uProduction.Repository;

interface

uses
  FireDAC.Comp.Client,
  uIProduction.Repository,
  uIConnection,
  uProduction,
  uProductionItem;

type
  TProductionRepository = class(TInterfacedObject, IProductionRepository)
    private
      FConnection: IConnection;

      Constructor Create(aConnection: IConnection);
      destructor Destroy;
    public
      class function New(aConnection: IConnection): IProductionRepository;
      function GetProductionRecipe(aId: Integer): TProduction;
  end;

implementation

{ TProductionRepository }

class function TProductionRepository.New(
  aConnection: IConnection): IProductionRepository;
begin
  Result := Self.Create(aConnection);
end;

constructor TProductionRepository.Create(aConnection: IConnection);
begin
  FConnection := aConnection;
end;

destructor TProductionRepository.Destroy;
begin

end;

function TProductionRepository.GetProductionRecipe(aId: Integer): TProduction;
var
  oQuery: TFDQuery;
  oProductionItem: TProductionItem;
  i: Integer;
begin
  Result := TProduction.Create;
  oQuery := TFDQuery.Create(nil);
  try
    oQuery.Connection := FConnection.GetConnectionComponent;

    oQuery.SQL.Add('SELECT r.description AS "recipe", ' +
      ' ri.quantity AS "quantity", ' +
      '	i.description AS "item_description", ' +
      '	i.market_price AS "market_price", ' +
      '	i.production_coast AS "production_coast" ' +
      '  FROM RECIPES r ' +
      '  LEFT JOIN RECIPE_ITEMS ri ' +
      '   ON r.ID = ri.Recipe_id ' +
      '  LEFT JOIN ITEMS i ' +
      '   ON ri.item_id = i.id ' +
      ' WHERE r.ID = :ID ' +
      ' ORDER BY ri.id');

    oQuery.ParamByName('ID').AsInteger := aId;

    oQuery.Open;

    oQuery.First;
    if oQuery.RecordCount > 0 then
      begin
        Result.Id := aId;
        Result.Description := oQuery.FieldByName('recipe').AsString;

        for i := 0 to oQuery.RecordCount - 1 do
          begin
            oProductionItem := TProductionItem.Create;
            oProductionItem.Description := oQuery.FieldByName('item_description').AsString;
            oProductionItem.RecipeQuantity := oQuery.FieldByName('quantity').AsInteger;
            oProductionItem.MarketPrice := oQuery.FieldByName('market_price').AsInteger;
            oProductionItem.ProductionCoast := oQuery.FieldByName('production_coast').AsInteger;

            Result.Items.Add(oProductionItem);

            oQuery.Next;
          end;
      end;
  finally
    oQuery.Free;
  end;
end;



end.
