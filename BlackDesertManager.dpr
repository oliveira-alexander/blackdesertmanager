program BlackDesertManager;

uses
  Vcl.Forms,
  uMenu in 'src\uMenu.pas' {frmMenu},
  uMenuPresentation in 'src\uMenuPresentation.pas',
  uConnection in 'src\Infraastructure\Connection\uConnection.pas',
  uIConnection in 'src\Infraastructure\Connection\uIConnection.pas',
  uItem in 'src\Features\Itens\Domain\uItem.pas',
  uFrm.Items.Management in 'src\Features\Itens\Forms\uFrm.Items.Management.pas' {FrmItemsManagement},
  uItem.Management.Presenter in 'src\Features\Itens\Presentation\uItem.Management.Presenter.pas',
  uIItem.Service in 'src\Features\Itens\Services\uIItem.Service.pas' {$R *.res},
  uBootstrapper in 'src\Core\Bootstrap\uBootstrapper.pas',
  uIBootstrapper in 'src\Core\Bootstrap\uIBootstrapper.pas',
  uIMiddleware in 'src\Core\Bootstrap\uIMiddleware.pas',
  uIMigrations.Data in 'src\Core\Migrations\Data\uIMigrations.Data.pas',
  uMigrations.Data in 'src\Core\Migrations\Data\uMigrations.Data.pas',
  uMigration in 'src\Core\Migrations\Domain\uMigration.pas',
  uFrm.Migrations.Updater in 'src\Core\Migrations\Forms\uFrm.Migrations.Updater.pas' {FrmMigrationsUpdater},
  uIMigrations.Repository in 'src\Core\Migrations\Repositories\uIMigrations.Repository.pas',
  uMigrations.Repository in 'src\Core\Migrations\Repositories\uMigrations.Repository.pas',
  uMigrations.Service in 'src\Core\Migrations\Services\uMigrations.Service.pas',
  uMigrationsServiceFactory in 'src\Core\Migrations\Factories\uMigrationsServiceFactory.pas',
  uItem.Service in 'src\Features\Itens\Services\uItem.Service.pas',
  Lib.Vcl.Effects in 'src\Shared\Libs\Lib.Vcl.Effects.pas',
  uIItem.Repository in 'src\Features\Itens\Repositories\uIItem.Repository.pas',
  uItem.Repository in 'src\Features\Itens\Repositories\uItem.Repository.pas',
  uFrm.Items.Edit in 'src\Features\Itens\Forms\uFrm.Items.Edit.pas' {FrmItemsEdit},
  Lib.Management.Forms in 'src\Shared\Libs\Lib.Management.Forms.pas',
  uRecipe in 'src\Features\Recipes\Entities\uRecipe.pas',
  uRecipeItem in 'src\Features\Recipes\Entities\uRecipeItem.pas',
  uIRecipe.Service in 'src\Features\Recipes\Services\uIRecipe.Service.pas',
  uIRecipe.Repository in 'src\Features\Recipes\Repositories\uIRecipe.Repository.pas',
  uRecipe.Management.Presenter in 'src\Features\Recipes\Presentation\uRecipe.Management.Presenter.pas',
  uFrm.Recipe.Management in 'src\Features\Recipes\Forms\uFrm.Recipe.Management.pas' {FrmRecipeManagement},
  uDependencyInjector in 'src\Core\DependencyInjector\uDependencyInjector.pas',
  uRecipe.Service in 'src\Features\Recipes\Services\uRecipe.Service.pas',
  uRecipe.Repository in 'src\Features\Recipes\Repositories\uRecipe.Repository.pas',
  uFrm.Recipe.Edit in 'src\Features\Recipes\Forms\uFrm.Recipe.Edit.pas' {FrmRecipeEdit},
  uFrm.Production.Management in 'src\Features\Production\Forms\uFrm.Production.Management.pas' {FrmProductionManager},
  uIProduction.Repository in 'src\Features\Production\Repositories\uIProduction.Repository.pas',
  uProduction.Repository in 'src\Features\Production\Repositories\uProduction.Repository.pas',
  uProduction in 'src\Features\Production\Entities\uProduction.pas',
  uProductionItem in 'src\Features\Production\Entities\uProductionItem.pas',
  uIProduction.Service in 'src\Features\Production\Services\uIProduction.Service.pas',
  uProduction.Service in 'src\Features\Production\Services\uProduction.Service.pas',
  uProduction.Management.Presenter in 'src\Features\Production\Presentation\uProduction.Management.Presenter.pas';

{$R *.res}

var
  Bootstrapper: IBootstrapper;
begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;

  Bootstrapper := TBootstrapper.New
    .AddMiddleware(TMigrationsServiceFactory.New(TConnection.New).CreateMigrationService);

  Bootstrapper.Execute;

  Application.CreateForm(TfrmMenu, frmMenu);
  Application.CreateForm(TFrmItemsEdit, FrmItemsEdit);
  Application.CreateForm(TFrmRecipeManagement, FrmRecipeManagement);
  Application.CreateForm(TFrmRecipeEdit, FrmRecipeEdit);
  Application.CreateForm(TFrmProductionManager, FrmProductionManager);
  Application.Run;
end.
