unit uProductionItem;

interface

type
  TProductionItem = class
    private
      FDescription: String;
      FRecipeQuantity: Integer;
      FMarketPrice: Integer;
      FProductionCoast: Integer;

    public
      constructor Create;
      destructor Destroy;

      property Description: string read FDescription write FDescription;
      property RecipeQuantity: Integer read FRecipeQuantity write FRecipeQuantity;
      property MarketPrice: Integer read FMarketPrice write FMarketPrice;
      property ProductionCoast: Integer read FProductionCoast write FProductionCoast;
  end;

implementation

{ TProductionItem }

constructor TProductionItem.Create;
begin

end;

destructor TProductionItem.Destroy;
begin

end;

end.
