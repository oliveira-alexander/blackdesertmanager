unit uMenuPresentation;

interface

uses
  Vcl.Dialogs,
  Vcl.Forms,
  Vcl.ExtCtrls,
  uDependencyInjector,
  uConnection,
  uIConnection,
  uFrm.Items.Management,
  uFrm.Recipe.Management,
  uFrm.Production.Management;

type
  TMenuPresentation = class
    private
      FDependecyInjector: TDependencyInjector;

      constructor Create;
      destructor  Destroy; override ;
    public
      class function New: TMenuPresentation;

      procedure FecharAplicacao;
      function GetConnected: Boolean;

      function OpenItemsManagement: TFrmItemsManagement;
      function OpenRecipesManagement: TFrmRecipeManagement;
      function OpenProductionManagement: TFrmProductionManager;
  end;

implementation

{ TMenuPresentation }

constructor TMenuPresentation.Create;
begin
  FDependecyInjector := TDependencyInjector.Create;
end;

class function TMenuPresentation.New: TMenuPresentation;
begin
  Result := Self.Create;
end;

destructor TMenuPresentation.Destroy;
begin
  FDependecyInjector.Free;

  inherited;
end;

procedure TMenuPresentation.FecharAplicacao;
begin
  Application.Terminate;
end;

function TMenuPresentation.GetConnected: Boolean;
begin
  Result := False;

  if TConnection.New.GetConnectionComponent.Connected then
    Result := True;
end;

function TMenuPresentation.OpenItemsManagement: TFrmItemsManagement;
begin
  Result := FDependecyInjector.InjectItemManagement;
end;


function TMenuPresentation.OpenProductionManagement: TFrmProductionManager;
begin
  Result := FDependecyInjector.InjectProductionManager;
end;

function TMenuPresentation.OpenRecipesManagement: TFrmRecipeManagement;
begin
  Result := FDependecyInjector.InjectRecipeManagement;
end;

end.
