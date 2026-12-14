unit uRecipe.Service;

interface

uses
  System.Generics.Collections,
  uItem,
  uRecipe,
  uIRecipe.Service,
  uIItem.Repository,
  uIRecipe.Repository,
  uRecipeItem;

type
  TRecipeService = class(TInterfacedObject, IRecipeService)
    private
      FItemRepository: IItemRepository;
      FRepository: IRecipeRepository;

      constructor Create(aRepository: IRecipeRepository; aItemRepository: IItemRepository);
      destructor Destroy;
    public
      class function New(aRepository: IRecipeRepository; aItemRepository: IItemRepository): IRecipeService;

      procedure Add(aRecipe: TRecipe);
      procedure Edit(aOldRecipE: TRecipe);
      procedure Delete(aId: Integer);

      function GetRecipeByDescription(aDescription: String): TRecipe;
      function GetRecipeById(aId: Integer): TRecipe;
      function GetRecipes: TList<TRecipe>;
      function GetItems: TList<Titem>;
  end;

implementation

{ TRecipeService }

class function TRecipeService.New(
  aRepository: IRecipeRepository;
  aItemRepository: IItemRepository): IRecipeService;
begin
  Result := Self.Create(aRepository, aItemRepository);
end;

constructor TRecipeService.Create(aRepository: IRecipeRepository;
  aItemRepository: IItemRepository);
begin
  FRepository := aRepository;
  FItemRepository := aItemRepository;
end;

procedure TRecipeService.Delete(aId: Integer);
begin
  FRepository.Delete(aId);
end;

destructor TRecipeService.Destroy;
begin

end;

procedure TRecipeService.Edit(aOldRecipe: TRecipe);
var
  lRecipeItem: TRecipeItem;
begin
  FRepository.EditRecipe(aOldRecipe)
end;

function TRecipeService.GetItems: TList<Titem>;
begin
  Result := FItemRepository.GetAll;
end;

function TRecipeService.GetRecipeByDescription(aDescription: String): TRecipe;
begin
  Result := FRepository.GetRecipeByDescription(aDescription);
end;

function TRecipeService.GetRecipeById(aId: Integer): TRecipe;
begin
  Result := FRepository.GetRecipeById(aId);
end;

function TRecipeService.GetRecipes: TList<TRecipe>;
begin
  Result := FRepository.GetAll;
end;

procedure TRecipeService.Add(aRecipe: TRecipe);
begin
  FRepository.Add(aRecipe);
end;



end.
