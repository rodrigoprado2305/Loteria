object DM_Conexao: TDM_Conexao
  OnCreate = DataModuleCreate
  Height = 234
  Width = 308
  PixelsPerInch = 120
  object DBLoteria: TFDConnection
    Params.Strings = (
      'User_Name=sysdba'
      'Password=masterkey'
      'Database=D:\github\Rod\Delphi\Loteria\Produto\BD\LOTERIA.FDB'
      'CharacterSet=WIN1252'
      'DriverID=FB')
    LoginPrompt = False
    Left = 70
    Top = 30
  end
  object spLotofacil: TFDStoredProc
    Connection = DBLoteria
    StoredProcName = 'STPINS_LOTOFACIL'
    Left = 70
    Top = 150
    ParamData = <
      item
        Position = 1
        Name = 'CONCURSO_LOTOFACIL_ID'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 2
        Name = 'DT_SORTEIO'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Position = 3
        Name = 'BOLA01'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 4
        Name = 'BOLA02'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 5
        Name = 'BOLA03'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 6
        Name = 'BOLA04'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 7
        Name = 'BOLA05'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 8
        Name = 'BOLA06'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 9
        Name = 'BOLA07'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 10
        Name = 'BOLA08'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 11
        Name = 'BOLA09'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 12
        Name = 'BOLA10'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 13
        Name = 'BOLA11'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 14
        Name = 'BOLA12'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 15
        Name = 'BOLA13'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 16
        Name = 'BOLA14'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Position = 17
        Name = 'BOLA15'
        DataType = ftInteger
        ParamType = ptInput
      end>
  end
  object qryAux: TFDQuery
    Connection = DBLoteria
    Left = 70
    Top = 90
  end
  object FDPhysFBDriverLink1: TFDPhysFBDriverLink
    OnDriverCreated = FDPhysFBDriverLink1DriverCreated
    Left = 182
    Top = 34
  end
  object FDGUIxWaitCursor1: TFDGUIxWaitCursor
    Provider = 'Forms'
    Left = 206
    Top = 92
  end
  object spMegaSena: TFDStoredProc
    Connection = DBLoteria
    Left = 192
    Top = 152
  end
end
