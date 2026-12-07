unit uMenu;

interface

uses
  Winapi.Windows, Winapi.Messages,
  System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Vcl.ExtCtrls, uMenuPresentation,
  Vcl.StyledPanel, Vcl.ButtonStylesAttributes, Vcl.StyledButton,
  Vcl.StyledAnimatedButton, System.Skia, Vcl.Skia, Vcl.Buttons, Vcl.StdCtrls;

type
  TfrmMenu = class(TForm)
    pnlContent: TStyledPanel;
    pnlMenu: TPanel;
    btnHome: TSpeedButton;
    imgLogo: TSkAnimatedImage;
    btnItens: TSpeedButton;
    btnReceitas: TSpeedButton;
    btnProducao: TSpeedButton;
    btnFechar: TSpeedButton;
    StyledPanel1: TStyledPanel;
    lblStatus: TLabel;
    SkLabel1: TLabel;
    procedure OpenForm(aForm: TForm);
    procedure ButtonsOnMouseEnter(Sender: TObject);
    procedure ButtonsOnMouseLeave(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnItensClick(Sender: TObject);
    procedure btnReceitasClick(Sender: TObject);
    procedure btnProducaoClick(Sender: TObject);
  private
    { Private declarations }
    FPresentation: TMenuPresentation;
    FCurrentForm: TForm;

    procedure GetConnectionStatus;

  public
    { Public declarations }
  end;

var
  frmMenu: TfrmMenu;

implementation

uses
  uFrm.Items.Management;

{$R *.dfm}

procedure TfrmMenu.btnFecharClick(Sender: TObject);
begin
  FPresentation.FecharAplicacao;
end;

procedure TfrmMenu.OpenForm(aForm: TForm);
begin
  FreeAndNil(FCurrentForm);

  FCurrentForm := aForm;
  FCurrentForm.Parent := pnlContent;
  FCurrentForm.BorderStyle := bsNone;
  FCurrentForm.Align := alClient;
  FCurrentForm.Show;
end;

procedure TfrmMenu.btnItensClick(Sender: TObject);
begin
  OpenForm(FPresentation.OpenItemsManagement);
end;

procedure TfrmMenu.btnProducaoClick(Sender: TObject);
begin
  OpenForm(FPresentation.OpenProductionManagement);
end;

procedure TfrmMenu.btnReceitasClick(Sender: TObject);
begin
  OpenForm(FPresentation.OpenRecipesManagement);
end;

procedure TfrmMenu.ButtonsOnMouseEnter(Sender: TObject);
begin
  TSpeedButton(Sender).Font.Color := clBlack;
  TSpeedButton(Sender).Font.Size := 13;
end;

procedure TfrmMenu.ButtonsOnMouseLeave(Sender: TObject);
begin
  TSpeedButton(Sender).Font.Color := clWhite;
  TSpeedButton(Sender).Font.Size := 11;
end;

procedure TfrmMenu.FormCreate(Sender: TObject);
begin
  FPresentation := TMenuPresentation.New;

  GetConnectionStatus;
end;

procedure TfrmMenu.FormDestroy(Sender: TObject);
begin
  FreeAndNil(FCurrentForm);
  FPresentation.Free;
end;

procedure TfrmMenu.GetConnectionStatus;
begin
  if FPresentation.GetConnected then
    begin
      lblStatus.Font.Color := clGreen;
      lblStatus.Caption := 'Conectado';
    end
  else
    begin
      lblStatus.Font.Color := clRed;
      lblStatus.Caption := 'Sem Conex�o';
    end;
end;

end.
