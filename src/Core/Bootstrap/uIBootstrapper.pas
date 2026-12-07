unit uIBootstrapper;

interface

uses
  uIConnection,
  uIMiddleware;

type
  IBootstrapper = interface
    ['{6187BDBD-EA0B-4969-BDC5-18666B231693}']

    function AddMiddleware(aMiddleware: IMiddleware): IBootstrapper;
    procedure Execute;
  end;

implementation

end.
