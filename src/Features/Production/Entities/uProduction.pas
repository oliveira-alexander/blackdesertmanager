unit uProduction;

interface

uses
  System.Generics.Collections,
  uProductionItem,
  uRecipeItem;

type
  TProduction = class
    private
      FDescription: String;
      FId: Integer;
      FItems: TObjectList<TProductionItem>;

    public
      constructor Create;
      destructor Destroy;

      property Id: Integer read FId write FId;
      property Description: String read FDescription write FDescription;
      property Items: TObjectList<TProductionItem> read FItems write FItems;
  end;

implementation

{ TProduction }

constructor TProduction.Create;
begin
  FItems := TObjectList<TProductionItem>.Create;
end;

destructor TProduction.Destroy;
begin

end;

end.
