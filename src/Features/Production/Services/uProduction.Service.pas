unit uProduction.Service;

interface

uses
  uIProduction.Service,
  uIProduction.Repository,
  uProduction;

type
  TProductionService = class(TInterfacedObject, IProductionService)
    private
      FRepository: IProductionRepository;

      constructor Create(aRepository: IProductionRepository);
      destructor Destroy;
    public
      class function New(aRepository: IProductionRepository): IProductionService;
      function GetProductionByRecipeId(aId: Integer): TProduction;
  end;

implementation

{ TProductionService }

class function TProductionService.New(
  aRepository: IProductionRepository): IProductionService;
begin
  Result := Self.Create(aRepository);
end;

constructor TProductionService.Create(aRepository: IProductionRepository);
begin
  FRepository := aRepository;
end;

destructor TProductionService.Destroy;
begin

end;

function TProductionService.GetProductionByRecipeId(aId: Integer): TProduction;
begin
  Result := FRepository.GetProductionRecipe(aId);
end;

end.
