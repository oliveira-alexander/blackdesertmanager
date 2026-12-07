unit uBootstrapper;

interface

uses
  System.Generics.Collections,
  uIBootstrapper,
  uIMiddleware;

type
  TBootstrapper = class(TInterfacedObject, IBootstrapper)
    private
      FMiddlewares: TList<IMiddleware>;

      constructor Create;
      destructor Destroy; override;
    public
      class function New: IBootstrapper;
      function AddMiddleware(aMiddleware: IMiddleware): IBootstrapper;
      procedure Execute;
  end;

implementation

{ TBootstrapper }

class function TBootstrapper.New: IBootstrapper;
begin
  Result := Self.Create;
end;

constructor TBootstrapper.Create;
begin
  FMiddlewares := TList<IMiddleware>.Create;
end;

destructor TBootstrapper.Destroy;
begin
  FMiddlewares.Free;

  inherited;
end;

function TBootstrapper.AddMiddleware(aMiddleware: IMiddleware): IBootstrapper;
begin
  FMiddlewares.Add(aMiddleware);

  Result := Self;
end;

procedure TBootstrapper.Execute;
var
  lMiddleware: IMiddleware;
begin
  for lMiddleware in FMiddlewares do
    lMiddleware.Execute;
end;

end.
