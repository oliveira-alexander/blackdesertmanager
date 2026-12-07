unit uItem;

interface

type
  TItem = class
    private
      FID: integer;
      FDescription: String;
      FMarketPrice: integer;
      FProductionCoast: integer;

    public
      constructor Create;
      destructor Destroy;

      property ID: integer read FID write FID;
      property Description: String read FDescription write FDescription;
      property MarketPrice: Integer read FMarketPrice write FMarketPrice;
      property ProductionCoast: Integer read FProductionCoast write FProductionCoast;
  end;

implementation

{ TItem }

constructor TItem.Create;
begin
end;

destructor TItem.Destroy;
begin
end;

end.
