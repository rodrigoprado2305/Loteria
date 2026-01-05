unit uLoteria;

interface

uses
  Controls;

type
  TTeste = Class
  private
    fCodigoID: integer;
  public
    Elementos : array of integer;
    property CodigoID : integer read fCodigoID write fCodigoID;
  end;

implementation

end.

Incompatible type: 'dynamic array' and 'integer'
