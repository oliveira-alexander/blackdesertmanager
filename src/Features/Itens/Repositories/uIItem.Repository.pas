unit uIItem.Repository;

interface

uses
  System.Generics.Collections,
  uItem;

type
  IItemRepository = interface
    ['{BA319CEC-8132-4F22-BC72-3DA217982B9D}']

    procedure Add(aItem: TItem);
    procedure Edit(aItem: TItem);
    procedure Delete(aId: Integer);

    function GetById(aId: integer): TItem;
    function GetAll: TList<TItem>;
  end;
implementation

end.
