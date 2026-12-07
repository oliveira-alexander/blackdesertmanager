unit uRecipe.Management.Presenter;

interface

uses
  Messaging,
  Dialogs,
  FireDac.Comp.Client,
  System.Generics.Collections,
  Vcl.Controls,
  Vcl.StdCtrls,
  Lib.Management.Forms,
  uFrm.Recipe.Edit,
  uIRecipe.Service,
  uItem,
  uRecipe,
  Data.DB;

type
  TRecipeManagementPresenter = class
    private
      FDataSet: TFDMemTable;
      FService: IRecipeService;
      FDatasource: TDatasource;

      constructor Create(aService: IRecipeService);
      procedure CreateFieldsDataset;
    public
      class function New(aService: IRecipeService): TRecipeManagementPresenter;

      property Datasource: TDatasource read FDatasource write FDatasource;

      procedure Add;
      procedure Edit;
      procedure Delete;

      procedure GetRecipes;
      function GetItemsList: TList<TItem>;

  end;


implementation

{ TRecipeManagementPresenter }

class function TRecipeManagementPresenter.New(
  aService: IRecipeService): TRecipeManagementPresenter;
begin
  Result := Self.Create(aService);
end;

constructor TRecipeManagementPresenter.Create(aService: IRecipeService);
begin
  FService := aService;

  FDataSet := TFDMemTable.Create(nil);
  CreateFieldsDataset;

  FDatasource := TDataSource.Create(nil);
  FDataSource.DataSet := FDataSet;
end;

procedure TRecipeManagementPresenter.CreateFieldsDataset;
begin
  FDataSet.FieldDefs.Add('ID', ftInteger, 0);
  FDataSet.FieldDefs.Add('DESCRIPTION', ftString, 50);

  FDataSet.CreateDataSet;
end;

procedure TRecipeManagementPresenter.Delete;
begin
  if MessageDlg('Deseja remover a receita de ' + FDataSet.FieldByName('DESCRIPTION').AsString + '?',
    TMsgDlgType.mtWarning, mbYesNo, 0) <> mrYes then
    Exit;

  FService.Delete(FDataSet.FieldByName('ID').AsInteger);

  GetRecipes;
end;

procedure TRecipeManagementPresenter.Edit;
var
  lRecipeEdit: TFrmRecipeEdit;
  lRecipe, lNewRecipe: TRecipe;
begin
  lRecipe := FService.GetRecipeById(FDataSet.FieldByName('ID').AsInteger);
  lRecipeEdit := TFrmRecipeEdit.Create(tpEdit, GetItemsList, lRecipe);
  try
    lRecipeEdit.ShowModal;

    if lRecipeEdit.ModalResult = mrOk then
      begin
        lNewRecipe := lRecipeEdit.Recipe;
        FService.Edit(lRecipe, lNewRecipe);
      end;

    GetRecipes;
  finally
    lRecipeEdit.Free;
  end;
end;

function TRecipeManagementPresenter.GetItemsList: TList<TItem>;
begin
  Result := FService.GetItems;
end;

procedure TRecipeManagementPresenter.GetRecipes;
var
  lRecipes: TList<TRecipe>;
  oRecipe: TRecipe;
begin
  lRecipes := FService.GetRecipes;

  FDataSet.EmptyDataSet;
  try
    for oRecipe in lRecipes do
      begin
        FDataSet.Append;

        FDataSet.FieldByName('ID').AsInteger := oRecipe.Id;
        FDataSet.FieldByName('DESCRIPTION').AsString := oRecipe.Description;

        FDataSet.Post;
      end;
  finally
    lRecipes.Free;
  end;
end;

procedure TRecipeManagementPresenter.Add;
var
  lRecipeEdit: TFrmRecipeEdit;
  lRecipe: TRecipe;
begin
  lRecipeEdit := TFrmRecipeEdit.Create(tpAdd, GetItemsList);
  try
    lRecipeEdit.ShowModal;

    if lRecipeEdit.ModalResult = mrOk then
      FService.Add(lRecipeEdit.Recipe);

    GetRecipes;
  finally
    lRecipeEdit.Free;
  end;
end;

end.
