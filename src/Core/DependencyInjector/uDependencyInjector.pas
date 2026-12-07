unit uDependencyInjector;

interface

uses
  System.Generics.Collections,
  uIConnection,
  uConnection,
  uFrm.Items.Management,
  uItem.Management.Presenter,
  uIItem.Repository,
  uItem.Repository,
  uIItem.Service,
  uItem.Service,
  uFrm.Recipe.Management,
  uRecipe.Management.Presenter,
  uIRecipe.Repository,
  uRecipe.Repository,
  uIRecipe.Service,
  uRecipe.Service,
  uFrm.Production.Management,
  uIProduction.Service,
  uProduction.Service,
  uIProduction.Repository,
  uProduction.Repository,
  uProduction.Management.Presenter;

type
  TDependencyInjector = class
    private
      FConnection: IConnection;

    public
      constructor Create;
      destructor Destroy; override;

      function InjectItemManagement: TFrmItemsManagement;
      function InjectRecipeManagement: TFrmRecipeManagement;
      function InjectProductionManager: TFrmProductionManager;
  end;

implementation

{ TAppComposition }

constructor TDependencyInjector.Create;
begin
  FConnection := TConnection.New;
end;

destructor TDependencyInjector.Destroy;
begin

  inherited;
end;

function TDependencyInjector.InjectItemManagement : TFrmItemsManagement;
var
  lRepository: IItemRepository;
  lService: IItemService;
  lPresenter: TItemManagementPreseanter;
begin
  lRepository := TItemRepository.New(FConnection);
  lService := TItemService.New(lRepository);
  lPresenter := TItemManagementPreseanter.New(lService);

  Result := TFrmItemsManagement.Create(lPresenter);
end;

function TDependencyInjector.InjectProductionManager: TFrmProductionManager;
var
  lRepository: IProductionRepository;
  lRecipeRepository: IRecipeRepository;
  lItemRepository: IItemRepository;
  lRecipeService: IRecipeService;
  lService: IProductionService;
  lPresenter: TProductionManagementPresenter;
begin
  lRepository := TProductionRepository.New(FConnection);
  lRecipeRepository := TRecipeRepository.New(FConnection);
  lItemRepository := TItemRepository.New(FConnection);
  lRecipeService := TRecipeService.New(lRecipeRepository, lItemRepository);
  lService := TProductionService.New(lRepository);
  lPresenter := TProductionManagementPresenter.New(lService, lRecipeService);

  Result := TFrmProductionManager.Create(lPresenter);
end;

function TDependencyInjector.InjectRecipeManagement: TFrmRecipeManagement;
var
  lRepository: IRecipeRepository;
  lItemRepository: IItemRepository;
  lService: IRecipeService;
  lPresenter: TRecipeManagementPresenter;
begin
  lItemRepository := TItemRepository.New(FConnection);
  lRepository := TRecipeRepository.New(FConnection);
  lService := TRecipeService.New(lRepository, lItemRepository);
  lPresenter := TRecipeManagementPresenter.New(lService);

  Result := TFrmRecipeManagement.Create(lPresenter);
end;

end.
