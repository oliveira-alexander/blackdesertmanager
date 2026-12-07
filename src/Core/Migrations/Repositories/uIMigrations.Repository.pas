unit uIMigrations.Repository;

interface

uses
  uMigration;

type
  IMigrationsRepository = interface
    ['{1EA6F4BA-84DD-4336-819F-2990A771FC89}']

    function GetLastVersion: integer;
    procedure ExecuteMigration(aMigration: TMigration);
  end;

implementation

end.
