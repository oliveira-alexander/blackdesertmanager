unit uMigrations.Repository;

interface

uses
  FireDac.Comp.Client,
  uMigration,
  uIMigrations.Repository,
  uIConnection;

type
  TMigrationsRepository = class(TInterfacedObject, IMigrationsRepository)
    private
      FConnection: IConnection;

      constructor Create(aConnection: IConnection);
      destructor Destroy; override;
      procedure ExecuteSQL(aSQL: string);
      procedure EnsureMigrationsTable;
      procedure SaveMigration(aMigration: TMigration);
      function GetNextMigrationId: Integer;
    public
      class function New(aConnection: IConnection): IMigrationsRepository;

      function GetLastVersion: integer;
      procedure ExecuteMigration(aMigration: TMigration);
  end;

implementation

{ TMigrationsRepository }

class function TMigrationsRepository.New(aConnection: IConnection): IMigrationsRepository;
begin
  Result := Self.Create(aConnection);
end;

constructor TMigrationsRepository.Create(aConnection: IConnection);
begin
  FConnection := aConnection;
  EnsureMigrationsTable;
end;

destructor TMigrationsRepository.Destroy;
begin

  inherited;
end;

procedure TMigrationsRepository.ExecuteMigration(aMigration: TMigration);
begin
  ExecuteSQL(aMigration.SQL);
  SaveMigration(aMigration);
end;

procedure TMigrationsRepository.ExecuteSQL(aSQL: string);
var
  oQuery: TFDQuery;
begin
  oQuery := TFDQuery.Create(nil);
  try
    oQuery.Connection := FConnection.GetConnectionComponent;
    oQuery.SQL.Add(aSQL);
    oQuery.ExecSQL;
  finally
    oQuery.Free;
  end;
end;

procedure TMigrationsRepository.EnsureMigrationsTable;
begin
  ExecuteSQL('CREATE TABLE IF NOT EXISTS migrations (' +
             'id integer PRIMARY KEY, ' +
             'description varchar(100), ' +
             'sql varchar(500), ' +
             'version integer, ' +
             'datetime timestamp' +
             ');');
end;

procedure TMigrationsRepository.SaveMigration(aMigration: TMigration);
var
  oQuery: TFDQuery;
begin
  oQuery := TFDQuery.Create(nil);
  try
    oQuery.Connection := FConnection.GetConnectionComponent;
    oQuery.SQL.Add('INSERT INTO MIGRATIONS (ID, DESCRIPTION, SQL, VERSION, DATETIME) ');
    oQuery.SQL.Add('VALUES (:ID, :DESCRIPTION, :SQL, :VERSION, :DATETIME);');
    oQuery.ParamByName('ID').AsInteger := GetNextMigrationId + 1;
    oQuery.ParamByName('DESCRIPTION').AsString := aMigration.Description;
    oQuery.ParamByName('SQL').AsString := aMigration.SQL;
    oQuery.ParamByName('VERSION').AsInteger := aMigration.Version;
    oQuery.ParamByName('DATETIME').AsDateTime := aMigration.DateTime;

    oQuery.ExecSQL;
  finally
    oQuery.Free;
  end;
end;

function TMigrationsRepository.GetLastVersion: integer;
var
  lQuery: TFDQuery;
begin
  lQuery := TFDQuery.Create(nil);
  try
    lQuery.Connection := FConnection.GetConnectionComponent;

    lQuery.SQL.Add('SELECT MAX(version) AS VERSION FROM MIGRATIONS;');
    lQuery.Open;

    if lQuery.IsEmpty or lQuery.FieldByName('VERSION').IsNull then
      Result := 0
    else
      Result := lQuery.FieldByName('VERSION').AsInteger;
  finally
    lQuery.Free;
  end;
end;

function TMigrationsRepository.GetNextMigrationId: Integer;
var
  oQuery: TFDQuery;
begin
  oQuery := TFDQuery.Create(nil);
  try
    oQuery.Connection := FConnection.GetConnectionComponent;
    oQuery.SQL.Add('SELECT MAX(ID) AS ID FROM MIGRATIONS;');
    oQuery.Open;

    Result := oQuery.FieldByName('ID').AsInteger;
  finally
    oQuery.Free;
  end;
end;

end.
