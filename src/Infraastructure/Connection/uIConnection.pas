unit uIConnection;

interface

uses
  FireDAC.Comp.Client;

type
  IConnection = interface
    ['{C9141AE0-5B83-442A-82A3-6B24E6A06891}']
    function GetConnectionComponent: TFDConnection;
  end;

implementation

end.
