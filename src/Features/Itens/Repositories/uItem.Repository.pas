unit uItem.Repository;

interface

uses
  FireDac.Comp.Client,
  System.Generics.Collections,
  uIItem.Repository,
  uItem,
  uIConnection;

type
  TItemRepository = class(TInterfacedObject, IItemRepository)
  private
    FConnection: IConnection;

    constructor Create(aConnection: IConnection);
    destructor Destroy; override;

    function GetLastId: Integer;
  public
    class function New(aConnection: IConnection): IItemRepository;

    procedure Add(aItem: TItem);
    procedure Edit(aItem: TItem);
    procedure Delete(aId: Integer);

    function GetById(aId: integer): TItem;
    function GetAll: TList<TItem>;
  end;

implementation

{ TItemRepository }

class function TItemRepository.New(aConnection: IConnection): IItemRepository;
begin
  Result := Self.Create(aConnection);
end;

constructor TItemRepository.Create;
begin
  FConnection := aConnection;
end;

procedure TItemRepository.Add(aItem: TItem);
var
  oQuery: TFDQuery;
begin
  oQuery := TFDQuery.Create(nil);
  try
    oQuery.Connection := FConnection.GetConnectionComponent;
    oQuery.SQL.Add('INSERT INTO ITEMS VALUES (:ID, :DESCRIPTION, :MARKET_PRICE, :PRODUCTION_COAST)');
    oQuery.ParamByName('ID').AsInteger := GetLastId + 1;
    oQuery.ParamByName('DESCRIPTION').AsString := aItem.Description;
    oQuery.ParamByName('MARKET_PRICE').AsInteger := aItem.MarketPrice;
    oQuery.ParamByName('PRODUCTION_COAST').AsInteger := aItem.ProductionCoast;

    oQuery.ExecSQL;
  finally
    oQuery.Free;
  end;
end;

procedure TItemRepository.Delete(aId: Integer);
var
  oQuery: TFDQuery;
begin
  oQuery := TFDQuery.Create(nil);
  try
    oQuery.Connection := FConnection.GetConnectionComponent;
    oQuery.SQL.Add('DELETE FROM items WHERE ID = :ID');
    oQuery.ParamByName('ID').AsInteger := aId;
    oQuery.ExecSQL;
  finally
    oQuery.Free;
  end;
end;

destructor TItemRepository.Destroy;
begin

  inherited;
end;

procedure TItemRepository.Edit(aItem: TItem);
var
  oQuery: TFDQuery;
begin
  oQuery := TFDQuery.Create(nil);
  try
    oQuery.Connection := FConnection.GetConnectionComponent;
    oQuery.SQL.Add('UPDATE ITEMS SET DESCRIPTION = :DESCRIPTION, MARKET_PRICE = :MARKET_PRICE, PRODUCTION_COAST = :PRODUCTION_COAST WHERE ID = :ID');
    oQuery.ParamByName('ID').AsInteger := aItem.ID;
    oQuery.ParamByName('DESCRIPTION').AsString := aItem.Description;
    oQuery.ParamByName('MARKET_PRICE').AsInteger := aItem.MarketPrice;
    oQuery.ParamByName('PRODUCTION_COAST').AsInteger := aItem.ProductionCoast;

    oQuery.ExecSQL;
  finally
    oQuery.Free;
  end;
end;

function TItemRepository.GetAll: TList<TItem>;
var
  lQuery: TFDQuery;
  lItem: TItem;
  i: integer;
begin
  lQuery := TFDQuery.Create(nil);
  try
    lQuery.Connection := FConnection.GetConnectionComponent;
    lQuery.SQL.Add('SELECT * FROM items ORDER BY ID');

    Result := TObjectList<TItem>.Create;

    lQuery.Open;
    lQuery.First;
    for i := 0 to lQuery.RecordCount - 1 do
      begin
        lItem := TItem.Create;
        lItem.ID := lQuery.FieldByName('ID').AsInteger;
        lItem.Description := lQuery.FieldByName('DESCRIPTION').AsString;
        litem.MarketPrice := lQuery.FieldByName('MARKET_PRICE').AsInteger;
        lItem.ProductionCoast := lQuery.FieldByName('PRODUCTION_COAST').AsInteger;

        Result.Add(lItem);

        lQuery.Next;
      end;

    lQuery.Close;
  finally
    lQuery.Free;
  end;
end;

function TItemRepository.GetById(aId: integer): TItem;
var
  oQuery: TFDQuery;
begin
  oQuery := TFDQuery.Create(nil);
  try
    oQuery.Connection := FConnection.GetConnectionComponent;
    oQuery.SQL.Add('SELECT * FROM items WHERE ID = :ID');
    oQuery.ParamByName('ID').AsInteger := aId;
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

function TItemRepository.GetLastId: Integer;
var
  oQuery: TFDQuery;
begin
  Result := 0;
  oQuery := TFDQuery.Create(nil);
  try
    oQuery.Connection := FConnection.GetConnectionComponent;
    oQuery.SQL.Add('SELECT MAX(ID) AS ID FROM items');
    oQuery.Open;

    if oQuery.FieldByName('ID').AsInteger > 0 then
      Result := oQuery.FieldByName('ID').AsInteger;
  finally
    oQuery.Free;
  end;
end;

end.
