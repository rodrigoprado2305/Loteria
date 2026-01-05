object FormSplash: TFormSplash
  Left = 628
  Top = 412
  BorderIcons = []
  BorderStyle = bsNone
  Caption = 'SplashScreen'
  ClientHeight = 202
  ClientWidth = 304
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 304
    Height = 202
    Align = alClient
    BevelInner = bvRaised
    BorderStyle = bsSingle
    Caption = 'SPLASH'
    TabOrder = 0
    OnClick = Panel1Click
    object pbProc: TProgressBar
      Left = 2
      Top = 179
      Width = 296
      Height = 17
      Align = alBottom
      TabOrder = 0
    end
  end
end
