unit uIItem.Service;

interface

uses
  System.Generics.Collections,
  uItem;

type
  IItemService = interface
    ['{DB43C365-4213-47D8-AC5D-160D17FEB58F}']

    procedure Add(aItem: TItem);
    procedure Edit(aItem: TItem);
    procedure Delete(aId: Integer);

    function GetById(aId: Integer): TItem;
    function GetAll(): TList<TItem>;
  end;
implementation

end.
