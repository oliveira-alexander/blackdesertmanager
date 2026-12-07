unit Lib.Vcl.Effects;

interface

uses
  System.Classes,
  VCL.ExtCtrls,
  SysUtils,
  Math;

type
  TLibVCLEffects = class
    public
      class procedure PanelHoverSizeUp(var aPanel : TPanel; aPercent: Double);
  end;

implementation

{ THover }

{ TLibVCLEffects }

class procedure TLibVCLEffects.PanelHoverSizeUp(var aPanel : TPanel; aPercent: Double);
begin
  if(aPanel = nil) or (aPercent <= 0) then
    Exit;

  aPanel.Height := Trunc(aPanel.Height * (1 + (aPercent / 100)));
end;

end.
