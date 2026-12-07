unit uIProduction.Service;

interface

uses
  uProduction;

type
  IProductionService = interface
    ['{AB54298B-D7C5-48EB-BDE4-C62439C1391A}']

    function GetProductionByRecipeId(aId: Integer): TProduction;
  end;


implementation

end.
