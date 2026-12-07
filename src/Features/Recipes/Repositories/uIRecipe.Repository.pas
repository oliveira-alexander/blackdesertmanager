unit uIRecipe.Repository;

interface

uses
  System.Generics.Collections,
  uRecipe;

type
  IRecipeRepository = interface
    ['{4BB3F014-18C3-4B82-ACB2-A61E85A63D2A}']

    procedure Add(aRecipe: TRecipe);
    procedure Delete(aId: Integer);

    function GetRecipeByDescription(aDescription: String): TRecipe;
    function GetRecipeById(aId: Integer): TRecipe;
    function GetAll: TList<TRecipe>;
  end;
implementation

end.
