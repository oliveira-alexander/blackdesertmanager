unit uItem.Service;

interface

uses
  System.Generics.Collections,
  uItem,
  uIItem.Service,
  uIItem.Repository;


type
  TItemService = class(TInterfacedObject, IItemService)
    private
      FRepository: IItemRepository;

      constructor Create(aItemRepository: IItemRepository);
      destructor Destroy; override;
    public
      class function New(aItemRepository: IItemRepository): IItemService;

      procedure Add(aItem: TItem);
      procedure Edit(aItem: TItem);
      procedure Delete(aId: Integer);

      function GetById(aId: Integer): TItem;
      function GetAll(): TList<TItem>;
  end;
implementation

{ TItemService }

class function TItemService.New(aItemRepository: IItemRepository): IItemService;
begin
  Result := Self.Create(aItemRepository);
end;

procedure TItemService.Add(aItem: TItem);
begin
  FRepository.Add(aItem);
end;

constructor TItemService.Create(aItemRepository: IItemRepository);
begin
  FRepository := aItemRepository;
end;

procedure TItemService.Delete(aId: Integer);
begin
  FRepository.Delete(aId);
end;

destructor TItemService.Destroy;
begin
  inherited;
end;

procedure TItemService.Edit(aItem: TItem);
begin
  FRepository.Edit(aItem);
end;

function TItemService.GetAll: TList<TItem>;
begin
  Result := FRepository.GetAll();
end;

function TItemService.GetById(aId: Integer): TItem;
begin
  Result := FRepository.GetById(aId);
end;

end.
