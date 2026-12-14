unit uRecipe.Repository;

interface

uses
  System.SysUtils,
  FireDac.Comp.Client,
  System.Generics.Collections,
  uIConnection,
  uIRecipe.Repository,
  uRecipe,
  uRecipeItem,
  uItem;

type
  TRecipeRepository = class(TInterfacedObject, IRecipeRepository)
    private
      FConnection: IConnection;

      constructor Create(aConnection: IConnection);
      destructor Destroy;

      procedure SaveRecipe(aRecipe: TRecipe; out aId: Integer);
      procedure SaveRecipeItems(aItems: TList<TRecipeItem>; aRecipeId: Integer);

      procedure EditRecipeById(aRecipe: TRecipe);

      procedure DeleteRecipe(aId: Integer);
      procedure DeleteRecipeItems(aRecipeId: Integer);

      function GetLastRecipeId: Integer;
      function GetLastRecipeItemId: Integer;
    public
      class function New(aConnection: IConnection): IRecipeRepository;

      procedure Add(aRecipe: TRecipe);
      procedure Delete(aId: Integer);
      procedure EditRecipe(aRecipe: TRecipe);

      function GetRecipeByDescription(aDescription: String): TRecipe;
      function GetRecipeById(aId: Integer): TRecipe;
      function GetAll: TList<TRecipe>;
      function GetAllRecipeItems(aRecipeId: Integer): TObjectList<TRecipeItem>;
      function GetItemById(aItemId: Integer): TItem;
  end;
implementation

{ TRecipeRepository }

class function TRecipeRepository.New(
  aConnection: IConnection): IRecipeRepository;
begin
  Result := Self.Create(aConnection);
end;

procedure TRecipeRepository.SaveRecipe(aRecipe: TRecipe; out aId: Integer);
var
  oQuery: TFDQuery;
begin
  oQuery := TFDQuery.Create(nil);
  try
    oQuery.Connection := FConnection.GetConnectionComponent;
    oQuery.SQL.Add('INSERT INTO RECIPES VALUES(:ID, :DESCRIPTION)');
    oQuery.ParamByName('ID').AsInteger := GetLastRecipeId + 1;
    oQuery.ParamByName('DESCRIPTION').AsString := aRecipe.Description;

    aId := GetLastRecipeId + 1;

    oQuery.ExecSQL;
  finally
    oQuery.Free;
  end;
end;

procedure TRecipeRepository.SaveRecipeItems(aItems: TList<TRecipeItem>; aRecipeId: Integer);
var
  oQuery: TFDQuery;
  lRecipeItem: TRecipeItem;
begin
  oQuery := TFDQuery.Create(nil);
  try
    oQuery.Connection := FConnection.GetConnectionComponent;

    for lRecipeItem in aItems do
      begin
        oQuery.SQL.Clear;

        oQuery.SQL.Add('INSERT INTO RECIPE_ITEMS VALUES(:ID, :ITEM_ID, :QUANTITY, :RECIPE_ID)');
        oQuery.ParamByName('ID').AsInteger := GetLastRecipeItemId + 1;
        oQuery.ParamByName('ITEM_ID').AsInteger := lRecipeItem.Item.ID;
        oQuery.ParamByName('QUANTITY').AsInteger := lRecipeItem.Quantity;
        oQuery.ParamByName('RECIPE_ID').AsInteger := aRecipeId;

        oQuery.ExecSQL;
      end;
  finally
    oQuery.Free;
  end;
end;

procedure TRecipeRepository.Delete(aId: Integer);
begin
  FConnection.GetConnectionComponent.StartTransaction;
  try
    DeleteRecipeItems(aId);
    DeleteRecipe(aiD);
  except on E: Exception do
    FConnection.GetConnectionComponent.Rollback;
  end;

  FConnection.GetConnectionComponent.Commit;
end;

procedure TRecipeRepository.DeleteRecipe(aId: Integer);
var
  oQuery: TFDQuery;
begin
  oQuery := TFDQuery.Create(nil);
  try
    oQuery.Connection := FConnection.GetConnectionComponent;

    oQuery.SQL.Add('DELETE FROM RECIPES WHERE ID = :ID');
    oQuery.ParamByName('ID').AsInteger := aId;

    oQuery.ExecSQL;
  finally
    oQuery.Free;
  end;
end;

procedure TRecipeRepository.DeleteRecipeItems(aRecipeId: Integer);
var
  oQuery: TFDQuery;
begin
  oQuery := TFDQuery.Create(nil);
  try
    oQuery.Connection := FConnection.GetConnectionComponent;

    oQuery.SQL.Add('DELETE FROM RECIPE_ITEMS WHERE RECIPE_ID = :ID');
    oQuery.ParamByName('ID').AsInteger := aRecipeId;

    oQuery.ExecSQL;
  finally
    oQuery.Free;
  end;
end;

constructor TRecipeRepository.Create(aConnection: IConnection);
begin
  FConnection := aConnection;
end;

destructor TRecipeRepository.Destroy;
begin

end;

procedure TRecipeRepository.EditRecipe(aRecipe: TRecipe);
begin
  FConnection.GetConnectionComponent.StartTransaction;
  try
    EditRecipeById(aRecipe);
    DeleteRecipeItems(aRecipe.Id);
    SaveRecipeItems(aRecipe.Items, aRecipe.Id);
    FConnection.GetConnectionComponent.Commit;
  except
    FConnection.GetConnectionComponent.Rollback;
    raise;
  end;
end;

procedure TRecipeRepository.EditRecipeById(aRecipe: TRecipe);
var
  oQuery: TFDQuery;
begin
  oQuery := TFDQuery.Create(nil);
  try
    oQuery.Connection := FConnection.GetConnectionComponent;
    oQuery.SQL.Add('UPDATE RECIPES SET description = :description' +
                   ' WHERE id = :id');
    oQuery.ParamByName('id').AsInteger := aRecipe.Id;
    oQuery.ParamByName('description').AsString := aRecipe.Description;

    oQuery.ExecSQL;
    finally
    oQuery.Free;
  end;
end;

function TRecipeRepository.GetAll: TList<TRecipe>;
var
  oQuery: TFDQuery;
  lRecipe: TRecipe;
begin
  Result := TList<TRecipe>.Create;

  oQuery := TFDQuery.Create(nil);
  try
    oQuery.Connection := FConnection.GetConnectionComponent;
    oQuery.SQL.Add('SELECT * FROM RECIPES');
    oQuery.Open;

    oQuery.First;
    while not oQuery.Eof do
      begin
        lRecipe := TRecipe.Create;
        lRecipe.Id := oQuery.FieldByName('ID').AsInteger;
        lRecipe.Description := oQuery.FieldByName('DESCRIPTION').AsString;

        Result.Add(lRecipe);
        oQuery.Next;
      end;
  finally
    oQuery.Free;
  end;
end;

function TRecipeRepository.GetAllRecipeItems(
  aRecipeId: Integer): TObjectList<TRecipeItem>;
var
  I: integer;
  oQuery: TFDQuery;
  lRecipeItem: TRecipeItem;
begin
  Result := TObjectList<TRecipeItem>.Create;

  oQuery := TFDQuery.Create(nil);
  try
    oQuery.Connection := FConnection.GetConnectionComponent;
    oQuery.SQL.Add('SELECT * FROM RECIPE_ITEMS WHERE RECIPE_ID = :RECIPEID ORDER BY ID');
    oQuery.ParamByName('RECIPEID').AsInteger := aRecipeId;
    oQuery.Open;

    oQuery.First;
    for I := 0 to oQuery.RecordCount - 1 do
      begin
        lRecipeItem := TRecipeItem.Create;
        lRecipeItem.Id := oQuery.FieldByName('ID').AsInteger;
        lRecipeItem.Item := GetItemById(oQuery.FieldByName('ITEM_ID').AsInteger);
        lRecipeItem.Quantity :=  oQuery.FieldByName('QUANTITY').AsInteger;

        Result.Add(lRecipeItem);

        oQuery.Next;
      end;
  finally
    oQuery.Free;
  end;
end;

function TRecipeRepository.GetItemById(aItemId: Integer): TItem;
var
  oQuery: TFDQuery;
begin
  oQuery := TFDQuery.Create(nil);
  try
    oQuery.Connection := FConnection.GetConnectionComponent;
    oQuery.SQL.Add('SELECT * FROM ITEMS WHERE ID = :ID');
    oQuery.ParamByName('ID').AsInteger := aItemId;
    oQuery.Open;

    Result := TItem.Create;
    Result.ID := oQuery.FieldByName('ID').AsInteger;
    Result.Description := oQuery.FieldByName('DESCRIPTION').AsString;
    Result.MarketPrice := oQuery.FieldByName('MARKET_PRICE').AsInteger;
    Result.ProductionCoast := oQuery.FieldByName('PRODUCTION_COAST').AsInteger;
  finally
    oQuery.Free;
  end;
end;

function TRecipeRepository.GetLastRecipeId: Integer;
var
  oQuery: TFDQuery;
begin
  oQuery := TFDQuery.Create(nil);
  try
    oQuery.Connection := FConnection.GetConnectionComponent;
    oQuery.SQL.Add('SELECT MAX(ID) AS ID FROM RECIPES');
    oQuery.Open;

    Result := oQuery.FieldByName('ID').AsInteger;
  finally
    oQuery.Free;
  end;
end;

function TRecipeRepository.GetLastRecipeItemId: Integer;
var
  oQuery: TFDQuery;
begin
  oQuery := TFDQuery.Create(nil);
  try
    oQuery.Connection := FConnection.GetConnectionComponent;
    oQuery.SQL.Add('SELECT MAX(ID) AS ID FROM RECIPE_ITEMS');
    oQuery.Open;

    Result := oQuery.FieldByName('ID').AsInteger; 
  finally
    oQuery.Free;
  end;
end;

function TRecipeRepository.GetRecipeByDescription(
  aDescription: String): TRecipe;
var
  i: Integer;
  oQuery: TFDQuery;
  lRecipe: TRecipe;
  lRecipeItems: TObjectList<TRecipeItem>;
begin
  Result := TRecipe.Create;
  lRecipeItems := TObjectList<TRecipeItem>.Create;

  oQuery := TFDQuery.Create(nil);
  try
    oQuery.Connection := FConnection.GetConnectionComponent;
    oQuery.SQL.Add('SELECT * FROM RECIPES where description = :description');
    oQuery.ParamByName('description').AsString := aDescription;
    oQuery.Open;

    Result.Id := oQuery.FieldByName('ID').AsInteger;
    Result.Description := oQuery.FieldByName('DESCRIPTION').AsString;
    Result.Items := GetAllRecipeItems(oQuery.FieldByName('ID').AsInteger);
  finally
    oQuery.Free;
  end;
end;

function TRecipeRepository.GetRecipeById(aId: Integer): TRecipe;
var
  i: Integer;
  oQuery: TFDQuery;
  lRecipe: TRecipe;
  lRecipeItems: TObjectList<TRecipeItem>;
begin
  Result := TRecipe.Create;
  lRecipeItems := TObjectList<TRecipeItem>.Create;

  oQuery := TFDQuery.Create(nil);
  try
    oQuery.Connection := FConnection.GetConnectionComponent;
    oQuery.SQL.Add('SELECT * FROM RECIPES where id = :id');
    oQuery.ParamByName('ID').AsInteger := aId;
    oQuery.Open;

    Result.Id := oQuery.FieldByName('ID').AsInteger;
    Result.Description := oQuery.FieldByName('DESCRIPTION').AsString;
    Result.Items := GetAllRecipeItems(aId);
  finally
    oQuery.Free;
  end;
end;

procedure TRecipeRepository.Add(aRecipe: TRecipe);
var
  nRecipeId: Integer;
begin
  FConnection.GetConnectionComponent.StartTransaction;
  try
    SaveRecipe(aRecipe, nRecipeId);
    SaveRecipeItems(aRecipe.Items, nRecipeId);
  except on E: Exception do
    FConnection.GetConnectionComponent.Rollback;
  end;

  FConnection.GetConnectionComponent.Commit;
end;


end.
