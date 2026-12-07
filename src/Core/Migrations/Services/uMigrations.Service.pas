unit uMigrations.Service;

interface

uses
  System.Generics.Collections,
  StrUtils,
  SysUtils,
  uIConnection,
  uIMiddleware,
  uIMigrations.Repository,
  uMigration,
  uIMigrations.Data,
  uFrm.Migrations.Updater;

type
  TMigrationsService = class(TInterfacedObject, IMiddleware)
    private
      FRepository: IMigrationsRepository;
      FMigrationsData: TObjectList<TMigration>;

      constructor Create(aRepository: IMigrationsRepository;
                         aMigrationsData: IMigrationData);
      destructor Destroy; override;
      function GetLastMigrationNumber: Integer;
    public
      class function New(aRepository: IMigrationsRepository;
                         aMigrationsData: IMigrationData): IMiddleware;
      procedure Execute;

  end;

implementation

{ TMigrationsService }

class function TMigrationsService.New(aRepository: IMigrationsRepository;
                                      aMigrationsData: IMigrationData): IMiddleware;
begin
  Result := Self.Create(aRepository, aMigrationsData);
end;

constructor TMigrationsService.Create(aRepository: IMigrationsRepository;
                                      aMigrationsData: IMigrationData);
begin
  FRepository := aRepository;
  FMigrationsData := aMigrationsData.GetMigrations;
end;

destructor TMigrationsService.Destroy;
begin

  inherited;
end;

procedure TMigrationsService.Execute;
var
  lMigrationsForm: TFrmMigrationsUpdater;
  i, lLastMigration : integer;
  lMigration: TMigration;
begin
  lMigrationsForm := TFrmMigrationsUpdater.Create(nil);
  try
    lLastMigration := GetLastMigrationNumber;

    lMigrationsForm.pbUpdater.Max := FMigrationsData.Count - lLastMigration;
    lMigrationsForm.pbUpdater.Step := 1;

    lMigrationsForm.Show;

    for lMigration in FMigrationsData do
      begin

      if lMigration.Version <= lLastMigration then
        Continue;

      lMigrationsForm.UpdateContent(IntToStr(lMigration.Version));

      FRepository.ExecuteMigration(lMigration);
    end;
  finally
    lMigrationsForm.Free;
  end;
end;

function TMigrationsService.GetLastMigrationNumber: Integer;
begin
  Result := FRepository.GetLastVersion;
end;

end.
