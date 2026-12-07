unit uIMigrations.Data;

interface

uses
  System.Generics.Collections,
  uMigration;

type
  IMigrationData = interface
    ['{2BBDBECD-696B-4238-A78B-0855D644F70F}']

    function GetMigrations: TObjectList<TMigration>;
  end;

implementation

end.
