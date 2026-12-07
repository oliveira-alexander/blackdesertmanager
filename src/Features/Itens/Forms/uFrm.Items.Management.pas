unit uFrm.Items.Management;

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
  Vcl.ExtCtrls,
  Vcl.StyledDbNavigator,
  Vcl.StdCtrls,
  Vcl.Imaging.pngimage,
  Vcl.DBCGrids,
  Vcl.StyledButton,
  Vcl.StyledPanel,
  Vcl.DBCtrls,
  uItem.Management.Presenter,
  Data.DB,
  Vcl.Grids,
  Vcl.DBGrids,
  Lib.Vcl.Effects,
  uFrm.Items.Edit,
  Lib.Management.Forms;

type
  TFrmItemsManagement = class(TForm)
    pnlBackground: TPanel;
    Label1: TLabel;
    Image1: TImage;
    Panel1: TPanel;
    Panel2: TPanel;
    StyledSpeedButton1: TStyledSpeedButton;
    Panel3: TPanel;
    dbgItens: TDBCtrlGrid;
    Panel5: TPanel;
    StyledPanel1: TStyledPanel;
    StyledPanel2: TStyledPanel;
    DBText2: TDBText;
    pnlBtnExcluir: TStyledPanel;
    pnlBtnAlterar: TStyledPanel;
    StyledPanel5: TStyledPanel;
    StyledPanel6: TStyledPanel;
    DBText1: TDBText;
    StyledPanel7: TStyledPanel;
    DBText3: TDBText;
    Panel4: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Image2: TImage;
    Image3: TImage;
    procedure FormShow(Sender: TObject);
    procedure Image3Click(Sender: TObject);
    procedure StyledSpeedButton1Click(Sender: TObject);
    procedure Image2Click(Sender: TObject);
  private
    { Private declarations }
    FPresenter: TItemManagementPreseanter;
  public
    { Public declarations }
    constructor Create(APresenter: TItemManagementPreseanter); reintroduce; overload;
    destructor Destroy; override;
  end;

var
  FrmItemsManagement: TFrmItemsManagement;

implementation

{$R *.dfm}

constructor TFrmItemsManagement.Create(
  APresenter: TItemManagementPreseanter);
begin
  inherited Create(nil);

  FPresenter := APresenter;
  dbgItens.DataSource := FPresenter.Datasource;
  DBText2.DataSource := FPresenter.Datasource;
  FPresenter.GetAll;
end;

destructor TFrmItemsManagement.Destroy;
begin
  FPresenter.Free;
  inherited;
end;

procedure TFrmItemsManagement.FormShow(Sender: TObject);
begin
  Label2.Width := StyledPanel5.Width;
  Label3.Width := StyledPanel2.Width;
  Label4.Width := StyledPanel6.Width;
  Label5.Width := StyledPanel7.Width;
end;

procedure TFrmItemsManagement.Image2Click(Sender: TObject);
begin
  FPresenter.Edit;
end;

procedure TFrmItemsManagement.Image3Click(Sender: TObject);
begin
  if MessageDlg('Deseja remover o item ' + dbgItens.DataSource.DataSet.FieldByName('DESCRIPTION').AsString + '?',
    TMsgDlgType.mtWarning, mbYesNo, 0) = mrNo then
    Exit;

  FPresenter.Delete(dbgItens.DataSource.DataSet.FieldByName('ID').AsInteger);
end;

procedure TFrmItemsManagement.StyledSpeedButton1Click(Sender: TObject);
begin
   FPresenter.Add;
end;

end.
