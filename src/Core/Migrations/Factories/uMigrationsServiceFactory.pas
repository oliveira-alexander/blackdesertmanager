unit uMigrationsServiceFactory;

interface

uses
  uIConnection,
  uIMigrations.Repository,
  uMigrations.Repository,
  uIMigrations.Data,
  uMigrations.Data,
  uMigrations.Service,
  uIMiddleware;

type
  TMigrationsServiceFactory = class
    private
      FConnection: IConnection;
      FData: IMigrationData;

      constructor Create(aConnection: IConnection);
      destructor Destroy; override;
    public
      class function New(aConnection: IConnection): TMigrationsServiceFactory;
      function CreateMigrationService: IMiddleware;
  end;

implementation

{ TMigrationsServiceFactory }

class function TMigrationsServiceFactory.New(
  aConnection: IConnection): TMigrationsServiceFactory;
begin
  Result := Self.Create(aConnection);
end;

constructor TMigrationsServiceFactory.Create(aConnection: IConnection);
begin
  FConnection := aConnection;
end;

function TMigrationsServiceFactory.CreateMigrationService: IMiddleware;
var
  lRepository: IMigrationsRepository;
  lData: IMigrationData;
begin
  lRepository := TMigrationsRepository.New(FConnection);
  lData := TMigrationsData.New;

  Result := TMigrationsService.New(lRepository, lData);
end;

destructor TMigrationsServiceFactory.Destroy;
begin
  inherited;
end;



end.
