object Form1: TForm1
  Left = 384
  Top = 124
  Width = 838
  Height = 519
  Caption = 'Form1'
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
  object mmoTeste: TMemo
    Left = 0
    Top = 0
    Width = 193
    Height = 313
    TabOrder = 0
  end
  object TButton
    Left = 200
    Top = 0
    Width = 209
    Height = 25
    Caption = 'Qtd de x q sairam'
    TabOrder = 1
    OnClick = Button2Click
  end
  object btnSeq: TButton
    Left = 200
    Top = 32
    Width = 209
    Height = 25
    Caption = 'sequencias dos jogos'
    TabOrder = 2
    OnClick = btnSeqClick
  end
  object btnAtras: TButton
    Left = 200
    Top = 152
    Width = 209
    Height = 25
    Caption = 'atrasos'
    TabOrder = 3
    OnClick = btnAtrasClick
  end
  object Button1: TButton
    Left = 200
    Top = 104
    Width = 161
    Height = 25
    Caption = 'minha sequencia'
    TabOrder = 4
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 200
    Top = 184
    Width = 209
    Height = 25
    Caption = 'Atrasos by Imex'
    TabOrder = 5
    OnClick = Button2Click
  end
  object Button3: TButton
    Left = 280
    Top = 264
    Width = 75
    Height = 25
    Caption = 'Bolha'
    TabOrder = 6
    OnClick = Button3Click
  end
  object Button4: TButton
    Left = 280
    Top = 296
    Width = 75
    Height = 25
    Caption = 'Button4'
    TabOrder = 7
    OnClick = Button4Click
  end
end
