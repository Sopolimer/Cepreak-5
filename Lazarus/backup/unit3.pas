unit Unit3;

{$mode ObjFPC}

interface

uses
  Classes, SysUtils, LResources, Forms, Controls, Graphics, Dialogs, Grids,
  StdCtrls;

type

  { TForm3 }

  TForm3 = class(TForm)
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    Edit4: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    StringGrid1: TStringGrid;
    procedure FormCreate(Sender: TObject);
  private

  public

  end;

var
  Form3: TForm3;

implementation

{ TForm3 }

procedure TForm3.FormCreate(Sender: TObject);
begin
  form3.StringGrid1.cells[0,0]:='№';
  form3.StringGrid1.cells[1,0]:='x';
  form3.StringGrid1.cells[2,0]:='y';
  form3.StringGrid1.cells[3,0]:='z';
  form3.StringGrid1.cells[4,0]:='h';
  form3.StringGrid1.cells[5,0]:='0;1';
  form3.StringGrid1.cells[6,0]:='Атомы';
  form3.StringGrid1.cells[7,0]:='3-,...,8+';
  form3.StringGrid1.cells[8,0]:='ls;hs';
  form3.StringGrid1.cells[9,0]:='Группы';
  form3.StringGrid1.cells[10,0]:='Σ★=0';
end;

initialization
  {$I unit3.lrs}

end.

