unit uIProduction.Repository;

interface

uses
  uProduction;

type
  IProductionRepository = interface
    ['{939B522A-5ADE-4753-950E-7FA0F29180D9}']

    function GetProductionRecipe(aId: Integer): TProduction;
  end;


implementation

end.
