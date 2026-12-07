unit uRecipe;

interface

uses
  System.Generics.Collections,
  uRecipeItem;

type
  TRecipe = class
    private
      FId: Integer;
      FDescription: String;
      FItems: TObjectList<TRecipeItem>;
    public
      constructor Create;
      destructor Destroy;

      property Id: Integer read FId write FId;
      property Description: string read FDescription write FDescription;
      property Items: TObjectList<TRecipeItem> read FItems write FItems;
  end;

implementation

{ TRecipe }

constructor TRecipe.Create;
begin
  FItems := TObjectList<TRecipeItem>.Create;
end;

destructor TRecipe.Destroy;
begin

end;

end.
