unit uFrm.Recipe.Management;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Variants,
  System.Classes,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.ButtonStylesAttributes,
  Vcl.StdCtrls,
  Vcl.DBCtrls,
  Vcl.Imaging.pngimage,
  Vcl.ExtCtrls,
  Vcl.StyledPanel,
  Vcl.DBCGrids,
  Vcl.StyledButton,
  uRecipe.Management.Presenter;

type
  TFrmRecipeManagement = class(TForm)
    pnlBackground: TPanel;
    Panel1: TPanel;
    Label1: TLabel;
    Image1: TImage;
    Panel2: TPanel;
    Panel3: TPanel;
    btnAdicionar: TStyledSpeedButton;
    dbgItens: TDBCtrlGrid;
    Panel6: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    Panel4: TPanel;
    pnlId: TPanel;
    pnlDescricao: TPanel;
    DBText1: TDBText;
    DBText2: TDBText;
    StyledPanel1: TStyledPanel;
    pnlBtnExcluir: TStyledPanel;
    imgExcluir: TImage;
    pnlBtnAlterar: TStyledPanel;
    imgAlterar: TImage;
    procedure FormShow(Sender: TObject);
    procedure btnAdicionarClick(Sender: TObject);
    procedure imgExcluirClick(Sender: TObject);
    procedure imgAlterarClick(Sender: TObject);
  private
    { Private declarations }
    FPresenter: TRecipeManagementPresenter;
  public
    { Public declarations }
    constructor Create(aPresenter: TRecipeManagementPresenter); reintroduce; overload;
  end;

var
  FrmRecipeManagement: TFrmRecipeManagement;

implementation

{$R *.dfm}

procedure TFrmRecipeManagement.btnAdicionarClick(Sender: TObject);
begin
  FPresenter.Add;
end;

constructor TFrmRecipeManagement.Create(aPresenter: TRecipeManagementPresenter);
begin
  inherited Create(nil);

  FPresenter := aPresenter;

  dbgItens.DataSource := FPresenter.Datasource;

  DBText1.DataField := 'ID';
  DBText2.DataField := 'DESCRIPTION';

  FPresenter.GetRecipes;
end;

procedure TFrmRecipeManagement.FormShow(Sender: TObject);
begin
  Label2.Width := pnlId.Width;
  Label3.Width := pnlDescricao.Width;
end;

procedure TFrmRecipeManagement.imgAlterarClick(Sender: TObject);
begin
  FPresenter.Edit;
end;

procedure TFrmRecipeManagement.imgExcluirClick(Sender: TObject);
begin
   FPresenter.Delete;
end;

end.
