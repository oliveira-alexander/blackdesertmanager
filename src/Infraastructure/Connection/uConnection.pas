unit uConnection;

interface

uses
  FireDac.Stan.Async,
  FireDac.VCLUI.Wait,
  FireDac.DApt,
  FireDac.Comp.Client,
  FireDac.Phys.PG,
  FireDac.Comp.UI,
  FireDac.Stan.Def,
  uIConnection;

type
  TConnection = class(TInterfacedObject, IConnection)
    private
      class var FInstance: TConnection;
      FConnection: TFDConnection;
      FPhysPostgres: TFDPhysPgDriverLink;
      FWaitCursor: TFDGUIxWaitCursor;

      constructor Create;
      procedure CreateComponents;
    public
      class function New: IConnection;
      destructor Destroy; override;

      function GetConnectionComponent: TFDConnection;
  end;

implementation

{ TConnection }

constructor TConnection.Create;
begin
  CreateComponents;
end;

class function TConnection.New: IConnection;
begin
  if not Assigned(Finstance) then
    FInstance := Self.Create;

  Result := FInstance;
end;

procedure TConnection.CreateComponents;
begin
  FWaitCursor := TFDGUIxWaitCursor.Create(nil);

  FPhysPostgres := TFDPhysPgDriverLink.Create(nil);
  FPhysPostgres.VendorLib := 'C:\Program Files\PostgreSQL\18\bin\libpq.dll';

  FConnection := TFDConnection.Create(nil);
  FConnection.Params.DriverID := 'PG';
  FConnection.Params.Values['Server'] := 'localhost';
  FConnection.Params.Values['Port'] := '5432';
  FConnection.Params.Values['Database'] := 'db.blackdesertmanager';
  FConnection.Params.Values['User_Name'] := 'admin';
  FConnection.Params.Values['Password'] := '123456';
  FConnection.LoginPrompt := False;

  FConnection.Connected := True;
end;

destructor TConnection.Destroy;
begin
  FConnection.Free;
  FPhysPostgres.Free;
  FWaitCursor.Free;

  inherited;
end;

function TConnection.GetConnectionComponent: TFDConnection;
begin
  Result := FConnection;
end;

end.
