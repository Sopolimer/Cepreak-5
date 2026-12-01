unit Unit2;

{$mode ObjFPC}

interface

uses
  Classes, SysUtils, LResources, Forms, Controls, Graphics, Dialogs, StdCtrls,
  Buttons, ExtCtrls;

type

  { TForm2 }

  TForm2 = class(TForm)
    BitBtn1: TBitBtn;
    BitBtn10: TBitBtn;
    BitBtn11: TBitBtn;
    BitBtn12: TBitBtn;
    Bit: TBitBtn;
    BitBtn13: TBitBtn;
    BitBtn14: TBitBtn;
    BitBtn15: TBitBtn;
    BitBtn16: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    BitBtn4: TBitBtn;
    BitBtn5: TBitBtn;
    BitBtn6: TBitBtn;
    BitBtn7: TBitBtn;
    BitBtn9: TBitBtn;
    Button1: TButton;
    Button2: TButton;
    Panel1: TPanel;
    procedure BitBtn10Click(Sender: TObject);
    procedure BitBtn11Click(Sender: TObject);
    procedure BitBtn12Click(Sender: TObject);
    procedure BitBtn13Click(Sender: TObject);
    procedure BitBtn14Click(Sender: TObject);
    procedure BitBtn15Click(Sender: TObject);
    procedure BitBtn16Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
    procedure BitBtn6Click(Sender: TObject);
    procedure BitBtn7Click(Sender: TObject);
    procedure BitBtn9Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private

  public

  end;

                    procedure testing;
                    procedure radius;
                    procedure numbers;
                    procedure podurovni;
                    procedure stroy;
                    procedure clear;
                    procedure Visual3D;
                    procedure clear3D;
var
  Form2: TForm2;
  hdd,test,sum,rad2,str,rad1,deltax,deltay,deltaz,hmin,Cwet,N1,dx,xmax,ymax,zmax,N,i,jn,ii,iii,rad,rad3,rad4,Num,Nummin,Nummax,bbb,ra,ra1,ra2,ra3,bb:integer;
  rad10,rad0,rad20,alpha,beta,gamma,kmash,k0,k1:real;
  vlo,xv,yv,zv,x0,y0,z0,a,x1,y1,z1,x,y,z,radmany,Tr,Tr1,Tr3,Tr2,Tr4,Tr5,cikl:array[1..1000] of integer;
  Zw:array[1..1000,1..1000] of integer;
  variable:array[1..1000] of byte;
  pod:array[1..5,1..9] OF integer;
  podur:array[0..9] of integer;

implementation
uses Unit1,Unit3;
{ TForm2 }

procedure testing;
var
  Num: Integer;
  Num1: Double;
  IsFloat: Boolean;
  aaa:integer;
begin
test:=0;
if N<>0 then begin
  if not TryStrToInt(form3.Edit1.Text, Num) then
  begin
    ShowMessage('Введите целое число в поле "№ перемещаемого атома"!');
    form3.Edit1.SetFocus; // Установить фокус обратно в Edit1
    test:=1;
  end;
  IsFloat := TryStrToFloat(form3.Edit2.Text, Num1);
  if IsFloat then begin end
  else begin ShowMessage('Введите целое или нецелое число в поле "Масштаб"!'); test:=1; end;
  if not TryStrToInt(form3.Edit3.Text, Num) then
  begin
    ShowMessage('Введите целое число в поле "Шаг"!');
    form3.Edit3.SetFocus; // Установить фокус обратно в Edit1
    test:=1;
  end;
    if not TryStrToInt(form3.Edit4.Text, Num) then
  begin
    ShowMessage('Введите целое число в поле "Σ▴-Σ★±ΣH-2ΣHe"!');
    form3.Edit4.SetFocus; // Установить фокус обратно в Edit1
    test:=1;
  end;
  for i:=1 to N do begin
  if form3.StringGrid1.cells[0,i]<>'' then
  if not TryStrToInt(form3.StringGrid1.cells[0,i], Num) then
  begin
    ShowMessage('Введите целое число в строку №'+inttostr(i)+' и в столбец "№" расчётной таблицы!');
    test:=1;
  end;
  if form3.StringGrid1.cells[1,i]<>'' then
  if not TryStrToInt(form3.StringGrid1.cells[1,i], Num) then
  begin
    ShowMessage('Введите целое число в строку №'+inttostr(i)+' и в столбец "x" расчётной таблицы!');
    test:=1;
  end;
  if form3.StringGrid1.cells[2,i]<>'' then
  if not TryStrToInt(form3.StringGrid1.cells[2,i], Num) then
  begin
    ShowMessage('Введите целое число в строку №'+inttostr(i)+' и в столбец "y" расчётной таблицы!');
    test:=1;
  end;
  if form3.StringGrid1.cells[3,i]<>'' then
  if not TryStrToInt(form3.StringGrid1.cells[3,i], Num) then
  begin
    ShowMessage('Введите целое число в строку №'+inttostr(i)+' и в столбец "z" расчётной таблицы!');
    test:=1;
  end;
  if form3.StringGrid1.cells[4,i]<>'' then
  if not TryStrToInt(form3.StringGrid1.cells[4,i], Num) then
  begin
    ShowMessage('Введите целое число в строку №'+inttostr(i)+' и в столбец "h" расчётной таблицы!');
    test:=1;
  end;
  if form3.StringGrid1.cells[10,i]<>'' then
    if not TryStrToInt(form3.StringGrid1.cells[10,i], Num) then
  begin
    ShowMessage('Введите целое число в строку №'+inttostr(i)+' и в столбец "Σ★='+inttostr(hdd)+'" расчётной таблицы!');
    test:=1;
  end;
  if form3.StringGrid1.cells[5,i]<>'' then
  if (form3.StringGrid1.cells[5,i]<>'0') and (form3.StringGrid1.cells[5,i]<>'1') then
  begin
    ShowMessage('Введите 0 - для внутреннего или 1 - для расположенного на внешней грани элементарной ячейки атома в строку №'+inttostr(i)+' и в столбец "0;1" расчётной таблицы!');
    test:=1;
  end;
  aaa:=0;
if form3.StringGrid1.cells[4,i]='1' then begin
if form3.StringGrid1.cells[6,i]='H' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='He' then begin aaa:=1; end;
end;
if form3.StringGrid1.cells[4,i]='2' then begin
if form3.StringGrid1.cells[6,i]='Li' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Be' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='B' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='C' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='N' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='O' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='F' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Ne' then begin aaa:=1; end;
end;
if form3.StringGrid1.cells[4,i]='3' then begin
if form3.StringGrid1.cells[6,i]='Na' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Mg' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Al' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Si' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='P' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='S' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Cl' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Ar' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='K' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Ca' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Sc' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Ti' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='V' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Cr' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Mn' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Fe' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Co' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Ni' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Cu' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Zn' then begin aaa:=1; end;
end;
if form3.StringGrid1.cells[4,i]='4' then begin
if form3.StringGrid1.cells[6,i]='Ga' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Ge' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='As' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Se' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Br' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Kr' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Rb' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Sr' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Y' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Zr' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Nb' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Mo' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Tc' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Ru' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Rh' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Pd' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Ag' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Cd' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='In' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Sn' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Sb' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Te' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='I' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Xe' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Cs' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Ba' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='La' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Ce' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Pr' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Nd' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Pm' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Sm' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Eu' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Gd' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Tb' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Dy' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Ho' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Er' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Tm' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Yb' then begin aaa:=1; end;
end;
if form3.StringGrid1.cells[4,i]='5' then begin
if form3.StringGrid1.cells[6,i]='Lu' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Hf' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Ta' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='W' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Re' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Os' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Ir' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Pt' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Au' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Hg' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Tl' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Pb' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Bi' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Po' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='At' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Rn' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Fr' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Ra' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Ac' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Th' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Pa' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='U' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Np' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Pu' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Am' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Cm' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Bk' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Cf' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Es' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Fm' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Md' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='No' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Lr' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Rf' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Db' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Sg' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Bh' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Hs' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Mt' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Ds' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Rg' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Cn' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Nh' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Fl' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Mc' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Lv' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Ts' then begin aaa:=1; end;
if form3.StringGrid1.cells[6,i]='Og' then begin aaa:=1; end;
end;
if aaa=0 then ShowMessage('Измените значения в строке №'+inttostr(i)+' и в столбцах "h" и "Атомы" расчётной таблицы!');
  end;
  end;
end;

procedure radius;
begin
rad:=10;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='N3-' then rad:=132;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='O2-' then rad:=126;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='S2-' then rad:=170;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Se2-' then rad:=184;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Te2-' then rad:=207;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='F1-' then rad:=119;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Cl1-' then rad:=167;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Br1-' then rad:=182;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='I1-' then rad:=206;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Li1+' then rad:=90;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Na1+' then rad:=116;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='K1+' then rad:=152;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Cu1+' then rad:=91;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Rb1+' then rad:=166;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Pd1+' then rad:=73;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ag1+' then rad:=129;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Cs1+' then rad:=167;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Au1+' then rad:=151;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Hg1+' then rad:=133;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Tl1+' then rad:=164;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Fr1+' then rad:=194;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Be2+' then rad:=59;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Mg2+' then rad:=86;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ca2+' then rad:=114;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ti2+' then rad:=100;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='V2+' then rad:=93;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Cr2+ls' then rad:=87;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Cr2+hs' then rad:=94;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Mn2+ls' then rad:=81;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Mn2+hs' then rad:=97;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Fe2+ls' then rad:=75;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Fe2+hs' then rad:=92;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Co2+ls' then rad:=79;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Co2+hs' then rad:=88;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ni2+ls' then rad:=83;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Cu2+' then rad:=87;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Zn2+' then rad:=88;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ge2+' then rad:=87;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Sr2+' then rad:=132;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Pd2+' then rad:=100;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ag2+' then rad:=108;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Cd2+' then rad:=109;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ba2+' then rad:=149;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Nd2+' then rad:=143;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Sm2+' then rad:=136;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Eu2+' then rad:=131;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Dy2+' then rad:=121;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Tm2+' then rad:=117;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Yb2+' then rad:=116;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Pt2+' then rad:=94;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Hg2+' then rad:=116;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Pb2+' then rad:=133;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ra2+' then rad:=162;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Np2+' then rad:=124;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Am2+' then rad:=140;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='B3+' then rad:=41;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='N3+' then rad:=30;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Al3+' then rad:=67;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='P3+' then rad:=58;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Sc3+' then rad:=88;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ti3+' then rad:=81;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='V3+' then rad:=78;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Cr3+ls' then rad:=75;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Mn3+ls' then rad:=72;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Mn3+hs' then rad:=78;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Fe3+ls' then rad:=69;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Fe3+hs' then rad:=78;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Co3+ls' then rad:=68;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Co3+hs' then rad:=75;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ni3+ls' then rad:=70;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ni3+hs' then rad:=74;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Cu3+' then rad:=68;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ga3+' then rad:=76;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='As3+' then rad:=72;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Br3+' then rad:=73;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Y3+' then rad:=104;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Nb3+' then rad:=86;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Mo3+' then rad:=83;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ru3+' then rad:=82;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Rh3+' then rad:=80;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Pd3+' then rad:=90;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ag3+' then rad:=89;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='In3+' then rad:=94;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Sb3+' then rad:=90;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='La3+' then rad:=117;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ce3+' then rad:=115;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Pr3+' then rad:=113;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Nd3+' then rad:=112;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Pm3+' then rad:=111;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Sm3+' then rad:=109;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Eu3+' then rad:=108;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Gd3+' then rad:=107;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Tb3+' then rad:=106;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Dy3+' then rad:=105;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ho3+' then rad:=104;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Er3+' then rad:=103;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Tm3+' then rad:=102;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Yb3+' then rad:=100;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Lu3+' then rad:=100;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ta3+' then rad:=86;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ir3+' then rad:=82;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Au3+' then rad:=99;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Tl3+' then rad:=102;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Bi3+' then rad:=117;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ac3+' then rad:=126;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Pa3+' then rad:=116;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='U3+' then rad:=116;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Np3+' then rad:=115;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Pu3+' then rad:=114;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Am3+' then rad:=111;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Cm3+' then rad:=111;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Bk3+' then rad:=110;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Cf3+' then rad:=109;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Es3+' then rad:=92;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='C4+' then rad:=30;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Si4+' then rad:=54;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='S4+' then rad:=51;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ti4+' then rad:=74;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='V4+' then rad:=72;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Cr4+ls' then rad:=69;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Mn4+ls' then rad:=67;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Fe4+ls' then rad:=72;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Co4+hs' then rad:=67;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ni4+ls' then rad:=62;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ge4+' then rad:=67;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Se4+' then rad:=64;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Zr4+' then rad:=86;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Nb4+' then rad:=82;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Mo4+' then rad:=79;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Tc4+' then rad:=78;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ru4+' then rad:=76;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Rh4+' then rad:=74;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Pd4+' then rad:=75;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Sn4+' then rad:=83;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Te4+' then rad:=111;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ce4+' then rad:=101;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Pr4+' then rad:=99;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Tb4+' then rad:=90;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Hf4+' then rad:=85;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ta4+' then rad:=82;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='W4+' then rad:=80;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Re4+' then rad:=77;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Os4+' then rad:=77;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ir4+' then rad:=76;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Pt4+' then rad:=76;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Pb4+' then rad:=91;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Po4+' then rad:=108;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Th4+' then rad:=108;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Pa4+' then rad:=104;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='U4+' then rad:=103;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Np4+' then rad:=101;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Pu4+' then rad:=100;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Am4+' then rad:=99;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Cm4+' then rad:=99;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Bk4+' then rad:=97;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Cf4+' then rad:=96;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='N5+' then rad:=27;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='P5+' then rad:=52;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Cl5+' then rad:=26;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='V5+' then rad:=68;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Cr5+ls' then rad:=63;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Mn5+ls' then rad:=47;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='As5+' then rad:=60;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Br5+' then rad:=45;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Nb5+' then rad:=78;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Mo5+' then rad:=75;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Tc5+' then rad:=74;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ru5+' then rad:=70;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Rh5+' then rad:=69;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Sb5+' then rad:=74;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='I5+' then rad:=109;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ta5+' then rad:=78;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='W5+' then rad:=76;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Re5+' then rad:=72;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Os5+' then rad:=71;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ir5+' then rad:=71;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Pt5+' then rad:=71;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Au5+' then rad:=71;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Bi5+' then rad:=90;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Pa5+' then rad:=92;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='U5+' then rad:=90;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Np5+' then rad:=89;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Pu5+' then rad:=88;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='S6+' then rad:=43;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Cr6+ls' then rad:=58;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Mn6+ls' then rad:=39;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Fe6+ls' then rad:=39;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Se6+' then rad:=56;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Mo6+' then rad:=73;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Te6+' then rad:=70;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='W6+' then rad:=74;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Re6+' then rad:=69;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Os6+' then rad:=68;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Po6+' then rad:=81;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='U6+' then rad:=87;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Np6+' then rad:=86;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Pu6+' then rad:=85;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='F7+' then rad:=22;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Cl7+' then rad:=41;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Mn7+ls' then rad:=60;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Br7+' then rad:=53;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Tc7+' then rad:=70;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ru7+' then rad:=52;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='I7+' then rad:=67;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Re7+' then rad:=67;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Os7+' then rad:=66;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='At7+' then rad:=76;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Np7+' then rad:=85;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ru8+' then rad:=50;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Xe8+' then rad:=62;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Os8+' then rad:=53;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='H' then rad:=30;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='He' then rad:=93;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Li' then rad:=152;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Be' then rad:=111;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='B' then rad:=80;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='C' then rad:=77;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='N' then rad:=73;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='O' then rad:=74;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='F' then rad:=71;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ne' then rad:=112;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Na' then rad:=186;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Mg' then rad:=160;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Al' then rad:=143;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Si' then rad:=118;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='P' then rad:=110;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='S' then rad:=103;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Cl' then rad:=99;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ar' then rad:=154;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='K' then rad:=227;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ca' then rad:=197;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Sc' then rad:=161;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ti' then rad:=145;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='V' then rad:=131;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Cr' then rad:=125;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Mn' then rad:=137;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Fe' then rad:=124;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Co' then rad:=125;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ni' then rad:=125;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Cu' then rad:=128;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Zn' then rad:=133;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ga' then rad:=122;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ge' then rad:=123;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='As' then rad:=125;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Se' then rad:=116;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Br' then rad:=114;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Kr' then rad:=169;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Rb' then rad:=248;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Sr' then rad:=215;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Y' then rad:=178;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Zr' then rad:=159;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Nb' then rad:=143;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Mo' then rad:=136;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Tc' then rad:=135;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ru' then rad:=133;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Rh' then rad:=135;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Pd' then rad:=138;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ag' then rad:=145;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Cd' then rad:=149;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='In' then rad:=163;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Sn' then rad:=141;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Sb' then rad:=145;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Te' then rad:=143;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='I' then rad:=133;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Xe' then rad:=190;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Cs' then rad:=266;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ba' then rad:=217;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='La' then rad:=187;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ce' then rad:=183;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Pr' then rad:=182;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Nd' then rad:=182;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Pm' then rad:=180;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Sm' then rad:=181;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Eu' then rad:=202;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Gd' then rad:=179;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Tb' then rad:=177;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Dy' then rad:=177;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ho' then rad:=176;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Er' then rad:=175;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Tm' then rad:=174;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Yb' then rad:=193;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Lu' then rad:=174;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Hf' then rad:=156;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ta' then rad:=143;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='W' then rad:=137;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Re' then rad:=137;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Os' then rad:=134;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ir' then rad:=136;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Pt' then rad:=139;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Au' then rad:=144;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Hg' then rad:=150;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Tl' then rad:=170;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Pb' then rad:=175;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Bi' then rad:=155;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Po' then rad:=167;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='At' then rad:=144;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Rn' then rad:=220;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Fr' then rad:=280;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ra' then rad:=220;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Ac' then rad:=188;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Th' then rad:=180;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Pa' then rad:=163;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='U' then rad:=156;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Np' then rad:=156;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Pu' then rad:=160;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Am' then rad:=174;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Cm' then rad:=175;
if form3.StringGrid1.cells[6,ii]+form3.StringGrid1.cells[7,ii]+form3.StringGrid1.cells[8,ii]='Cf' then rad:=169;
end;

procedure Numbers;
begin
if form3.StringGrid1.cells[6,i]='H' then begin Num:=1; end;
if form3.StringGrid1.cells[6,i]='He' then begin Num:=2; end;
if form3.StringGrid1.cells[6,i]='Li' then begin Num:=3; end;
if form3.StringGrid1.cells[6,i]='Be' then begin Num:=4; end;
if form3.StringGrid1.cells[6,i]='B' then begin Num:=5; end;
if form3.StringGrid1.cells[6,i]='C' then begin Num:=6; end;
if form3.StringGrid1.cells[6,i]='N' then begin Num:=7; end;
if form3.StringGrid1.cells[6,i]='O' then begin Num:=8; end;
if form3.StringGrid1.cells[6,i]='F' then begin Num:=9; end;
if form3.StringGrid1.cells[6,i]='Ne' then begin Num:=10; end;
if form3.StringGrid1.cells[6,i]='Na' then begin Num:=11; end;
if form3.StringGrid1.cells[6,i]='Mg' then begin Num:=12; end;
if form3.StringGrid1.cells[6,i]='Al' then begin Num:=13; end;
if form3.StringGrid1.cells[6,i]='Si' then begin Num:=14; end;
if form3.StringGrid1.cells[6,i]='P' then begin Num:=15; end;
if form3.StringGrid1.cells[6,i]='S' then begin Num:=16; end;
if form3.StringGrid1.cells[6,i]='Cl' then begin Num:=17; end;
if form3.StringGrid1.cells[6,i]='Ar' then begin Num:=18; end;
if form3.StringGrid1.cells[6,i]='K' then begin Num:=19; end;
if form3.StringGrid1.cells[6,i]='Ca' then begin Num:=20; end;
if form3.StringGrid1.cells[6,i]='Sc' then begin Num:=21; end;
if form3.StringGrid1.cells[6,i]='Ti' then begin Num:=22; end;
if form3.StringGrid1.cells[6,i]='V' then begin Num:=23; end;
if form3.StringGrid1.cells[6,i]='Cr' then begin Num:=24; end;
if form3.StringGrid1.cells[6,i]='Mn' then begin Num:=25; end;
if form3.StringGrid1.cells[6,i]='Fe' then begin Num:=26; end;
if form3.StringGrid1.cells[6,i]='Co' then begin Num:=27; end;
if form3.StringGrid1.cells[6,i]='Ni' then begin Num:=28; end;
if form3.StringGrid1.cells[6,i]='Cu' then begin Num:=29; end;
if form3.StringGrid1.cells[6,i]='Zn' then begin Num:=30; end;
if form3.StringGrid1.cells[6,i]='Ga' then begin Num:=31; end;
if form3.StringGrid1.cells[6,i]='Ge' then begin Num:=32; end;
if form3.StringGrid1.cells[6,i]='As' then begin Num:=33; end;
if form3.StringGrid1.cells[6,i]='Se' then begin Num:=34; end;
if form3.StringGrid1.cells[6,i]='Br' then begin Num:=35; end;
if form3.StringGrid1.cells[6,i]='Kr' then begin Num:=36; end;
if form3.StringGrid1.cells[6,i]='Rb' then begin Num:=37; end;
if form3.StringGrid1.cells[6,i]='Sr' then begin Num:=38; end;
if form3.StringGrid1.cells[6,i]='Y' then begin Num:=39; end;
if form3.StringGrid1.cells[6,i]='Zr' then begin Num:=40; end;
if form3.StringGrid1.cells[6,i]='Nb' then begin Num:=41; end;
if form3.StringGrid1.cells[6,i]='Mo' then begin Num:=42; end;
if form3.StringGrid1.cells[6,i]='Tc' then begin Num:=43; end;
if form3.StringGrid1.cells[6,i]='Ru' then begin Num:=44; end;
if form3.StringGrid1.cells[6,i]='Rh' then begin Num:=45; end;
if form3.StringGrid1.cells[6,i]='Pd' then begin Num:=46; end;
if form3.StringGrid1.cells[6,i]='Ag' then begin Num:=47; end;
if form3.StringGrid1.cells[6,i]='Cd' then begin Num:=48; end;
if form3.StringGrid1.cells[6,i]='In' then begin Num:=49; end;
if form3.StringGrid1.cells[6,i]='Sn' then begin Num:=50; end;
if form3.StringGrid1.cells[6,i]='Sb' then begin Num:=51; end;
if form3.StringGrid1.cells[6,i]='Te' then begin Num:=52; end;
if form3.StringGrid1.cells[6,i]='I' then begin Num:=53; end;
if form3.StringGrid1.cells[6,i]='Xe' then begin Num:=54; end;
if form3.StringGrid1.cells[6,i]='Cs' then begin Num:=55; end;
if form3.StringGrid1.cells[6,i]='Ba' then begin Num:=56; end;
if form3.StringGrid1.cells[6,i]='La' then begin Num:=57; end;
if form3.StringGrid1.cells[6,i]='Ce' then begin Num:=58; end;
if form3.StringGrid1.cells[6,i]='Pr' then begin Num:=59; end;
if form3.StringGrid1.cells[6,i]='Nd' then begin Num:=60; end;
if form3.StringGrid1.cells[6,i]='Pm' then begin Num:=61; end;
if form3.StringGrid1.cells[6,i]='Sm' then begin Num:=62; end;
if form3.StringGrid1.cells[6,i]='Eu' then begin Num:=63; end;
if form3.StringGrid1.cells[6,i]='Gd' then begin Num:=64; end;
if form3.StringGrid1.cells[6,i]='Tb' then begin Num:=65; end;
if form3.StringGrid1.cells[6,i]='Dy' then begin Num:=66; end;
if form3.StringGrid1.cells[6,i]='Ho' then begin Num:=67; end;
if form3.StringGrid1.cells[6,i]='Er' then begin Num:=68; end;
if form3.StringGrid1.cells[6,i]='Tm' then begin Num:=69; end;
if form3.StringGrid1.cells[6,i]='Yb' then begin Num:=70; end;
if form3.StringGrid1.cells[6,i]='Lu' then begin Num:=71; end;
if form3.StringGrid1.cells[6,i]='Hf' then begin Num:=72; end;
if form3.StringGrid1.cells[6,i]='Ta' then begin Num:=73; end;
if form3.StringGrid1.cells[6,i]='W' then begin Num:=74; end;
if form3.StringGrid1.cells[6,i]='Re' then begin Num:=75; end;
if form3.StringGrid1.cells[6,i]='Os' then begin Num:=76; end;
if form3.StringGrid1.cells[6,i]='Ir' then begin Num:=77; end;
if form3.StringGrid1.cells[6,i]='Pt' then begin Num:=78; end;
if form3.StringGrid1.cells[6,i]='Au' then begin Num:=79; end;
if form3.StringGrid1.cells[6,i]='Hg' then begin Num:=80; end;
if form3.StringGrid1.cells[6,i]='Tl' then begin Num:=81; end;
if form3.StringGrid1.cells[6,i]='Pb' then begin Num:=82; end;
if form3.StringGrid1.cells[6,i]='Bi' then begin Num:=83; end;
if form3.StringGrid1.cells[6,i]='Po' then begin Num:=84; end;
if form3.StringGrid1.cells[6,i]='At' then begin Num:=85; end;
if form3.StringGrid1.cells[6,i]='Rn' then begin Num:=86; end;
if form3.StringGrid1.cells[6,i]='Fr' then begin Num:=87; end;
if form3.StringGrid1.cells[6,i]='Ra' then begin Num:=88; end;
if form3.StringGrid1.cells[6,i]='Ac' then begin Num:=89; end;
if form3.StringGrid1.cells[6,i]='Th' then begin Num:=90; end;
if form3.StringGrid1.cells[6,i]='Pa' then begin Num:=91; end;
if form3.StringGrid1.cells[6,i]='U' then begin Num:=92; end;
if form3.StringGrid1.cells[6,i]='Np' then begin Num:=93; end;
if form3.StringGrid1.cells[6,i]='Pu' then begin Num:=94; end;
if form3.StringGrid1.cells[6,i]='Am' then begin Num:=95; end;
if form3.StringGrid1.cells[6,i]='Cm' then begin Num:=96; end;
if form3.StringGrid1.cells[6,i]='Bk' then begin Num:=97; end;
if form3.StringGrid1.cells[6,i]='Cf' then begin Num:=98; end;
if form3.StringGrid1.cells[6,i]='Es' then begin Num:=99; end;
if form3.StringGrid1.cells[6,i]='Fm' then begin Num:=100; end;
if form3.StringGrid1.cells[6,i]='Md' then begin Num:=101; end;
if form3.StringGrid1.cells[6,i]='No' then begin Num:=102; end;
if form3.StringGrid1.cells[6,i]='Lr' then begin Num:=103; end;
if form3.StringGrid1.cells[6,i]='Rf' then begin Num:=104; end;
if form3.StringGrid1.cells[6,i]='Db' then begin Num:=105; end;
if form3.StringGrid1.cells[6,i]='Sg' then begin Num:=106; end;
if form3.StringGrid1.cells[6,i]='Bh' then begin Num:=107; end;
if form3.StringGrid1.cells[6,i]='Hs' then begin Num:=108; end;
if form3.StringGrid1.cells[6,i]='Mt' then begin Num:=109; end;
if form3.StringGrid1.cells[6,i]='Ds' then begin Num:=110; end;
if form3.StringGrid1.cells[6,i]='Rg' then begin Num:=111; end;
if form3.StringGrid1.cells[6,i]='Cn' then begin Num:=112; end;
if form3.StringGrid1.cells[6,i]='Nh' then begin Num:=113; end;
if form3.StringGrid1.cells[6,i]='Fl' then begin Num:=114; end;
if form3.StringGrid1.cells[6,i]='Mc' then begin Num:=115; end;
if form3.StringGrid1.cells[6,i]='Lv' then begin Num:=116; end;
if form3.StringGrid1.cells[6,i]='Ts' then begin Num:=117; end;
if form3.StringGrid1.cells[6,i]='Og' then begin Num:=118; end;
end;

procedure podurovni;
begin
pod[2,1]:=2;
pod[2,2]:=6;
pod[3,1]:=2;
pod[3,2]:=6;
pod[3,3]:=2;
pod[3,4]:=10;
pod[4,1]:=6;
pod[4,2]:=2;
pod[4,3]:=10;
pod[4,4]:=6;
pod[4,5]:=2;
pod[4,6]:=14;
pod[5,1]:=10;
pod[5,2]:=6;
pod[5,3]:=2;
pod[5,4]:=14;
pod[5,5]:=10;
pod[5,6]:=6;
pod[5,7]:=2;
pod[5,8]:=18;
end;

procedure clear;
begin
form3.label6.caption:='Σ▴-ΣH=0,...,0';
Form1.Canvas.Pen.Width:=2;
form1.Canvas.Pen.Color:=clblack;
if N=0 then kmash:=strtofloat(form3.edit2.text)/5;
if N=0 then k0:=3;
if N<>0 then
for i:=1 to N do begin
  //на 1-й четверти
x[i]:=750+round(x0[i]*k0);
z[i]:=250+round(z0[i]*k0);
x1[i]:=round((a[i]*2-1)*5*k0);
Form1.Canvas.Line(x[i]-x1[i],z[i]-x1[i],x[i]+x1[i],z[i]-x1[i]);
Form1.Canvas.Line(x[i]+x1[i],z[i]-x1[i],x[i]+x1[i],z[i]+x1[i]);
Form1.Canvas.Line(x[i]+x1[i],z[i]+x1[i],x[i]-x1[i],z[i]+x1[i]);
Form1.Canvas.Line(x[i]-x1[i],z[i]+x1[i],x[i]-x1[i],z[i]-x1[i]);
x1[i]:=round(5*k0);
Form1.Canvas.Line(x[i]-x1[i],z[i]-x1[i],x[i]+x1[i],z[i]-x1[i]);
Form1.Canvas.Line(x[i]+x1[i],z[i]-x1[i],x[i]+x1[i],z[i]+x1[i]);
Form1.Canvas.Line(x[i]+x1[i],z[i]+x1[i],x[i]-x1[i],z[i]+x1[i]);
Form1.Canvas.Line(x[i]-x1[i],z[i]+x1[i],x[i]-x1[i],z[i]-x1[i]);

//на 2-й четверти
y[i]:=250+round(y0[i]*k0);
z[i]:=250+round(z0[i]*k0);
x1[i]:=round((a[i]*2-1)*5*k0);
Form1.Canvas.Line(y[i]-x1[i],z[i]-x1[i],y[i]+x1[i],z[i]-x1[i]);
Form1.Canvas.Line(y[i]+x1[i],z[i]-x1[i],y[i]+x1[i],z[i]+x1[i]);
Form1.Canvas.Line(y[i]+x1[i],z[i]+x1[i],y[i]-x1[i],z[i]+x1[i]);
Form1.Canvas.Line(y[i]-x1[i],z[i]+x1[i],y[i]-x1[i],z[i]-x1[i]);
x1[i]:=round(5*k0);
Form1.Canvas.Line(y[i]-x1[i],z[i]-x1[i],y[i]+x1[i],z[i]-x1[i]);
Form1.Canvas.Line(y[i]+x1[i],z[i]-x1[i],y[i]+x1[i],z[i]+x1[i]);
Form1.Canvas.Line(y[i]+x1[i],z[i]+x1[i],y[i]-x1[i],z[i]+x1[i]);
Form1.Canvas.Line(y[i]-x1[i],z[i]+x1[i],y[i]-x1[i],z[i]-x1[i]);

//на 3-й четверти
x[i]:=750+round(x0[i]*k0);
y[i]:=250+round(y0[i]*k0);
x1[i]:=round((a[i]*2-1)*5*k0);
Form1.Canvas.Line(y[i]-x1[i],x[i]-x1[i],y[i]+x1[i],x[i]-x1[i]);
Form1.Canvas.Line(y[i]+x1[i],x[i]-x1[i],y[i]+x1[i],x[i]+x1[i]);
Form1.Canvas.Line(y[i]+x1[i],x[i]+x1[i],y[i]-x1[i],x[i]+x1[i]);
Form1.Canvas.Line(y[i]-x1[i],x[i]+x1[i],y[i]-x1[i],x[i]-x1[i]);
x1[i]:=round(5*k0);
Form1.Canvas.Line(y[i]-x1[i],x[i]-x1[i],y[i]+x1[i],x[i]-x1[i]);
Form1.Canvas.Line(y[i]+x1[i],x[i]-x1[i],y[i]+x1[i],x[i]+x1[i]);
Form1.Canvas.Line(y[i]+x1[i],x[i]+x1[i],y[i]-x1[i],x[i]+x1[i]);
Form1.Canvas.Line(y[i]-x1[i],x[i]+x1[i],y[i]-x1[i],x[i]-x1[i]);
form1.canvas.Font.Color:=clblack;
form1.Canvas.TextOut(y[i],x[i], inttostr(i));
form1.Canvas.TextOut(x[i],z[i], inttostr(i));
form1.Canvas.TextOut(y[i],z[i], inttostr(i));
        form1.canvas.Pen.Color:=clblack;
        if radmany[i]<>1 then form1.canvas.Arc(
 trunc(750+round(x0[i]*k0-(k0*radmany[i]))),
 trunc(250+round(z0[i]*k0-(k0*radmany[i]))),
 trunc(750+round(x0[i]*k0+(k0*radmany[i]))),
 trunc(250+round(z0[i]*k0+(k0*radmany[i]))),trunc(x0[i]*k0-10),trunc(z0[i]*k0),trunc(x0[i]*k0-10),trunc(z0[i]*k0));

                 if radmany[i]<>1 then form1.canvas.Arc(
          trunc(250+round(y0[i]*k0-(k0*radmany[i]))),
          trunc(250+round(z0[i]*k0-(k0*radmany[i]))),
          trunc(250+round(y0[i]*k0+(k0*radmany[i]))),
          trunc(250+round(z0[i]*k0+(k0*radmany[i]))),trunc(y0[i]*k0-10),trunc(z0[i]*k0),trunc(y0[i]*k0-10),trunc(z0[i]*k0));

                                   if radmany[i]<>1 then form1.canvas.Arc(
          trunc(250+round(y0[i]*k0-(k0*radmany[i]))),
          trunc(750+round(x0[i]*k0-(k0*radmany[i]))),
          trunc(250+round(y0[i]*k0+(k0*radmany[i]))),
          trunc(750+round(x0[i]*k0+(k0*radmany[i]))),trunc(y0[i]*k0-10),trunc(x0[i]*k0),trunc(y0[i]*k0-10),trunc(x0[i]*k0));
end;
N1:=N;
end;

procedure stroy;
label met, met1;
begin
form2.panel1.font.color:=clwhite;
kmash:=strtofloat(form3.edit2.text)/5;
if N<>0 then begin
sum:=0;
for i:=1 to N do sum:=sum+strtoint(form3.StringGrid1.cells[5,i]);  //sum - общее число атомов на внешних гранях решётки Браве
if sum=0 then sum:=1;  //Сомнительно
//Если хотя бы одна ячейка пустая, то уменьшаем N до соответствующей ячейки. НАЧАЛО!
for i:=1 to N do begin
if (form3.StringGrid1.cells[0,i]='') or (form3.StringGrid1.cells[1,i]='') or (form3.StringGrid1.cells[2,i]='') or (form3.StringGrid1.cells[3,i]='') or (form3.StringGrid1.cells[4,i]='') then
begin
for iii:=0 to 10 do for ii:=i to N do form3.StringGrid1.cells[iii,ii]:='';
N:=i-1;
form3.edit1.text:=inttostr(N);
end;
if (form3.StringGrid1.cells[0,i]='') or (form3.StringGrid1.cells[1,i]='') or (form3.StringGrid1.cells[2,i]='') or (form3.StringGrid1.cells[3,i]='') or (form3.StringGrid1.cells[4,i]='') then break;
end;
//КОНЕЦ!
//Определяем атомные радиусы
for ii:=1 to N do begin
radius;
radmany[ii]:=round(rad*kmash);
end;
//Определяем xmax,ymax,zmax и k0
xmax:=0;
ymax:=0;
zmax:=0;
for i:=1 to N do begin
if radmany[i]>((strtoint(form3.StringGrid1.cells[4,i])*2-1)*5) then dx:=round(radmany[i]) else dx:=((strtoint(form3.StringGrid1.cells[4,i])*2-1)*5);
if xmax<10*abs(strtoint(form3.StringGrid1.cells[1,i]))+dx then xmax:=10*(abs(strtoint(form3.StringGrid1.cells[1,i])))+dx;
if ymax<10*abs(strtoint(form3.StringGrid1.cells[2,i]))+dx then ymax:=10*(abs(strtoint(form3.StringGrid1.cells[2,i])))+dx;
if zmax<10*abs(strtoint(form3.StringGrid1.cells[3,i]))+dx then zmax:=10*(abs(strtoint(form3.StringGrid1.cells[3,i])))+dx;
end;
if (xmax>=ymax) and (xmax>=zmax) then k0:=230/xmax;
if (ymax>=xmax) and (ymax>=zmax) then k0:=230/ymax;
if (zmax>=ymax) and (zmax>=xmax) then k0:=230/zmax;
form1.Canvas.Pen.Color:=clyellow;
//Тесты на пересечения на расположение сетки и т.д.
if N>1 then for i:=1 to N-1 do for ii:=i+1 to N do if (((form3.StringGrid1.cells[4,ii]='1') or (form3.StringGrid1.cells[4,i]='1')) and ((abs(strtoint(form3.StringGrid1.cells[1,i])-strtoint(form3.StringGrid1.cells[1,ii]))<=strtoint(form3.StringGrid1.cells[4,i])+strtoint(form3.StringGrid1.cells[4,ii])-2) and (abs(strtoint(form3.StringGrid1.cells[2,i])-strtoint(form3.StringGrid1.cells[2,ii]))<=strtoint(form3.StringGrid1.cells[4,i])+strtoint(form3.StringGrid1.cells[4,ii])-2) and (abs(strtoint(form3.StringGrid1.cells[3,i])-strtoint(form3.StringGrid1.cells[3,ii]))<=strtoint(form3.StringGrid1.cells[4,i])+strtoint(form3.StringGrid1.cells[4,ii])-2))) or ((abs(strtoint(form3.StringGrid1.cells[1,i])-strtoint(form3.StringGrid1.cells[1,ii]))<strtoint(form3.StringGrid1.cells[4,i])+strtoint(form3.StringGrid1.cells[4,ii])-2) and (abs(strtoint(form3.StringGrid1.cells[2,i])-strtoint(form3.StringGrid1.cells[2,ii]))<strtoint(form3.StringGrid1.cells[4,i])+strtoint(form3.StringGrid1.cells[4,ii])-2) and (abs(strtoint(form3.StringGrid1.cells[3,i])-strtoint(form3.StringGrid1.cells[3,ii]))<strtoint(form3.StringGrid1.cells[4,i])+strtoint(form3.StringGrid1.cells[4,ii])-2)) then form1.Canvas.Pen.Color:=clred;
rad:=0;
rad1:=0;
if N>1 then for ii:=2 to N do if abs(abs(strtoint(form3.StringGrid1.cells[1,ii])+strtoint(form3.StringGrid1.cells[2,ii])+strtoint(form3.StringGrid1.cells[3,ii]))/2-trunc(abs(strtoint(form3.StringGrid1.cells[1,ii])+strtoint(form3.StringGrid1.cells[2,ii])+strtoint(form3.StringGrid1.cells[3,ii]))/2))=abs(abs(strtoint(form3.StringGrid1.cells[1,1])+strtoint(form3.StringGrid1.cells[2,1])+strtoint(form3.StringGrid1.cells[3,1]))/2-trunc(abs(strtoint(form3.StringGrid1.cells[1,1])+strtoint(form3.StringGrid1.cells[2,1])+strtoint(form3.StringGrid1.cells[3,1]))/2)) then inc(rad) else inc(rad1);
if ((rad1<>0) and (rad=0)) or ((rad1<>0) and (rad<>0)) then form1.Canvas.Pen.Color:=clred;
//Очищаем Tr и Tr1, Tr2 и Tr3
for i:=1 to N do begin Tr[i]:=0; Tr1[i]:=0; Tr2[i]:=0; Tr3[i]:=0; end;
//Новый метод для вычисления количества треугольниуов
rad1:=0;
rad2:=0;
rad3:=0;
rad4:=0;
for i:=1 to N do
if strtoint(form3.StringGrid1.cells[4,i])>1 then
begin
Numbers; //В Num - химический  элемент атома под номером i; в form3.StringGrid1.cells[4,i] - номер квантового уравня;
if strtoint(form3.StringGrid1.cells[4,i])=2 then begin Nummin:=3; Nummax:=10; end;
if strtoint(form3.StringGrid1.cells[4,i])=3 then begin Nummin:=11; Nummax:=30; end;
if strtoint(form3.StringGrid1.cells[4,i])=4 then begin Nummin:=31; Nummax:=50; end;
if strtoint(form3.StringGrid1.cells[4,i])=5 then begin Nummin:=51; Nummax:=118; end;
podurovni;
rad:=0;
inc (Num);
if strtoint(form3.StringGrid1.cells[5,i])=0 then begin
for ii:=1 to (strtoint(form3.StringGrid1.cells[4,i])-1)*2 do begin if (Nummin+rad<Num) and (Nummin+rad+pod[strtoint(form3.StringGrid1.cells[4,i]),ii]>=Num) then begin Tr[i]:=Nummin+rad+pod[strtoint(form3.StringGrid1.cells[4,i]),ii]-Num; podur[i]:=ii; rad1:=rad1+Tr[i]; end; rad:=rad+pod[strtoint(form3.StringGrid1.cells[4,i]),ii]; end;
if podur[i]<(strtoint(form3.StringGrid1.cells[4,i])-1)*2 then for ii:=podur[i]+1 to podur[i]+1 do rad3:=rad3+pod[strtoint(form3.StringGrid1.cells[4,i]),ii];
end else begin
for ii:=1 to (strtoint(form3.StringGrid1.cells[4,i])-1)*2 do begin if (Nummin+rad<Num) and (Nummin+rad+pod[strtoint(form3.StringGrid1.cells[4,i]),ii]>=Num) then begin Tr1[i]:=Nummin+rad+pod[strtoint(form3.StringGrid1.cells[4,i]),ii]-Num; podur[i]:=ii; rad2:=rad2+Tr1[i]; end; rad:=rad+pod[strtoint(form3.StringGrid1.cells[4,i]),ii]; end;
if podur[i]<(strtoint(form3.StringGrid1.cells[4,i])-1)*2 then for ii:=podur[i]+1 to podur[i]+1 do rad4:=rad4+pod[strtoint(form3.StringGrid1.cells[4,i]),ii];
end;
dec (Num);
end;
form3.label6.caption:='Σ▴-ΣH='+floattostr(rad1+rad2/sum)+',...,'+floattostr(rad1+rad2/sum+rad3+rad4/sum);
//Определяем количество звёзд на каждое химическое соединение
rad:=0;
rad1:=0;
for ii:=1 to N do for i:=1 to N do Zw[ii,i]:=0;
for ii:=1 to N do begin
form3.StringGrid1.cells[10,ii]:='0';
for i:=ii to N do if i<>ii then begin
if (strtoint(form3.StringGrid1.cells[4,i])>1) and (strtoint(form3.StringGrid1.cells[4,ii])>1) then begin
if strtoint(form3.StringGrid1.cells[4,i])>strtoint(form3.StringGrid1.cells[4,ii]) then hmin:=strtoint(form3.StringGrid1.cells[4,ii]) else hmin:=strtoint(form3.StringGrid1.cells[4,i]);
if strtoint(form3.StringGrid1.cells[4,i])+strtoint(form3.StringGrid1.cells[4,ii])-1-abs(strtoint(form3.StringGrid1.cells[1,ii])-strtoint(form3.StringGrid1.cells[1,i]))>2*hmin-1 then Deltax:=2*hmin-1 else Deltax:=strtoint(form3.StringGrid1.cells[4,i])+strtoint(form3.StringGrid1.cells[4,ii])-1-abs(strtoint(form3.StringGrid1.cells[1,ii])-strtoint(form3.StringGrid1.cells[1,i]));
if strtoint(form3.StringGrid1.cells[4,i])+strtoint(form3.StringGrid1.cells[4,ii])-1-abs(strtoint(form3.StringGrid1.cells[2,ii])-strtoint(form3.StringGrid1.cells[2,i]))>2*hmin-1 then Deltay:=2*hmin-1 else Deltay:=strtoint(form3.StringGrid1.cells[4,i])+strtoint(form3.StringGrid1.cells[4,ii])-1-abs(strtoint(form3.StringGrid1.cells[2,ii])-strtoint(form3.StringGrid1.cells[2,i]));
if strtoint(form3.StringGrid1.cells[4,i])+strtoint(form3.StringGrid1.cells[4,ii])-1-abs(strtoint(form3.StringGrid1.cells[3,ii])-strtoint(form3.StringGrid1.cells[3,i]))>2*hmin-1 then Deltaz:=2*hmin-1 else Deltaz:=strtoint(form3.StringGrid1.cells[4,i])+strtoint(form3.StringGrid1.cells[4,ii])-1-abs(strtoint(form3.StringGrid1.cells[3,ii])-strtoint(form3.StringGrid1.cells[3,i]));
if (((abs(strtoint(form3.StringGrid1.cells[1,i])-strtoint(form3.StringGrid1.cells[1,ii])))<=strtoint(form3.StringGrid1.cells[4,i])+strtoint(form3.StringGrid1.cells[4,ii])-2) and ((abs(strtoint(form3.StringGrid1.cells[2,i])-strtoint(form3.StringGrid1.cells[2,ii])))<=strtoint(form3.StringGrid1.cells[4,i])+strtoint(form3.StringGrid1.cells[4,ii])-2) and ((abs(strtoint(form3.StringGrid1.cells[3,i])-strtoint(form3.StringGrid1.cells[3,ii])))=strtoint(form3.StringGrid1.cells[4,i])+strtoint(form3.StringGrid1.cells[4,ii])-2)) or
(((abs(strtoint(form3.StringGrid1.cells[1,i])-strtoint(form3.StringGrid1.cells[1,ii])))<=strtoint(form3.StringGrid1.cells[4,i])+strtoint(form3.StringGrid1.cells[4,ii])-2) and ((abs(strtoint(form3.StringGrid1.cells[3,i])-strtoint(form3.StringGrid1.cells[3,ii])))<=strtoint(form3.StringGrid1.cells[4,i])+strtoint(form3.StringGrid1.cells[4,ii])-2) and ((abs(strtoint(form3.StringGrid1.cells[2,i])-strtoint(form3.StringGrid1.cells[2,ii])))=strtoint(form3.StringGrid1.cells[4,i])+strtoint(form3.StringGrid1.cells[4,ii])-2)) or
(((abs(strtoint(form3.StringGrid1.cells[2,i])-strtoint(form3.StringGrid1.cells[2,ii])))<=strtoint(form3.StringGrid1.cells[4,i])+strtoint(form3.StringGrid1.cells[4,ii])-2) and ((abs(strtoint(form3.StringGrid1.cells[3,i])-strtoint(form3.StringGrid1.cells[3,ii])))<=strtoint(form3.StringGrid1.cells[4,i])+strtoint(form3.StringGrid1.cells[4,ii])-2) and ((abs(strtoint(form3.StringGrid1.cells[1,i])-strtoint(form3.StringGrid1.cells[1,ii])))=strtoint(form3.StringGrid1.cells[4,i])+strtoint(form3.StringGrid1.cells[4,ii])-2)) then if trunc(hmin/2)=hmin/2 then begin form3.StringGrid1.cells[10,ii]:=inttostr(strtoint(form3.StringGrid1.cells[10,ii])+round(Deltaz*Deltay*Deltax/2+1/3)); Zw[ii,i]:=round(Deltaz*Deltay*Deltax/2+1/3) end else begin Zw[ii,i]:=trunc(Deltaz*Deltay*Deltax/2+1/3); form3.StringGrid1.cells[10,ii]:=inttostr(strtoint(form3.StringGrid1.cells[10,ii])+trunc(Deltaz*Deltay*Deltax/2+1/3)); end;
end;
end;
end;
//Заполняем нулевые значения в количестве звёзд
//for ii:=1 to N do for i:=ii to N do Zw1[i,ii]:=Zw[i,ii];
for ii:=1 to N do for i:=1 to N do if Zw[i,ii]=0 then Zw[i,ii]:=Zw[ii,i];
//Определяем общее число звёзд в кристалле или в молекуле
hmin:=0;
for i:=1 to N do hmin:=hmin+strtoint(form3.StringGrid1.cells[10,i]);
form3.StringGrid1.cells[10,0]:='Σ★='+inttostr(hmin);
HDD:=hmin;
//Основной расчёт
if form1.Canvas.Pen.Color<>clred then begin
for i:=1 to N do cikl[i]:=podur[i];//В podur[i] могут быть не те значения
bbb:=0;
while bbb=0 do begin
rad1:=0;
rad2:=0;
for i:=1 to N do begin if strtoint(form3.StringGrid1.cells[5,i])=0 then begin rad1:=rad1+Tr[i]+pod[strtoint(form3.StringGrid1.cells[4,i]),cikl[i]+1]; Tr2[i]:=Tr[i]+pod[strtoint(form3.StringGrid1.cells[4,i]),cikl[i]+1]; end else begin rad2:=rad2+Tr1[i]+pod[strtoint(form3.StringGrid1.cells[4,i]),cikl[i]+1]; Tr3[i]:=Tr1[i]+pod[strtoint(form3.StringGrid1.cells[4,i]),cikl[i]+1]; end; end;
if rad1+rad2/sum+strtoint(form3.edit4.text)=HDD then
begin
//Тесты на 1 и 2 атома по количеству треугольников
for i:=1 to N do begin Tr4[i]:=Tr2[i]; Tr5[i]:=Tr3[i]; end;
for i:=1 to N do if strtoint(form3.StringGrid1.cells[5,i])<>0 then Tr2[i]:=Tr3[i];
ra:=0;
for i:=1 to N do begin
for ii:=i to N do
if {(Zw[i,ii]<>0) and} (form3.StringGrid1.cells[6,i]<>'H') and (form3.StringGrid1.cells[6,ii]<>'H') and (form3.StringGrid1.cells[6,i]<>'He') and (form3.StringGrid1.cells[6,ii]<>'He') then
begin if i<>ii then begin if Tr2[i]+Tr2[ii]<Zw[i,ii] then begin ra:=ra+(Zw[i,ii]-Tr2[i]-Tr2[ii]); end; end; end;
end;
if strtoint(form3.Edit4.text)<0 then ra3:=0 else ra3:=strtoint(form3.Edit4.text);
if ra3<ra then begin goto met; end else begin
ra:=0;
for i:=1 to N do
begin
ra1:=0;
if (form3.StringGrid1.cells[6,ra1]<>'H') and (form3.StringGrid1.cells[6,ra1]<>'He') then begin
for ii:=1 to N do ra1:=ra1+Zw[i,ii];
if form3.StringGrid1.cells[5,i]<>'0' then ra1:=ra1*sum;
if (ra1<Tr2[i]) {and (ra2=0) and (ra1<>0)} then ra:=ra+round(Tr2[i]-ra1);
end;
end;
if strtoint(form3.Edit4.text)>0 then ra3:=0 else ra3:=strtoint(form3.Edit4.text);
if ra3+ra<=0 then bbb:=1;
end;
met:
for i:=1 to N do begin Tr2[i]:=Tr4[i]; Tr3[i]:=Tr5[i]; end;
//Конец тестов
end;
inc (cikl[1]);
for i:=1 to N do if cikl[i]>(strtoint(form3.StringGrid1.cells[4,i])-1)*2 then begin if i<>N then begin cikl[i]:=podur[i]; inc (cikl[i+1]); end else begin if bbb<>1 then bbb:=2; end; end;
end;
end;
if form1.Canvas.Pen.Color<>clred then begin if bbb=1 then form1.Canvas.Pen.Color:=clgreen else form1.Canvas.Pen.Color:=clyellow; end;
//Конец основного расчёта
met1:
if form1.Canvas.Pen.Color=clgreen then begin form2.panel1.color:=clgreen; form2.panel1.caption:='Да'; end else begin form2.panel1.color:=clred; form2.panel1.caption:='Нет'; end;
if form1.Canvas.Pen.Color=clyellow then begin form2.panel1.font.color:=clblack; form2.panel1.color:=clyellow; form2.panel1.caption:='???'; end;
str:=0;
if form1.Canvas.Pen.Color=clgreen then str:=2 else str:=1;
for i:=1 to N do begin
if form1.Canvas.Pen.Color=clred then Cwet:=1 else Cwet:=2;
//на 1-й четверти
x0[i]:=10*strtoint(form3.StringGrid1.cells[1,i]);
y0[i]:=10*strtoint(form3.StringGrid1.cells[2,i]);
z0[i]:=-10*strtoint(form3.StringGrid1.cells[3,i]);
a[i]:=strtoint(form3.StringGrid1.cells[4,i]);
x[i]:=750+round(x0[i]*k0);


z[i]:=250+round(z0[i]*k0);
x1[i]:=round((a[i]*2-1)*5*k0);
Form1.Canvas.Line(x[i]-x1[i],z[i]-x1[i],x[i]+x1[i],z[i]-x1[i]);
Form1.Canvas.Line(x[i]+x1[i],z[i]-x1[i],x[i]+x1[i],z[i]+x1[i]);
Form1.Canvas.Line(x[i]+x1[i],z[i]+x1[i],x[i]-x1[i],z[i]+x1[i]);
Form1.Canvas.Line(x[i]-x1[i],z[i]+x1[i],x[i]-x1[i],z[i]-x1[i]);
x1[i]:=round(5*k0);
Form1.Canvas.Line(x[i]-x1[i],z[i]-x1[i],x[i]+x1[i],z[i]-x1[i]);
Form1.Canvas.Line(x[i]+x1[i],z[i]-x1[i],x[i]+x1[i],z[i]+x1[i]);
Form1.Canvas.Line(x[i]+x1[i],z[i]+x1[i],x[i]-x1[i],z[i]+x1[i]);
Form1.Canvas.Line(x[i]-x1[i],z[i]+x1[i],x[i]-x1[i],z[i]-x1[i]);

//на 2-й четверти
y[i]:=250+round(y0[i]*k0);
z[i]:=250+round(z0[i]*k0);
x1[i]:=round((a[i]*2-1)*5*k0);
Form1.Canvas.Line(y[i]-x1[i],z[i]-x1[i],y[i]+x1[i],z[i]-x1[i]);
Form1.Canvas.Line(y[i]+x1[i],z[i]-x1[i],y[i]+x1[i],z[i]+x1[i]);
Form1.Canvas.Line(y[i]+x1[i],z[i]+x1[i],y[i]-x1[i],z[i]+x1[i]);
Form1.Canvas.Line(y[i]-x1[i],z[i]+x1[i],y[i]-x1[i],z[i]-x1[i]);
x1[i]:=round(5*k0);
Form1.Canvas.Line(y[i]-x1[i],z[i]-x1[i],y[i]+x1[i],z[i]-x1[i]);
Form1.Canvas.Line(y[i]+x1[i],z[i]-x1[i],y[i]+x1[i],z[i]+x1[i]);
Form1.Canvas.Line(y[i]+x1[i],z[i]+x1[i],y[i]-x1[i],z[i]+x1[i]);
Form1.Canvas.Line(y[i]-x1[i],z[i]+x1[i],y[i]-x1[i],z[i]-x1[i]);

//на 3-й четверти
x[i]:=750+round(x0[i]*k0);
y[i]:=250+round(y0[i]*k0);
x1[i]:=round((a[i]*2-1)*5*k0);
Form1.Canvas.Line(y[i]-x1[i],x[i]-x1[i],y[i]+x1[i],x[i]-x1[i]);
Form1.Canvas.Line(y[i]+x1[i],x[i]-x1[i],y[i]+x1[i],x[i]+x1[i]);
Form1.Canvas.Line(y[i]+x1[i],x[i]+x1[i],y[i]-x1[i],x[i]+x1[i]);
Form1.Canvas.Line(y[i]-x1[i],x[i]+x1[i],y[i]-x1[i],x[i]-x1[i]);
x1[i]:=round(5*k0);
Form1.Canvas.Line(y[i]-x1[i],x[i]-x1[i],y[i]+x1[i],x[i]-x1[i]);
Form1.Canvas.Line(y[i]+x1[i],x[i]-x1[i],y[i]+x1[i],x[i]+x1[i]);
Form1.Canvas.Line(y[i]+x1[i],x[i]+x1[i],y[i]-x1[i],x[i]+x1[i]);
Form1.Canvas.Line(y[i]-x1[i],x[i]+x1[i],y[i]-x1[i],x[i]-x1[i]);
form1.canvas.Font.Color:=clwhite;
form1.Canvas.TextOut(y[i],x[i], inttostr(i));
form1.Canvas.TextOut(x[i],z[i], inttostr(i));
form1.Canvas.TextOut(y[i],z[i], inttostr(i));
        form1.canvas.Pen.Color:=clGradientActiveCaption;
        if radmany[i]<>1 then form1.canvas.Arc(
 trunc(750+round(x0[i]*k0-(k0*radmany[i]))),
 trunc(250+round(z0[i]*k0-(k0*radmany[i]))),
 trunc(750+round(x0[i]*k0+(k0*radmany[i]))),
 trunc(250+round(z0[i]*k0+(k0*radmany[i]))),trunc(x0[i]*k0-10),trunc(z0[i]*k0),trunc(x0[i]*k0-10),trunc(z0[i]*k0));

                 if radmany[i]<>1 then form1.canvas.Arc(
          trunc(250+round(y0[i]*k0-(k0*radmany[i]))),
          trunc(250+round(z0[i]*k0-(k0*radmany[i]))),
          trunc(250+round(y0[i]*k0+(k0*radmany[i]))),
          trunc(250+round(z0[i]*k0+(k0*radmany[i]))),trunc(y0[i]*k0-10),trunc(z0[i]*k0),trunc(y0[i]*k0-10),trunc(z0[i]*k0));

                                   if radmany[i]<>1 then form1.canvas.Arc(
          trunc(250+round(y0[i]*k0-(k0*radmany[i]))),
          trunc(750+round(x0[i]*k0-(k0*radmany[i]))),
          trunc(250+round(y0[i]*k0+(k0*radmany[i]))),
          trunc(750+round(x0[i]*k0+(k0*radmany[i]))),trunc(y0[i]*k0-10),trunc(x0[i]*k0),trunc(y0[i]*k0-10),trunc(x0[i]*k0));
                                   if Cwet=1 then form1.Canvas.Pen.Color:=clred else begin if str=2 then form1.Canvas.Pen.Color:=clgreen; if str=1 then form1.Canvas.Pen.Color:=clyellow; end;
end;
end;
end;

procedure Visual3D;
begin
if N<>0 then begin
kmash:=strtofloat(form3.edit2.text)/5;
for ii:=1 to N do begin
radius;
radmany[ii]:=round(rad*kmash);
end;
xmax:=0;
ymax:=0;
for i:=1 to N do begin
xv[i]:=round(cos(pi/180*beta)*cos(pi/180*gamma)*10*strtoint(form3.StringGrid1.cells[1,i])-sin(pi/180*gamma)*cos(pi/180*beta)*10*strtoint(form3.StringGrid1.cells[2,i])+sin(pi/180*beta)*10*strtoint(form3.StringGrid1.cells[3,i]));
yv[i]:=round((sin(pi/180*alpha)*sin(pi/180*beta)*cos(pi/180*gamma)+sin(pi/180*gamma)*cos(pi/180*alpha))*10*strtoint(form3.StringGrid1.cells[1,i])+(cos(pi/180*gamma)*cos(pi/180*alpha)-sin(pi/180*alpha)*sin(pi/180*beta)*sin(pi/180*gamma))*10*strtoint(form3.StringGrid1.cells[2,i])-sin(pi/180*alpha)*cos(pi/180*beta)*10*strtoint(form3.StringGrid1.cells[3,i]));
zv[i]:=round((-cos(pi/180*alpha)*sin(pi/180*beta)*cos(pi/180*gamma)+sin(pi/180*gamma)*sin(pi/180*alpha))*10*strtoint(form3.StringGrid1.cells[1,i])+(cos(pi/180*gamma)*sin(pi/180*alpha)+cos(pi/180*alpha)*sin(pi/180*beta)*sin(pi/180*gamma))*10*strtoint(form3.StringGrid1.cells[2,i])+cos(pi/180*alpha)*cos(pi/180*beta)*10*strtoint(form3.StringGrid1.cells[3,i]));
if xmax<abs(xv[i]+zv[i]*cos(45*pi/180))+radmany[i] then xmax:=round(abs(xv[i]+zv[i]*cos(45*pi/180))+radmany[i]);
if ymax<abs(yv[i]+zv[i]*cos(45*pi/180))+radmany[i] then ymax:=round(abs(yv[i]+zv[i]*cos(45*pi/180))+radmany[i]);
end;
if (xmax>=ymax) then k1:=230/xmax else k1:=230/ymax;
for i:=1 to N do begin
xv[i]:=trunc(k1*(cos(pi/180*beta)*cos(pi/180*gamma)*10*strtoint(form3.StringGrid1.cells[1,i])-sin(pi/180*gamma)*cos(pi/180*beta)*10*strtoint(form3.StringGrid1.cells[2,i])+sin(pi/180*beta)*10*strtoint(form3.StringGrid1.cells[3,i])));
yv[i]:=trunc(k1*((sin(pi/180*alpha)*sin(pi/180*beta)*cos(pi/180*gamma)+sin(pi/180*gamma)*cos(pi/180*alpha))*10*strtoint(form3.StringGrid1.cells[1,i])+(cos(pi/180*gamma)*cos(pi/180*alpha)-sin(pi/180*alpha)*sin(pi/180*beta)*sin(pi/180*gamma))*10*strtoint(form3.StringGrid1.cells[2,i])-sin(pi/180*alpha)*cos(pi/180*beta)*10*strtoint(form3.StringGrid1.cells[3,i])));
zv[i]:=trunc(k1*((-cos(pi/180*alpha)*sin(pi/180*beta)*cos(pi/180*gamma)+sin(pi/180*gamma)*sin(pi/180*alpha))*10*strtoint(form3.StringGrid1.cells[1,i])+(cos(pi/180*gamma)*sin(pi/180*alpha)+cos(pi/180*alpha)*sin(pi/180*beta)*sin(pi/180*gamma))*10*strtoint(form3.StringGrid1.cells[2,i])+cos(pi/180*alpha)*cos(pi/180*beta)*10*strtoint(form3.StringGrid1.cells[3,i])));
form1.canvas.Pen.Color:=clGradientActiveCaption;
         form1.canvas.Arc(
 trunc(750+xv[i]+zv[i]*cos(45*pi/180)-k1*radmany[i]),
 trunc(750-yv[i]-zv[i]*cos(45*pi/180)-k1*radmany[i]),
 trunc(750+xv[i]+zv[i]*cos(45*pi/180)+k1*radmany[i]),
 trunc(750-yv[i]-zv[i]*cos(45*pi/180)+k1*radmany[i]),trunc(xv[i]+zv[i]*cos(45*pi/180)-10),trunc(-yv[i]-zv[i]*cos(45*pi/180)),trunc(xv[i]+zv[i]*cos(45*pi/180)-10),trunc(-yv[i]-zv[i]*cos(45*pi/180)));
           form1.canvas.Pen.Color:=clMoneyGreen;
 form1.canvas.Ellipse(Rect(
 trunc(500+250+xv[i]+zv[i]*cos(45*pi/180)+2-abs((5))),
 trunc(500+250-yv[i]-zv[i]*cos(45*pi/180)+2-abs((5))),
 trunc(500+250+xv[i]+zv[i]*cos(45*pi/180)+2+abs((5))),
 trunc(500+250-yv[i]-zv[i]*cos(45*pi/180)+2+abs((5)))));
     form1.Canvas.TextOut(500+250+round(xv[i]+zv[i]*cos(45*pi/180)),500+250+round(-yv[i]-zv[i]*cos(45*pi/180)), inttostr(i));
end;
end;
end;

procedure Clear3D;
begin
form1.canvas.Pen.Color:=clblack;
form1.canvas.font.Color:=clblack;
if N<>0 then for i:=1 to N do begin
         form1.canvas.Arc(
 trunc(750+xv[i]+zv[i]*cos(45*pi/180)-k1*radmany[i]),
 trunc(750-yv[i]-zv[i]*cos(45*pi/180)-k1*radmany[i]),
 trunc(750+xv[i]+zv[i]*cos(45*pi/180)+k1*radmany[i]),
 trunc(750-yv[i]-zv[i]*cos(45*pi/180)+k1*radmany[i]),trunc(xv[i]+zv[i]*cos(45*pi/180)-10),trunc(-yv[i]-zv[i]*cos(45*pi/180)),trunc(xv[i]+zv[i]*cos(45*pi/180)-10),trunc(-yv[i]-zv[i]*cos(45*pi/180)));
 form1.canvas.Ellipse(Rect(
 trunc(500+250+xv[i]+zv[i]*cos(45*pi/180)+2-abs((5))),
 trunc(500+250-yv[i]-zv[i]*cos(45*pi/180)+2-abs((5))),
 trunc(500+250+xv[i]+zv[i]*cos(45*pi/180)+2+abs((5))),
 trunc(500+250-yv[i]-zv[i]*cos(45*pi/180)+2+abs((5)))));
     form1.Canvas.TextOut(500+250+round(xv[i]+zv[i]*cos(45*pi/180)),500+250+round(-yv[i]-zv[i]*cos(45*pi/180)), inttostr(i));
end;
form1.canvas.font.Color:=clwhite;
N:=0;
for i:=1 to 1000 do begin
rad:=0;
for ii:=0 to 6 do if form3.StringGrid1.cells[ii,i]<>'' then inc (rad);
if form3.StringGrid1.cells[5,i]<>'' then inc (rad);
if rad<>8 then break else begin inc (N); end;
end;
if N=1001 then N:=1000;
if N<>1000 then for i:=N+1 to 1000 do begin
for ii:=0 to 10 do form3.StringGrid1.cells[ii,i]:='';
end;
if strtoint(form3.edit1.text)>N then form3.edit1.text:=inttostr(N);
end;

procedure TForm2.Button1Click(Sender: TObject);
begin
form1.show;
end;

procedure TForm2.BitBtn4Click(Sender: TObject);
begin
testing;
if test=0 then begin
clear3d;
alpha:=alpha+strtoint(form3.edit3.text);
visual3d;
end;
end;

procedure TForm2.BitBtn5Click(Sender: TObject);
begin
testing;
if test=0 then begin
clear3d;
gamma:=gamma+strtoint(form3.edit3.text);
visual3d;
end;
end;

procedure TForm2.BitBtn6Click(Sender: TObject);
begin
testing;
if test=0 then begin
clear3d;
gamma:=gamma-strtoint(form3.edit3.text);
visual3d;
end;
end;

procedure TForm2.BitBtn7Click(Sender: TObject);
begin
testing;
if test=0 then begin
clear;
clear3D;
inc (N);
if N=1001 then N:=1000;
form3.edit1.text:=inttostr(N);
      form3.StringGrid1.cells[0,N]:=inttostr(N);
      //form1.StringGrid2.cells[0,i]:=inttostr(i);
      if N=1 then form3.StringGrid1.cells[1,N]:='0' else form3.StringGrid1.cells[1,N]:=form3.StringGrid1.cells[1,N-1];
      if N=1 then form3.StringGrid1.cells[2,N]:='0' else form3.StringGrid1.cells[2,N]:=form3.StringGrid1.cells[2,N-1];
      if N=1 then form3.StringGrid1.cells[3,N]:='0' else form3.StringGrid1.cells[3,N]:=form3.StringGrid1.cells[3,N-1];
      if N=1 then form3.StringGrid1.cells[4,N]:='1' else form3.StringGrid1.cells[4,N]:=form3.StringGrid1.cells[4,N-1];
      if N=1 then begin
      if ((form3.StringGrid1.cells[6,N]='')) and (form3.StringGrid1.cells[4,N]='1') then form3.StringGrid1.cells[6,N]:='H';
      if (form3.StringGrid1.cells[6,N]='') and (form3.StringGrid1.cells[4,N]='2') then form3.StringGrid1.cells[6,N]:='Li';
      if (form3.StringGrid1.cells[6,N]='') and (form3.StringGrid1.cells[4,N]='3') then form3.StringGrid1.cells[6,N]:='Na';
      if (form3.StringGrid1.cells[6,N]='') and (form3.StringGrid1.cells[4,N]='4') then form3.StringGrid1.cells[6,N]:='Ga';
      if (form3.StringGrid1.cells[6,N]='') and (form3.StringGrid1.cells[4,N]='5') then form3.StringGrid1.cells[6,N]:='Au';
      end else begin form3.StringGrid1.cells[6,N]:=form3.StringGrid1.cells[6,N-1]; end;
      if N=1 then form3.StringGrid1.cells[5,N]:='0' else form3.StringGrid1.cells[5,N]:=form3.StringGrid1.cells[5,N-1];
stroy;
visual3d;
end;
end;

procedure TForm2.BitBtn9Click(Sender: TObject);
begin
testing;
if test=0 then begin
clear;
clear3D;
stroy;
visual3D;
end;
end;

procedure TForm2.BitBtn2Click(Sender: TObject);
begin
testing;
if test=0 then begin
clear3d;
beta:=beta-strtoint(form3.edit3.text);
visual3d;
end;
end;

procedure TForm2.BitBtn1Click(Sender: TObject);
begin
testing;
if test=0 then begin
clear3d;
beta:=beta+strtoint(form3.edit3.text);
visual3d;
end;
end;

procedure TForm2.BitBtn14Click(Sender: TObject);
begin
testing;
if test=0 then begin
clear;
clear3d;
      if N>0 then begin
      for i:=1 to N do begin
      if (form3.StringGrid1.cells[9,i]<>'') and (i<>strtoint(form3.edit1.text)) and (form3.StringGrid1.cells[9,strtoint(form3.edit1.text)]=form3.StringGrid1.cells[9,i]) then form3.StringGrid1.cells[1,i]:=inttostr(strtoint(form3.StringGrid1.cells[1,i])-1);
      end;
      form3.StringGrid1.cells[1,strtoint(form3.edit1.text)]:=inttostr(strtoint(form3.StringGrid1.cells[1,strtoint(form3.edit1.text)])-1);
      stroy;
      visual3D;
      end;
end;
end;

procedure TForm2.BitBtn15Click(Sender: TObject);
begin
testing;
if test=0 then begin
clear;
clear3d;
      if N>0 then begin
      for i:=1 to N do begin
      if (form3.StringGrid1.cells[9,i]<>'') and (i<>strtoint(form3.edit1.text)) and (form3.StringGrid1.cells[9,strtoint(form3.edit1.text)]=form3.StringGrid1.cells[9,i]) then form3.StringGrid1.cells[2,i]:=inttostr(strtoint(form3.StringGrid1.cells[2,i])-1);
      end;
      form3.StringGrid1.cells[2,strtoint(form3.edit1.text)]:=inttostr(strtoint(form3.StringGrid1.cells[2,strtoint(form3.edit1.text)])-1);
      stroy;
      visual3D;
      end;
end;
end;

procedure TForm2.BitBtn16Click(Sender: TObject);
begin
testing;
if test=0 then begin
clear;
clear3d;
      if N>0 then begin
      for i:=1 to N do begin
      if (form3.StringGrid1.cells[9,i]<>'') and (i<>strtoint(form3.edit1.text)) and (form3.StringGrid1.cells[9,strtoint(form3.edit1.text)]=form3.StringGrid1.cells[9,i]) then form3.StringGrid1.cells[3,i]:=inttostr(strtoint(form3.StringGrid1.cells[3,i])-1);
      end;
      form3.StringGrid1.cells[3,strtoint(form3.edit1.text)]:=inttostr(strtoint(form3.StringGrid1.cells[3,strtoint(form3.edit1.text)])-1);
      stroy;
      visual3D;
      end;
end;
end;

procedure TForm2.BitBtn13Click(Sender: TObject);
begin
testing;
if test=0 then begin
clear;
clear3d;
      if N>0 then begin
      for i:=1 to N do begin
      if (form3.StringGrid1.cells[9,i]<>'') and (i<>strtoint(form3.edit1.text)) and (form3.StringGrid1.cells[9,strtoint(form3.edit1.text)]=form3.StringGrid1.cells[9,i]) then form3.StringGrid1.cells[3,i]:=inttostr(strtoint(form3.StringGrid1.cells[3,i])+1);
      end;
      form3.StringGrid1.cells[3,strtoint(form3.edit1.text)]:=inttostr(strtoint(form3.StringGrid1.cells[3,strtoint(form3.edit1.text)])+1);
      stroy;
      visual3D;
      end;
end;
end;

procedure TForm2.BitBtn11Click(Sender: TObject);
begin
testing;
if test=0 then begin
clear;
clear3d;
if N>0 then begin
for i:=1 to N do begin
if (form3.StringGrid1.cells[9,i]<>'') and (i<>strtoint(form3.edit1.text)) and (form3.StringGrid1.cells[9,strtoint(form3.edit1.text)]=form3.StringGrid1.cells[9,i]) then form3.StringGrid1.cells[1,i]:=inttostr(strtoint(form3.StringGrid1.cells[1,i])+1);
end;
form3.StringGrid1.cells[1,strtoint(form3.edit1.text)]:=inttostr(strtoint(form3.StringGrid1.cells[1,strtoint(form3.edit1.text)])+1);
stroy;
visual3D;
end;
end;
end;

procedure TForm2.BitBtn10Click(Sender: TObject);
begin
for ii:=0 to 10 do
for i:=1 to 1001 do
form3.StringGrid1.cells[0,1]:='';
clear;
clear3D;
stroy;
visual3D;
form2.panel1.color:=clred;
form2.panel1.caption:='Нет';
end;

procedure TForm2.BitBtn12Click(Sender: TObject);
begin
testing;
if test=0 then begin
clear;
clear3d;
if N>0 then begin
for i:=1 to N do begin
if (form3.StringGrid1.cells[9,i]<>'') and (i<>strtoint(form3.edit1.text)) and (form3.StringGrid1.cells[9,strtoint(form3.edit1.text)]=form3.StringGrid1.cells[9,i]) then form3.StringGrid1.cells[2,i]:=inttostr(strtoint(form3.StringGrid1.cells[2,i])+1);
end;
form3.StringGrid1.cells[2,strtoint(form3.edit1.text)]:=inttostr(strtoint(form3.StringGrid1.cells[2,strtoint(form3.edit1.text)])+1);
stroy;
visual3D;
end;
end;
end;

procedure TForm2.BitBtn3Click(Sender: TObject);
begin
testing;
if test=0 then begin
clear3d;
alpha:=alpha-strtoint(form3.edit3.text);
visual3d;
end;
end;

procedure TForm2.Button2Click(Sender: TObject);
begin
Form3.Show;
end;

procedure TForm2.FormCreate(Sender: TObject);
begin
x0[i]:=0;
y0[i]:=0;
z0[i]:=0;
a[i]:=1;
end;

initialization
  {$I unit2.lrs}

end.

