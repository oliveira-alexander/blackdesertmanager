unit uMigrations.Data;

interface

uses
  System.SysUtils,
  uMigration,
  uIMigrations.Data,
  System.Generics.Collections;

type
  TMigrationsData = class(TInterfacedObject, IMigrationData)
    private
      constructor Create;
      destructor Destroy; override;
    public
      class function New: IMigrationData;
      function GetMigrations: TObjectList<TMigration>;
  end;


implementation

{ TMigrationsData }

class function TMigrationsData.New: IMigrationData;
begin
  Result := Self.Create;
end;

constructor TMigrationsData.Create;
begin
end;

destructor TMigrationsData.Destroy;
begin
  inherited;
end;

function TMigrationsData.GetMigrations: TObjectList<TMigration>;
begin
  Result := TObjectList<TMigration>.Create;

  Result.Add(TMigration.Create('Create Items Table',
                               'CREATE TABLE ITEMS( '+
                               '  id integer primary key,    ' +
                               '  description VARCHAR(50),   ' +
                               '  market_price numeric(15,0), ' +
                               '  production_coast numeric(15,0) ' +
                               ');',
                               1,
                               Now));

  Result.Add(TMigration.Create('Create Recipes Table',
                               'CREATE TABLE RECIPES( ' +
                               '  id INTEGER PRIMARY KEY, ' +
                               ' description VARCHAR(50) ' +
                               ');',
                               2,
                               Now));

  Result.Add(TMigration.Create('Create Recipes_Items Table',
                               'CREATE TABLE RECIPE_ITEMS( ' +
                               '  id INTEGER PRIMARY KEY, ' +
                               '  item_id INTEGER, ' +
                               '  quantity INTEGER ' +
                               ');',
                               3,
                               Now));

  Result.Add(TMigration.Create('Add RECIPE_ITEMS constraint to ITEMS',
                               'ALTER TABLE RECIPE_ITEMS ADD CONSTRAINT fk_Item_id FOREIGN KEY (item_id) ' +
                               '  REFERENCES ITEMS(id);',
                               4,
                               Now));

  Result.Add(TMigration.Create('Add RECIPE constrain on RECIPE_ITEMS',
                               'ALTER TABLE RECIPE_ITEMS ADD recipe_id INTEGER;',
                               5,
                               Now));

end;



end.
