unit uFrm.Migrations.Updater;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Imaging.pngimage;

type
  TFrmMigrationsUpdater = class(TForm)
    pnlBackground: TPanel;
    pbUpdater: TProgressBar;
    pnlInfo: TPanel;
    pnlVersao: TPanel;
    Label1: TLabel;
    lblVersao: TLabel;
    Image1: TImage;
    Label2: TLabel;
  private
    { Private declarations }
  public
    { Public declarations }
    procedure UpdateContent(aVersion: string);
  end;

var
  FrmMigrationsUpdater: TFrmMigrationsUpdater;

implementation

{$R *.dfm}

{ TFrmMigrationsUpdater }

procedure TFrmMigrationsUpdater.UpdateContent(aVersion: string);
begin
  lblVersao.Caption := aVersion;

  pbUpdater.StepIt;

  Sleep(1000);

  Application.ProcessMessages;
end;

end.
