unit uRecipeItem;

interface

uses
  uItem;

type
  TRecipeItem = class
    private
      FId: integer;
      FItem: TItem;
      FQuantity: integer;
    public
      constructor Create;
      destructor Destroy; override;

      property Id: integer read FId write FId;
      property Item: TItem read FItem write Fitem;
      property Quantity: integer read FQuantity write FQuantity;
  end;
implementation

{ TRecipeItem }

constructor TRecipeItem.Create;
begin

end;

destructor TRecipeItem.Destroy;
begin
  Inherited Destroy;
end;

end.
