unit uIRecipe.Service;

interface

uses
  System.Generics.Collections,
  uItem,
  uRecipe;

type
  IRecipeService = interface
    ['{934DD65F-1335-4024-84FB-7270D2DDD048}']

    function GetRecipeByDescription(aDescription: String): TRecipe;
    function GetRecipeById(aId: Integer): TRecipe;
    function GetRecipes: TList<TRecipe>;
    function GetItems: TList<Titem>;

    procedure Add(aRecipe: TRecipe);
    procedure Edit(aOldRecipe, aNewRecipe: TRecipe);
    procedure Delete(aId: Integer);
  end;

implementation

end.
