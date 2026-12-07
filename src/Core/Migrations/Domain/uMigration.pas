unit uMigration;

interface

type
  TMigration = class
    private
      FId: Integer;
      FDescription: string;
      FSQL: string;
      FVersion: Integer;
      FDateTime: TDateTime;

    public
      constructor Create(aDescription, aSQL: String; aVersion: integer; aDateTime: TDateTime);
      destructor Destroy; override;

      property Id: Integer read FId write FId;
      property Description: string read FDescription write FDescription;
      property SQL: string read FSQL write FSQL;
      property Version: Integer read FVersion write FVersion;
      property DateTime: TDateTime read FDateTime write FDateTime;
  end;

implementation

{ TMigration }

constructor TMigration.Create(aDescription, aSQL: String; aVersion: integer; aDateTime: TDateTime);
begin
  Self.Description := aDescription;
  Self.SQL := aSQL;
  Self.Version := aVersion;
  Self.DateTime := aDateTime;
end;

destructor TMigration.Destroy;
begin

  inherited;
end;

end.
