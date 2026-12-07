unit uFrm.Production.Management;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, VCLTee.TeCanvas,
  Vcl.Imaging.pngimage, Vcl.ExtCtrls, Data.DB, Vcl.Grids, Vcl.DBGrids, uProduction.Management.Presenter,
  uProduction;

type
  TFrmProductionManager = class(TForm)
    pnlBackground: TPanel;
    Panel1: TPanel;
    Label1: TLabel;
    Image1: TImage;
    Panel2: TPanel;
    Panel3: TPanel;
    dbgProducao: TDBGrid;
    Panel4: TPanel;
    Label2: TLabel;
    cbReceitas: TComboFlat;
    Panel5: TPanel;
    Label3: TLabel;
    edtProducao: TEdit;
    procedure cbReceitasChange(Sender: TObject);
    procedure edtProducaoExit(Sender: TObject);
  private
    { Private declarations }
    FPresenter: TProductionManagementPresenter;
  public
    { Public declarations }
    constructor Create(aPresenter: TProductionManagementPresenter); overload;
  end;

var
  FrmProductionManager: TFrmProductionManager;

implementation

{$R *.dfm}

{ TForm1 }

procedure TFrmProductionManager.cbReceitasChange(Sender: TObject);
begin
  FPresenter.GetRecipeItems(cbReceitas.Text, StrToInt(edtProducao.Text));
end;

constructor TFrmProductionManager.Create(aPresenter: TProductionManagementPresenter);
begin
  inherited Create(nil);
  FPresenter := aPresenter;

  FPresenter.FillRecipeCombobox(cbReceitas);

  dbgProducao.DataSource := FPresenter.Datasource;
end;

procedure TFrmProductionManager.edtProducaoExit(Sender: TObject);
begin
  FPresenter.GetRecipeItems(cbReceitas.Text, StrToInt(edtProducao.Text));
end;

end.
