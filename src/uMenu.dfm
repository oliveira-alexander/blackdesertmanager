object frmMenu: TfrmMenu
  Left = 0
  Top = 0
  BorderStyle = bsNone
  Caption = 'BlackDesert Manager'
  ClientHeight = 600
  ClientWidth = 1016
  Color = 2964498
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWhite
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poDefault
  Visible = True
  WindowState = wsMaximized
  StyleElements = []
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  TextHeight = 15
  object pnlContent: TStyledPanel
    Left = 185
    Top = 0
    Width = 831
    Height = 600
    Align = alClient
    ShowCaption = False
    TabOrder = 0
    StyleElements = [seBorder]
    StyleRadius = 16
    StyleDrawType = btRoundRect
    StyleClass = 'Copper'
    object StyledPanel1: TStyledPanel
      Left = 0
      Top = 576
      Width = 831
      Height = 24
      Align = alBottom
      Padding.Left = 15
      TabOrder = 0
      StyleDrawType = btRoundRect
      object lblStatus: TLabel
        Left = 72
        Top = 0
        Width = 83
        Height = 24
        Align = alLeft
        Caption = 'Sem Conex'#227'o'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        Layout = tlCenter
        ExplicitHeight = 17
      end
      object SkLabel1: TLabel
        Left = 15
        Top = 0
        Width = 57
        Height = 24
        Align = alLeft
        AutoSize = False
        Caption = 'Status:'
        Color = clBlack
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
        ExplicitLeft = 6
      end
    end
  end
  object pnlMenu: TPanel
    Left = 0
    Top = 0
    Width = 185
    Height = 600
    Align = alLeft
    Caption = 'pnlMenu'
    Color = 2964498
    Padding.Left = 10
    Padding.Top = 10
    Padding.Right = 10
    Padding.Bottom = 10
    ParentBackground = False
    ShowCaption = False
    TabOrder = 1
    object btnHome: TSpeedButton
      Left = 11
      Top = 96
      Width = 163
      Height = 48
      ParentCustomHint = False
      Align = alTop
      BiDiMode = bdLeftToRight
      Caption = '&Home'
      Flat = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ParentBiDiMode = False
      ShowHint = False
      Transparent = False
      OnMouseEnter = ButtonsOnMouseEnter
      OnMouseLeave = ButtonsOnMouseLeave
      ExplicitLeft = 1
      ExplicitTop = 1
      ExplicitWidth = 183
    end
    object btnItens: TSpeedButton
      Left = 11
      Top = 144
      Width = 163
      Height = 48
      Align = alTop
      Caption = '&Itens'
      Flat = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      OnClick = btnItensClick
      OnMouseEnter = ButtonsOnMouseEnter
      OnMouseLeave = ButtonsOnMouseLeave
      ExplicitLeft = 22
      ExplicitTop = 248
    end
    object btnReceitas: TSpeedButton
      Left = 11
      Top = 192
      Width = 163
      Height = 48
      Align = alTop
      Caption = '&Receitas'
      Flat = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      OnClick = btnReceitasClick
      OnMouseEnter = ButtonsOnMouseEnter
      OnMouseLeave = ButtonsOnMouseLeave
      ExplicitTop = 246
    end
    object btnProducao: TSpeedButton
      Left = 11
      Top = 240
      Width = 163
      Height = 48
      Align = alTop
      Caption = '&Produ'#231#227'o'
      Flat = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      OnClick = btnProducaoClick
      OnMouseEnter = ButtonsOnMouseEnter
      OnMouseLeave = ButtonsOnMouseLeave
      ExplicitLeft = 22
      ExplicitTop = 312
    end
    object btnFechar: TSpeedButton
      Left = 11
      Top = 541
      Width = 163
      Height = 48
      Align = alBottom
      Caption = '&Fechar'
      Flat = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      OnClick = btnFecharClick
      OnMouseEnter = ButtonsOnMouseEnter
      OnMouseLeave = ButtonsOnMouseLeave
      ExplicitTop = 342
    end
    object imgLogo: TSkAnimatedImage
      AlignWithMargins = True
      Left = 11
      Top = 11
      Width = 163
      Height = 70
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 15
      Align = alTop
    end
  end
end
