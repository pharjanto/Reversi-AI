unit Unit1;

interface
uses
  math,Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, Menus,unit3,stack, ToolWin, ComCtrls, Buttons;
const orde:byte=3;
hashsize=200000;
const
uppe:integer=1;lowe=20;
//dt:array[1..8] of shortint=(1,-1,8,-8,9,-9,-7,7);
type
//	history:array[0..7,0..7] of shortint;
	pint=^integer;
  tthrid=class(tthread)
   x,y:integer;
   constructor create(x1,y1:integer);
   procedure execute;override;
   procedure terminated(sender:tobject);
  end;
  pxy=^txy;
  txy=packed record
    x,y:shortint;
  end;
  tarr=array[0..7] of byte;
  tanu=array[1..8] of boolean;
  tfile =record
    data:tdata;
    time:byte;
    timeputih,timehitam:cardinal;
    undo:stacktype;
    com,giliran:byte;
  end;
  topening=record
    keyb,keyw:longint;
    movex,movey:byte;
  end;
  tdatabase=packed record
  	  num:byte;
     result:shortint;
     list:array[1..60] of byte;
     unused,flag:byte;
  end;
  pmoveorder=^tmoveorder;
  tmoveorder=record
    x,y:byte;
    nilai:smallint;
//    next:pmoveorder;
  end;
  torder=record
    data:array[1..25] of tmoveorder;
//    pos:byte;
  end;
  tjum=record
  	hitam,putih:integer;
  end;
  tbill8=array[0..6561] of tjum;
  tbill7=array[0..2187] of tjum;
  tbill6=array[0..729] of tjum;
  tbill5=array[0..243] of tjum;
  tbill4=array[0..81] of tjum;
   ptable=^ttable;
   ttable=record
        key:cardinal;
     //   x,y:byte;
//     	  level:integer;
        level,ma,mb:byte;
        upper,lower:integer;
//        level:byte;
        left,right:ptable;
  end;
  ptable2=^ttable2;
   ttable2=record
        key:cardinal;
     //   x,y:byte;
     	  nilai:integer;
//			nilai:ptable2;
        left,right:ptable2;
  end;
{  tatable=record
    tbl:array[1..hash] of ttable;
    jum:integer;
  end;}
  topen=array[1..1500] of topening;
  TForm1 = class(TForm)
    MainMenu1: TMainMenu;
    Game1: TMenuItem;
    New1: TMenuItem;
    Exit1: TMenuItem;
    About1: TMenuItem;
    Level1: TMenuItem;
    Easy1: TMenuItem;
    Normal1: TMenuItem;
    Hard1: TMenuItem;
    Undo1: TMenuItem;
    AsBlack1: TMenuItem;
    AsWhite1: TMenuItem;
    VeryHard1: TMenuItem;
    VeryEasy1: TMenuItem;
    RedoMove1: TMenuItem;
    N1: TMenuItem;
    N2: TMenuItem;
    Show1: TMenuItem;
    Save1: TMenuItem;
    Load1: TMenuItem;
    N3: TMenuItem;
    OpenDialog1: TOpenDialog;
    SaveDialog1: TSaveDialog;
    Two: TMenuItem;
    UseOpeningBook1: TMenuItem;
    SwitchSide1: TMenuItem;
    StatusBar1: TStatusBar;
    Label6: TLabel;
    Label7: TLabel;
    Timer1: TMenuItem;
    Notimer1: TMenuItem;
    N5: TMenuItem;
    N10: TMenuItem;
    N15: TMenuItem;
    N30: TMenuItem;
    N1hr: TMenuItem;
    Timer2: TTimer;
    Label1: TLabel;
    N2min: TMenuItem;
    ya: TCheckBox;
    Label8: TLabel;
    InvertDisc1: TMenuItem;
    N12Moves1: TMenuItem;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    ToolBar1: TToolBar;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    BitBtn5: TBitBtn;
    BitBtn6: TBitBtn;
    Panel1: TPanel;
    Label2: TLabel;
    Label4: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    Shape1: TShape;
    Shape2: TShape;
    ToolBar2: TToolBar;
    BitBtn4: TBitBtn;
    BitBtn8: TBitBtn;
    BitBtn9: TBitBtn;
    BitBtn7: TBitBtn;
    Edit1: TEdit;
    Panel3: TPanel;
    Image1: TImage;
    Button1: TButton;
    Label12: TLabel;
    procedure FormPaint(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Exit1Click(Sender: TObject);
    procedure Easy1Click(Sender: TObject);
    procedure Normal1Click(Sender: TObject);
    procedure Hard1Click(Sender: TObject);
    procedure About1Click(Sender: TObject);
    procedure Undo1Click(Sender: TObject);
    procedure AsBlack1Click(Sender: TObject);
    procedure AsWhite1Click(Sender: TObject);
    procedure FormMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure VeryHard1Click(Sender: TObject);
    procedure VeryEasy1Click(Sender: TObject);
    procedure RedoMove1Click(Sender: TObject);
{    procedure Small1Click(Sender: TObject);
    procedure Medium1Click(Sender: TObject);
    procedure Large1Click(Sender: TObject);}
    procedure Show1Click(Sender: TObject);
    procedure Save1Click(Sender: TObject);
    procedure Load1Click(Sender: TObject);
    procedure TwoClick(Sender: TObject);

    procedure Timer1Timer(Sender: TObject);


    procedure UseOpeningBook1Click(Sender: TObject);
    procedure SwitchSide1Click(Sender: TObject);
    procedure N5Click(Sender: TObject);
    procedure N10Click(Sender: TObject);
    procedure N15Click(Sender: TObject);
    procedure N30Click(Sender: TObject);
    procedure N1hrClick(Sender: TObject);
    procedure Timer2Timer(Sender: TObject);
    procedure Notimer1Click(Sender: TObject);
    procedure N2minClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure InvertDisc1Click(Sender: TObject);
    procedure N12Moves1Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure Button1Click(Sender: TObject);

  private
    { Private declarations }
  public
    procedure redraw;
    Procedure showpossiblemove(p:byte);
    procedure gambargaris;
    Procedure gambar(data2:tdata;c:byte);
    procedure show_environment(g:integer;amax,bmax:byte);
    { Public declarations }
  end;
const wputih:tcolor= $00EFEFEF;
 backg:tcolor=$00b49C46;
 whitam:tcolor= $00090909;
type tkey=packed array[0..7,0..7] of longword;
pkey=^tkey;
type
   tlist=array[1..8] of txy;
   plist=^tlist;
//	tmatrix2=array[0..7,0..7] of byte;external;
type tpola=record
	avg:integer;
   jum:word;
end;
var
npc,totnode,cutoff:integer;
bisa,probcut:boolean;
bill8:tbill8;
bill7:tbill7;
bill6:tbill6;
bill5:tbill5;
bill4:tbill4;
g,gh:tbitmap;
terbalik:boolean;
//l5:byte;
tiga:array[0..8] of integer;
//tpatt,tpatt2:array[1..19683] of boolean;
//database,database2:tdatabase;
fdatabase:file of tdatabase;
edge,edgep,edgeh:array[0..6561] of shortint;
corner3x3_1:array[1..2,0..19683] of tpola;
corner3x3_2:array[1..2,0..19683] of tpola;
corner3x3_3:array[1..2,0..19683] of tpola;
corner3x3_4:array[1..2,0..19683] of tpola;
corner3x3_5:array[1..2,0..19683] of tpola;
diag4:array[0..4,1..2,0..81] of tpola;
diag8:array[0..4,1..2,0..6561] of tpola;
horiz2_1:array[1..2,0..6561] of tpola;
horiz2_2:array[1..2,0..6561] of tpola;
horiz2_3:array[1..2,0..6561] of tpola;
horiz2_4:array[1..2,0..6561] of tpola;
horiz2_5:array[1..2,0..6561] of tpola;
  timeputih,timehitam,lasttp,lastth,lasttimep,lasttimeh:cardinal;
  key:array[0..7,0..7] of word;
  keyb,keyw:tkey;
  Form1: TForm1;
  opening:record
    list:topen;
    jumlah:word;
  end;
  timer:integer;
  data3:pmatrix;
  notimer,isgo:boolean;
  jum,pos,abc,abc2,ref:longint;
  table:array[0..hashsize] of ptable;
  table2:array[0..50000] of ptable2;
// table:ptable;
  mov5:boolean;
  jumt:integer;
  mlist:record
   list:array[1..60] of txy;
   pos:byte;
  end;
  time,lx,ly:byte;
  kalah,proses,usob,adaob:boolean;
  long,lastref:integer;
  samenode,notused,ttt,posi,tottime:longint;
  thrid:tthrid;

  list,list2:tlist;
  pl:plist;
  data:tdata;
  undo:stacktype;
  showmove,awal:boolean;
  fname:string;
  anuanu:tanu;
  f:file;
  fopening:file of topening;
//  fdatabase:file;
  level,com,la:byte;
  giliran:byte;
  fstat:file;
  jumta:integer;
const size:integer=36;
atas=1;
kiri=1;
implementation

{$R *.DFM}
{$G+}
Procedure putar(var data:tdata;x,y:byte);
var a:byte;
begin
 for a:=1 to 8 do
   if  (y+list[a].y>=0 ) and (x+list[a].x >=0)and (x+list[a].x <=7) and (y+list[a].y <=7) and (data.papan[y+list[a].y,x+list[a].x]=0)  then
     data.papan[y+list[a].y,x+list[a].x]:=4;
end;

Procedure putar2(data:pmatrix;x,x2,y2:integer);stdcall;
label a1,a2,a3,a4,a5,a6,a7,a8,exit;
asm
   push esi
   mov esi,data
a1:
   mov eax,x
   sub eax,9
//   mov cl,byte ptr [esi+eax]
   cmp byte ptr [esi+eax],0
   jne a2
   cmp x2,0
   je a2
   cmp y2,0
   je a4
   mov byte ptr [esi+eax],4h
a2:
   mov eax,x
   sub eax,8
//   mov cl,byte ptr [esi+eax]
   cmp byte ptr [esi+eax],0
   jne a3
   cmp y2,0
   je a3
   mov byte ptr [esi+eax],4h
a3:
   mov eax,x
   sub eax,7
//   mov cl,byte ptr [esi+eax]
   cmp byte ptr [esi+eax],0
   jne a4
   cmp x2,7
   je a4
   cmp y2,0
   je a4
   mov byte ptr [esi+eax],4h
a4:
   mov eax,x
   dec eax
//   mov cl,byte ptr [esi+eax]
   cmp byte ptr [esi+eax],0
   jne a5
   cmp x2,0
   je a5
   mov byte ptr [esi+eax],4h
a5:
   mov eax,x
   inc eax
//   mov cl,byte ptr [esi+eax]
   cmp byte ptr [esi+eax],0
   jne a6
   cmp x2,7
   je a6
   mov byte ptr [esi+eax],4h
a6:
   mov eax,x
   add eax,7
//   mov cl,byte ptr [esi+eax]
   cmp byte ptr [esi+eax],0
   jne a7
   cmp x2,0
   je a7
   cmp y2,7
   je exit
   mov byte ptr [esi+eax],4h
a7:
   mov eax,x
   add eax,8
//   mov cl,byte ptr [esi+eax]
   cmp byte ptr [esi+eax],0
   jne a8
   cmp y2,7
   je a8
   mov byte ptr [esi+eax],4h
a8:
   mov eax,x
   add eax,9
//   mov cl,byte ptr [esi+eax]
   cmp byte ptr [esi+eax],0
   jne exit
   cmp x2,7
   je exit
   cmp y2,7
   je exit
   mov byte ptr [esi+eax],4h
exit:
   pop esi
end;
//procedure test(data:pmatrix;a:integer;x,y,giliran:integer;var angka);stdcall;external;
procedure QuickSort2(var A: torder;  Hi: Integer);

procedure Sort(l, r: Integer);
var
  i, j, x: integer;
  temp:tmoveorder;
begin
  i := l; j := r; x := a.data[(l+r) shr 1].nilai;
  repeat
    while a.data[i].nilai < x do i := i + 1;
    while x < a.data[j].nilai do j := j - 1;
    if i <= j then
    begin
      temp := a.data[i]; a.data[i] := a.data[j]; a.data[j] := temp;
      i := i + 1; j := j - 1;
    end;
  until i > j;
  if l < j then Sort(l, j);
  if i < r then Sort(i, r);
end;
begin {QuickSort};
  Sort(1,Hi);
end;

{function searchtable(l,r:longint;key:cardinal):longint;
var a:longint;
begin
 if (l>r) then searchtable:=-1 else begin
   a:=(l+r) div 2;
   if table[a].key=key then searchtable:=a else
   if table[a].key<key then searchtable:=searchtable(a+1,r,key) else
    searchtable:=searchtable(l,a-1,key)
 end;
end;}
{procedure QuickSort3(var A: tatable; Lo, Hi: Integer);

procedure Sort(l, r: Integer);
var
  i, j, x: cardinal;
  temp:ttable;
begin
  i := l; j := r; x := a[(l+r) DIV 2].key;
  repeat
    while a[i].key < x do i := i + 1;
    while x < a[j].key do j := j - 1;
    if i <= j then
    begin
      temp := a[i]; a[i] := a[j]; a[j] := temp;
      i := i + 1; j := j - 1;
    end;
  until i > j;
  if l < j then Sort(l, j);
  if i < r then Sort(i, r);
end;
begin ;
  Sort(Lo,Hi);
end;}

Procedure writetime;
var st1,st2,st3:string;
begin
 st1:=inttostr(timeputih div 3600);
 if strtoint(st1)<10 then st1:='0'+st1;
 st2:=inttostr((timeputih mod 3600 )div 60);
 if strtoint(st2)<10 then st2:='0'+st2;
 st3:=inttostr(timeputih mod 60);
 if strtoint(st3)<10 then st3:='0'+st3;
 with form1 do begin
  statusbar1.panels[5].text:=st1+':'+st2+':'+st3;

  st1:=inttostr(timehitam div 3600);
 if strtoint(st1)<10 then st1:='0'+st1;
 st2:=inttostr((timehitam mod 3600 )div 60);
 if strtoint(st2)<10 then st2:='0'+st2;
 st3:=inttostr(timehitam mod 60);
 if strtoint(st3)<10 then st3:='0'+st3;
 statusbar1.panels[6].text:=st1+':'+st2+':'+st3;
 end;
end;
Procedure updatebiji(var data:tdata);
var a,b:byte;
hitam,putih:byte;
begin
  hitam:=0;putih:=0;
  for a:=0 to 7 do
  for b:=0 to 7 do
    if data.papan[a,b]=1 then inc(hitam) else
    if data.papan[a,b]=2 then inc(putih);
    data.bl:=hitam;data.wh:=putih;
end;
procedure move3(var data:tdata;var sukses:boolean;x,y:integer;giliran:byte);
var c,a,b:integer;
temp2:array[1..8] of boolean;
ada:boolean;
t:tmatrix;
//temp:tdata;
begin
{$R-}
sukses:=false;
ada:=false;
fillchar(t,sizeof(t),0);
fillchar(temp2,8,false);
  if (data.papan[y,x]=4) and (x in [0..7]) and (y in [0..7]) then begin
     for c:=1 to 8 do begin
        a:=x+list[c].x;
        b:=y+list[c].y;
        while (a<=7) and (b<=7) and (a>=0) and (b>=0) and (data.papan[b,a]=3-giliran)  do begin
         a:=a+list[c].x;
         b:=b+list[c].y;
        end;
        if (a<=7) and (b<=7) and (a>=0) and (b>=0) and (data.papan[y+list[c].y,x+list[c].x]=3-giliran) and (data.papan[b,a]=giliran)  then begin
          temp2[c]:=true;
          ada:=true;
        end;
     end;
     if ada then begin
      for c:=1 to 8 do
       if temp2[c] then begin
         a:=x+list[c].x;
         b:=y+list[c].y;
         while (a<=7) and (b<=7) and (a>=0) and (b>=0) and (data.papan[b,a]=3-giliran)do begin
           if giliran=1 then begin
             inc(data.bl);
//             inc(data.nilai,keyb[a,b]);
             dec(data.wh);
           end else begin
             inc(data.wh);
             dec(data.bl);
           end;
         data.papan[b,a]:=giliran;
         a:=a+list[c].x;
         b:=b+list[c].y;
         end;
          // temp2[c]:=true;
     end;
     end;
     data.papan[y,x]:=giliran;
          putar(data,x,y);
          sukses:=true;
      if sukses then begin
        if giliran=1 then begin
         inc(data.bl);
         end else begin
           inc(data.wh);
         end;
      end;
     end;
//     move3:=data;
end;

function move88(data:pmatrix;x,x2,y2,giliran:longword;var bla:byte;var whi:byte):byte;stdcall;
label sama,cek,a01,a0,a3,a4,a5,a6,a7,a8,a9,a10,a11,aexit,exit,proses1,kiri2,kanan2,noadd,proses2;
label cek2,cek3,cek4,cek5,cek6,cek7,cek8;
label sama2,sama3,sama4,sama5,sama6,sama7,sama8;
label proses3,proses4,proses5,proses6,proses7,proses8;
label proses11,proses22,proses33,proses44,proses55,proses66,proses77,proses88;
label b1,b2,b3,b4,b5,b6,b7,b8;
label c1,c2,c3,c4,c5,c6,c7,c8;
label d1,d2,err;
var gil,gil2,temp,ada:byte;
xx:longword;
x1,y1:longword;
begin
asm
	push esi
   push ebx
   mov ada,0h
   mov @result,0h
   cmp giliran,1h
	je a0
   mov gil,1h
   mov gil2,2h
//   mov eax,whi
//   inc byte ptr [eax]
   jmp a01
a0:
   mov gil,2h
   mov gil2,1h
//   mov eax,bla
//   inc byte ptr [eax]
a01:
   mov esi,data
   mov eax,x
//   mov dh,4h
//   cmp dh,byte ptr[esi+eax]
//   jne err
//   jmp a3
//err:
//	mov @result,0h
//	jmp aexit

//   mov dh,0h
//   cmp dh,byte ptr [esi+eax]
//   je a3
//   jmp aexit
//   mov ecx,1h
a3:
	mov temp,0
	mov eax,x
	mov xx,eax
   mov eax,x2
   mov x1,eax
   mov eax,y2
   mov y1,eax

	cmp x1,0
   je a4
   cmp y1,0
   je a4
   dec y1
   dec x1
	sub xx,9
	mov eax,xx
   mov dh,byte ptr [esi+eax]
proses1:
	inc temp
   mov eax,xx
   mov dl,byte ptr [esi+eax]
   cmp dl,gil
   jne cek
//kiriatas2:
	cmp x1,0
   je a4
   cmp y1,0
   je a4
   dec y1
   dec x1
	sub xx,9
	jmp proses1
cek:
   cmp dl,gil2
   je sama
   jmp a4
sama:
// mov dl,dh
   cmp dh,gil
   jne a4
   mov eax,x
	mov xx,eax
   mov cl,temp
   dec cl
   mov @result,1h
   mov ada,1h
   sub xx,9
   mov ch,gil2
   mov eax,bla
   mov ebx,whi
   cmp ch,1
   je b1
   sub byte ptr [eax],cl
   add byte ptr [ebx],cl
   jmp c1
b1:
	add byte ptr [eax],cl
   sub byte ptr [ebx],cl
c1:
proses11:

	mov ch,gil2
   mov eax,xx
   mov byte ptr [esi+eax],ch
	sub xx,9
   dec cl
   cmp cl,0
   je a4
	jmp proses11
a4:
   mov eax,x
	mov xx,eax
   mov eax,x2
   mov x1,eax

	cmp x1,7//kanan
   je a5
   inc x1
	inc xx
	mov eax,xx
   mov dh,byte ptr [esi+eax]
   mov temp,0
proses2:
   inc temp
   mov eax,xx
   mov dl,byte ptr [esi+eax]
   cmp dl,gil
   jne cek2
//kanan:
	cmp x1,7
   je a5
   inc x1
	inc xx
	jmp proses2
cek2:
   cmp dl,gil2
   je sama2
   jmp a5
sama2:
// mov dl,dh
   cmp dh,gil
   jne a5
   mov @result,1h
   mov ada,1h
   mov eax,x
	mov xx,eax
   mov cl,temp
   dec cl
   inc xx
   mov eax,bla
   mov ebx,whi
   mov ch,gil2
   cmp ch,1
   je b2
   sub byte ptr [eax],cl
   add byte ptr [ebx],cl
   jmp c2
b2:
	add byte ptr [eax],cl
   sub byte ptr [ebx],cl
c2:
//   jmp exit
proses22:

   mov esi,data
   mov eax,xx
   mov byte ptr [esi+eax],ch
	inc xx
   dec cl
   cmp cl,0
   je a5
	jmp proses22
a5:
   mov eax,x
	mov xx,eax
   mov eax,x2
   mov x1,eax

	cmp x1,0//kiri
   je a6
   dec x1
	dec xx
	mov eax,xx
   mov dh,byte ptr [esi+eax]
   mov temp,0
proses3:
	inc temp
   mov eax,xx
   mov dl,byte ptr [esi+eax]
   cmp dl,gil
   jne cek3
	cmp x1,0//kiri
   je a6
   dec x1
	dec xx
	jmp proses3
cek3:
   cmp dl,gil2
   je sama3
   jmp a6
sama3:
// mov dl,dh
   cmp dh,gil
   jne a6
   mov @result,1h
   mov ada,1h
   mov eax,x
	mov xx,eax
   mov cl,temp
   dec cl
   dec xx
   mov eax,bla
   mov ebx,whi
	mov ch,gil2
   cmp ch,1
   je b3
   sub byte ptr [eax],cl
   add byte ptr [ebx],cl
   jmp c3
b3:
	add byte ptr [eax],cl
   sub byte ptr [ebx],cl
c3:
proses33:

   mov eax,xx
   mov byte ptr [esi+eax],ch
	dec xx
   dec cl
   cmp cl,0
   je a6
	jmp proses33

a6:
	mov eax,x
	mov xx,eax
   mov eax,y2
   mov y1,eax

	cmp y1,0//atas
   je a7
   dec y1
	sub xx,8
	mov eax,xx
   mov dh,byte ptr [esi+eax]
   mov temp,0
proses4:
	inc temp
   mov eax,xx
   mov dl,byte ptr [esi+eax]
   cmp dl,gil
   jne cek4
	cmp y1,0//atas
   je a7
   dec y1
	sub xx,8
	jmp proses4
cek4:
   cmp dl,gil2
   je sama4
   jmp a7
sama4:
// mov dl,dh
   cmp dh,gil
   jne a7
   mov @result,1h
   mov ada,1h
   mov eax,x
	mov xx,eax
   mov cl,temp
   dec cl
   sub xx,8
 	mov eax,bla
   mov ebx,whi
	mov ch,gil2
   cmp ch,1
   je b4
   sub byte ptr [eax],cl
   add byte ptr [ebx],cl
   jmp c4
b4:
	add byte ptr [eax],cl
   sub byte ptr [ebx],cl
c4:

proses44:
   mov eax,xx
   mov byte ptr [esi+eax],ch
	sub xx,8
   dec cl
   cmp cl,0
   je a7
	jmp proses44

a7:
	mov eax,x
	mov xx,eax
   mov eax,y2
   cmp eax,7
   je a8
   mov y1,eax

//	cmp y1,7//bawah
//   je a8
   inc y1
	add xx,8
	mov eax,xx
   mov dh,byte ptr [esi+eax]
   mov temp,0
proses5:
	inc temp
   mov eax,xx
   mov dl,byte ptr [esi+eax]
   cmp dl,gil
   jne cek5
	cmp y1,7//bawah
   je a8
   inc y1
	add xx,8
	jmp proses5
cek5:
   cmp dl,gil2
   je sama5
   jmp a8
sama5:
// mov dl,dh
   cmp dh,gil
   jne a8
   mov @result,1h
   mov ada,1h
   mov eax,x
	mov xx,eax
   mov cl,temp
   dec cl
   add xx,8
 	mov eax,bla
   mov ebx,whi
	mov ch,gil2
   cmp ch,1
   je b5
   sub byte ptr [eax],cl
   add byte ptr [ebx],cl
   jmp c5
b5:
	add byte ptr [eax],cl
   sub byte ptr [ebx],cl
c5:

proses55:

   mov eax,xx
   mov byte ptr [esi+eax],ch
	add xx,8
   dec cl
   cmp cl,0
   je a8
	jmp proses55


a8:
	mov eax,x
	mov xx,eax
   mov eax,x2
   mov x1,eax
   mov eax,y2
   mov y1,eax

	cmp x1,7
   je a9
   cmp y1,0
   je a9
   dec y1
   inc x1
	sub xx,7
	mov eax,xx
   mov dh,byte ptr [esi+eax]
   mov temp,0
proses6:
   inc temp
   mov eax,xx
   mov dl,byte ptr [esi+eax]
   cmp dl,gil
   jne cek6
//kananatas2:
	cmp x1,7
   je a9
   cmp y1,0
   je a9
   dec y1
   inc x1
	sub xx,7
	jmp proses6
cek6:
   cmp dl,gil2
   je sama6
   jmp a9
sama6:
// mov dl,dh
   cmp dh,gil
   jne a9
   mov @result,1h
   mov ada,1h
   mov eax,x
	mov xx,eax
   mov cl,temp
   sub xx,7
   dec cl
  	mov eax,bla
   mov ebx,whi
	mov ch,gil2
   cmp ch,1
   je b6
   sub byte ptr [eax],cl
   add byte ptr [ebx],cl
   jmp c6
b6:
	add byte ptr [eax],cl
   sub byte ptr [ebx],cl
c6:

proses66:

   mov eax,xx
   mov byte ptr [esi+eax],ch
	sub xx,7
   dec cl
   cmp cl,0
   je a9
	jmp proses66


a9:
	mov eax,x
	mov xx,eax
   mov eax,x2
   mov x1,eax
   mov eax,y2
   mov y1,eax

	cmp x1,7
   je a10
   cmp y1,7
   je a10
   inc y1
   inc x1
	add xx,9
	mov eax,xx
   mov dh,byte ptr [esi+eax]
   mov temp,0
proses7:
   inc temp
   mov eax,xx
   mov dl,byte ptr [esi+eax]
   cmp dl,gil
   jne cek7
//kananbawah2:
	cmp x1,7
   je a10
   cmp y1,7
   je a10
   inc y1
   inc x1
	add xx,9
	jmp proses7
cek7:
   cmp dl,gil2
   je sama7
   jmp a10
sama7:
// mov dl,dh
   cmp dh,gil
   jne a10
   mov ada,1h
   mov @result,1h
   mov eax,x
	mov xx,eax
   mov cl,temp
   add xx,9
proses77:
	mov ch,gil2
   cmp ch,1
   je b7
   mov eax,bla
   mov ebx,whi
   dec byte ptr [eax]
   inc byte ptr [ebx]
   jmp c7
b7:
	mov eax,bla
   mov ebx,whi
	inc byte ptr [eax]
   dec byte ptr [ebx]
c7:

   mov eax,xx
   mov byte ptr [esi+eax],ch
	add xx,9
   dec cl
   cmp cl,1
   je a10
	jmp proses77
a10:

	mov eax,x
	mov xx,eax
   mov eax,x2
   mov x1,eax
   mov eax,y2
   mov y1,eax

	cmp x1,0
   je a11
   cmp y1,7
   je a11
   inc y1
   dec x1
	add xx,7
	mov eax,xx
   mov dh,byte ptr [esi+eax]
   mov temp,0
proses8:
   inc temp
   mov eax,xx
   mov dl,byte ptr [esi+eax]
   cmp dl,gil
   jne cek8
//kiribawah2:
	cmp x1,0
   je a11
   cmp y1,7
   je a11
   inc y1
   dec x1
	add xx,7
	jmp proses8
cek8:
   cmp dl,gil2
   je sama8
   jmp a11
sama8:
   mov dl,dh
   cmp dl,gil
   jne a11
   mov ada,1h
   mov @result,1h
   mov eax,x
	mov xx,eax
   mov cl,temp
   add xx,7
proses88:
	mov ch,gil2
   cmp ch,1
   je b8
   mov eax,bla
   mov ebx,whi
   dec byte ptr [eax]
   inc byte ptr [ebx]
   jmp c8
b8:
	mov eax,bla
   mov ebx,whi
	inc byte ptr [eax]
   dec byte ptr [ebx]
c8:
   mov eax,xx
   mov byte ptr [esi+eax],ch
	add xx,7
   dec cl
   cmp cl,1
   je a11
	jmp proses88


a11:
	cmp ada,0h
   je aexit
   cmp giliran,1h
   je d1
   mov eax,whi
   inc byte ptr [eax]
   jmp d2
d1:
   mov eax,bla
   inc byte ptr [eax]
d2:
	mov eax,x
   mov dh,gil2
   mov byte ptr [esi+eax],dh
aexit:
	pop ebx
 	pop esi

exit:
end;
end;



constructor tthrid.create;
begin
  freeonterminate:=true;
  x:=x1;
  y:=y1;
  onterminate:=terminated;
  inherited create(false);
end;

Function poin3(x:byte;var data:tdata):integer;
begin
 if  ((x=9) and (data.papan[0,0]in[0,4])) or  ((x=49) and (data.papan[7,0]in[0,4])) or  ((x=14) and (data.papan[0,7]in[0,4])) or((x=54)and (data.papan[7,7]in[0,4])) then
   poin3:=-70 else
{if (x=0) or (x=7) or (x=56) or (x=63)  then
    poin3:=110
 else}
 poin3:=0;
end;

Procedure move2(data:tdata;var sukses:boolean;x,y,giliran:byte;direct:boolean);
var c,a,b:shortint;
begin
sukses:=false;
if (data.papan[y,x]=4) {and (x in [0..7]) and (y in [0..7]) }then begin
for c:=1 to 8 do begin
        a:=x+list[c].x;
        b:=y+list[c].y;
        while (a<=7) and (a>=0) and (b<=7)  and (b>=0)and  (data.papan[b,a]=3-giliran) do begin
         inc(a,list[c].x);
         inc(b,list[c].y);
        end;
        if (a<=7) and (b<=7) and (a>=0) and (b>=0) and  (data.papan[y+list[c].y,x+list[c].x]=3-giliran) and (data.papan[b,a]=giliran)then begin
          sukses:=true;
          if direct then begin
            exit;
          end;
        end;
      end;
      end;
{      if sukses then inc(data.jum);}
end;
function movebill(data:tarr;x,giliran:byte):boolean;
var a:shortint;
begin
   		movebill:=false;
     if data[x]=0 then begin
        a:=x+1;
        while (a<=7) and (data[a]=3-giliran) do begin
         inc(a);
        end;
        if (a<=7) and  (data[x+1]=3-giliran) and (data[a]=giliran)then begin
          movebill:=true;
          exit;
        end;
        a:=x-1;
        while (a>=0) and (data[a]=3-giliran) do begin
         dec(a);
        end;
        if (a>=0) and  (data[x-1]=3-giliran) and (data[a]=giliran)then begin
          movebill:=true;
        end;
     end;
end;

procedure initbillmobility(level:byte;data:tarr;h:word);
var a,n,m:integer;

begin
 n:=3;m:=2;
 if level=8 then begin
 	for a:=0 to 7 do begin
   	if movebill(data,a,2) then inc(bill8[h].putih,n) else
      if movebill(data,a,1) then inc(bill8[h].hitam,n);
      if (a>1) and (data[a]=0) and (data[a-1]=1) then inc(bill8[h].putih,m) else
      if (a>1) and (data[a]=0) and (data[a-1]=2) then inc(bill8[h].hitam,m);
      if (a<6) and (data[a]=0) and (data[a+1]=1) then inc(bill8[h].putih,m) else
      if (a<6) and (data[a]=0) and (data[a+1]=2) then inc(bill8[h].hitam,m);
   end;
 end else begin
 	if level=7 then begin
      for a:=0 to 6 do begin
   		if movebill(data,a,2) then inc(bill7[h].putih,n) else
      	if movebill(data,a,1) then inc(bill7[h].hitam,n);
         if (a>1) and (data[a]=0) and (data[a-1]=1) then inc(bill7[h].putih,m) else
	      if (a>1) and (data[a]=0) and (data[a-1]=2) then inc(bill7[h].hitam,m);
   	   if (a<5) and (data[a]=0) and (data[a+1]=1) then inc(bill7[h].putih,m) else
      	if (a<5) and (data[a]=0) and (data[a+1]=2) then inc(bill7[h].hitam,m);
	   end;
   end else
   if level=6 then begin
      for a:=0 to 5 do begin
   		if movebill(data,a,2) then inc(bill6[h].putih,n) else
      	if movebill(data,a,1) then inc(bill6[h].hitam,n);
         if (a>1) and (data[a]=0) and (data[a-1]=1) then inc(bill6[h].putih,m) else
      	if (a>1) and (data[a]=0) and (data[a-1]=2) then inc(bill6[h].hitam,m);
	      if (a<4) and (data[a]=0) and (data[a+1]=1) then inc(bill6[h].putih,m) else
	      if (a<4) and (data[a]=0) and (data[a+1]=2) then inc(bill6[h].hitam,m);
	   end;
   end else
   if level=5 then begin
      for a:=0 to 4 do begin
   		if movebill(data,a,2) then inc(bill5[h].putih,n) else
      	if movebill(data,a,1) then inc(bill5[h].hitam,n);
         if (a>1) and (data[a]=0) and (data[a-1]=1) then inc(bill5[h].putih,m) else
	      if (a>1) and (data[a]=0) and (data[a-1]=2) then inc(bill5[h].hitam,m);
   	   if (a<3) and (data[a]=0) and (data[a+1]=1) then inc(bill5[h].putih,m) else
      	if (a<3) and (data[a]=0) and (data[a+1]=2) then inc(bill5[h].hitam,m);
      end;
   end else
   if level=4 then begin
      for a:=0 to 3 do begin
   		if movebill(data,a,2) then inc(bill4[h].putih,n) else
      	if movebill(data,a,1) then inc(bill4[h].hitam,n);
         if (a>1) and (data[a]=0) and (data[a-1]=1) then inc(bill4[h].putih,m) else
	      if (a>1) and (data[a]=0) and (data[a-1]=2) then inc(bill4[h].hitam,m);
   	   if (a<2) and (data[a]=0) and (data[a+1]=1) then inc(bill4[h].putih,m) else
      	if (a<2) and (data[a]=0) and (data[a+1]=2) then inc(bill4[h].hitam,m);
      end;
   end;
 	data[level]:=0;
 	initbillmobility(level+1,data,h);
   data[level]:=1;
   initbillmobility(level+1,data,h+1*tiga[level]);
   data[level]:=2;
   initbillmobility(level+1,data,h+2*tiga[level]);
 end;
end;


function move8(data:pmatrix;x,x2,y2:longword;gil2:byte):byte;stdcall;
label sama,cek,a01,a0,a3,a4,a5,a6,a7,a8,a9,a10,a11,aexit,exit,proses1,kiri2,kanan2,noadd,proses2;
label cek2,cek3,cek4,cek5,cek6,cek7,cek8;
label sama2,sama3,sama4,sama5,sama6,sama7,sama8;
label proses3,proses4,proses5,proses6,proses7,proses8;
var gil:byte;
xx:longword;
x1,y1:longword;
asm
	push esi

   cmp gil2,1h
	je a0
   mov gil,1h
   jmp a01
a0:
   mov gil,2h
a01:
   mov esi,data
a3:
	mov eax,x
	mov xx,eax
   mov eax,x2
   mov x1,eax
   mov eax,y2
   mov y1,eax

	cmp x1,0
   je a4
   cmp y1,0
   je a4
   dec y1
   dec x1
	sub xx,9
	mov eax,xx
   mov dh,byte ptr [esi+eax]
proses1:

   mov eax,xx
   mov dl,byte ptr [esi+eax]
   cmp dl,gil
   jne cek
//kiriatas2:
	cmp x1,0
   je a4
   cmp y1,0
   je a4
   dec y1
   dec x1
	sub xx,9
	jmp proses1
cek:
   cmp dl,gil2
   je sama
   jmp a4
sama:
//   mov dl,dh
   cmp dh,gil
   jne a4
   pop esi
   mov @result,1h
   jmp exit
a4:
   mov eax,x
	mov xx,eax
   mov eax,x2
   mov x1,eax

	cmp x1,7//kanan
   je a5
   inc x1
	inc xx
	mov eax,xx
   mov dh,byte ptr [esi+eax]
proses2:

   mov eax,xx
   mov dl,byte ptr [esi+eax]
   cmp dl,gil
   jne cek2
//kanan:
	cmp x1,7
   je a5
   inc x1
	inc xx
	jmp proses2
cek2:
   cmp dl,gil2
   je sama2
   jmp a5
sama2:
// mov dl,dh
   cmp dh,gil
   jne a5
   pop esi
   mov @result,1h
   jmp exit
a5:
   mov eax,x
	mov xx,eax
   mov eax,x2
   mov x1,eax

	cmp x1,0//kiri
   je a6
   dec x1
	dec xx
	mov eax,xx
   mov dh,byte ptr [esi+eax]
proses3:
   mov eax,xx
   mov dl,byte ptr [esi+eax]
   cmp dl,gil
   jne cek3
	cmp x1,0//kiri
   je a6
   dec x1
	dec xx
	jmp proses3
cek3:
   cmp dl,gil2
   je sama3
   jmp a6
sama3:
// mov dl,dh
   cmp dh,gil
   jne a6
   pop esi
   mov @result,1h
   jmp exit
a6:
	mov eax,x
	mov xx,eax
   mov eax,x2
   mov x1,eax
   mov eax,y2
   mov y1,eax

	cmp y1,0//atas
   je a7
   dec y1
	sub xx,8
	mov eax,xx
   mov dh,byte ptr [esi+eax]
proses4:
   mov eax,xx
   mov dl,byte ptr [esi+eax]
   cmp dl,gil
   jne cek4
	cmp y1,0//atas
   je a7
   dec y1
	sub xx,8
	jmp proses4
cek4:
   cmp dl,gil2
   je sama4
   jmp a7
sama4:
// mov dl,dh
   cmp dh,gil
   jne a7
   pop esi
   mov @result,1h
   jmp exit
a7:
	mov eax,x
	mov xx,eax
   mov eax,y2
   mov y1,eax

	cmp y1,7//bawah
   je a8
   inc y1
	add xx,8
	mov eax,xx
   mov dh,byte ptr [esi+eax]
proses5:
   mov eax,xx
   mov dl,byte ptr [esi+eax]
   cmp dl,gil
   jne cek5
	cmp y1,7//bawah
   je a8
   inc y1
	add xx,8
	jmp proses5
cek5:
   cmp dl,gil2
   je sama5
   jmp a8
sama5:
// mov dl,dh
   cmp dh,gil
   jne a8
   pop esi
   mov @result,1h
   jmp exit
a8:
	mov eax,x
	mov xx,eax
   mov eax,x2
   mov x1,eax
   mov eax,y2
   mov y1,eax

	cmp x1,7
   je a9
   cmp y1,0
   je a9
   dec y1
   inc x1
	sub xx,7
	mov eax,xx
   mov dh,byte ptr [esi+eax]
proses6:

   mov eax,xx
   mov dl,byte ptr [esi+eax]
   cmp dl,gil
   jne cek6
//kananatas2:
	cmp x1,7
   je a9
   cmp y1,0
   je a9
   dec y1
   inc x1
	sub xx,7
	jmp proses6
cek6:
   cmp dl,gil2
   je sama6
   jmp a9
sama6:
// mov dl,dh
   cmp dh,gil
   jne a9
   pop esi
   mov @result,1h
   jmp exit
a9:
	mov eax,x
	mov xx,eax
   mov eax,x2
   mov x1,eax
   mov eax,y2
   mov y1,eax

	cmp x1,7
   je a10
   cmp y1,7
   je a10
   inc y1
   inc x1
	add xx,9
	mov eax,xx
   mov dh,byte ptr [esi+eax]
proses7:

   mov eax,xx
   mov dl,byte ptr [esi+eax]
   cmp dl,gil
   jne cek7
//kananbawah2:
	cmp x1,7
   je a10
   cmp y1,7
   je a10
   inc y1
   inc x1
	add xx,9
	jmp proses7
cek7:
   cmp dl,gil2
   je sama7
   jmp a10
sama7:
// mov dl,dh
   cmp dh,gil
   jne a10
   pop esi
   mov @result,1h
   jmp exit
a10:

	mov eax,x
	mov xx,eax
   mov eax,x2
   mov x1,eax
   mov eax,y2
   mov y1,eax

	cmp x1,0
   je a11
   cmp y1,7
   je a11
   inc y1
   dec x1
	add xx,7
	mov eax,xx
   mov dh,byte ptr [esi+eax]
proses8:

   mov eax,xx
   mov dl,byte ptr [esi+eax]
   cmp dl,gil
   jne cek8
//kiribawah2:
	cmp x1,0
   je a11
   cmp y1,7
   je a11
   inc y1
   dec x1
	add xx,7
	jmp proses8
cek8:
   cmp dl,gil2
   je sama8
   jmp a11
sama8:
// mov dl,dh
   cmp dh,gil
   jne a11
   pop esi
   mov @result,1h
   jmp exit

a11:
aexit:
 	pop esi
	mov @result,0h
exit:
end;





function kali(a,b:integer):integer;
begin
  if b=0 then kali:=0 else
  if b=1 then kali:=a else begin
  	kali:=b+b;
  end;
end;
function score(data:tdata;gil:byte;ya:boolean):integer;
var a,b,hitam,putih,atas,bawah,kiri,kanan:integer;
atas2,bawah2,kiri2,kanan2:integer;
//bl,wh:boolean;
nn,n3:byte;
a2,temp:integer;
data2:array[0..7,0..7] of integer;
pola:integer;

begin
 hitam:=0;
 putih:=hitam;
 pola:=0;
// n:=data.bl+data.wh;
 //atas:=hitam;kiri:=hitam;bawah:=hitam;kanan:=hitam;
// atas2:=hitam;kiri2:=hitam;bawah2:=hitam;kanan2:=hitam;

if data.papan[0,0]=1 then inc(hitam,75) else
if data.papan[0,0]=2 then inc(putih,75) else begin
	if (data.papan[1,1]=1) then	dec(hitam,60) else
	if (data.papan[1,1]=2) then	dec(putih,60);
   if data.papan[0,1]=1 then dec(hitam,3) else
	if data.papan[0,1]=2 then dec(putih,3);
   if data.papan[1,0]=1 then dec(hitam,3) else
	if data.papan[1,0]=2 then dec(putih,3);

end;
if data.papan[7,0]=1 then inc(hitam,75) else
if data.papan[7,0]=2 then inc(putih,75) else begin
	if (data.papan[6,1]=1)  then	dec(hitam,60) else
	if (data.papan[6,1]=2)  then	dec(putih,60);
   if data.papan[7,1]=1 then dec(hitam,3) else
	if data.papan[7,1]=2 then dec(putih,3);
	if data.papan[6,0]=1 then dec(hitam,3) else
	if data.papan[6,0]=2 then dec(putih,3);

end;
if data.papan[0,7]=1 then inc(hitam,75) else
if data.papan[0,7]=2 then inc(putih,75) else begin
  if (data.papan[1,6]=1)  then   dec(hitam,60) else
  if (data.papan[1,6]=2)  then   dec(putih,60);
  if data.papan[0,6]=1 then dec(hitam,3) else
  if data.papan[0,6]=2 then dec(putih,3);
  if data.papan[1,7]=1 then dec(hitam,3) else
  if data.papan[1,7]=2 then dec(putih,3);

end;
if data.papan[7,7]=1 then inc(hitam,75) else
if data.papan[7,7]=2 then inc(putih,75) else begin
	if (data.papan[6,6]=1) then dec(hitam,60) else
	if (data.papan[6,6]=2) then dec(putih,60);
   if data.papan[7,6]=1 then dec(hitam,3) else
	if data.papan[7,6]=2 then dec(putih,3);
	if data.papan[6,7]=1 then dec(hitam,3) else
	if data.papan[6,7]=2 then dec(putih,3);

end;
//n:=data.bl+data.wh;
for a:=0 to 7 do
 for b:=0 to 7 do begin
  nn:=data.papan[a,b];
  if nn=4 then data2[a,b]:=0 else
  data2[a,b]:=nn;
 end;// if (data.bl+data.wh<=56) and ya then begin
  if data.bl+data.wh>=56 then begin
  end else
  if data.bl+data.wh>=52 then begin
			  temp:=1*data2[0,0]+3*data2[0,1]+9*data2[0,2]+27*data2[1,0]+
           81*data2[1,1]+243*data2[1,2]+729*data2[2,0]+2187*data2[2,1]+
			  6561*data2[2,2];
           if temp<>0 then pola:=pola+corner3x3_5[gil,temp].avg;
           temp:=1*data2[0,7]+3*data2[0,6]+9*data2[0,5]+27*data2[1,7]+
           81*data2[1,6]+243*data2[1,5]+729*data2[2,7]+2187*data2[2,6]+
			  6561*data2[2,5];
           if temp<>0 then pola:=pola+corner3x3_5[gil,temp].avg;
           temp:=1*data2[7,0]+3*data2[7,1]+9*data2[7,2]+27*data2[6,0]+
           81*data2[6,1]+243*data2[6,2]+729*data2[5,0]+2187*data2[5,1]+
			  6561*data2[5,2];
           if temp<>0 then pola:=pola+corner3x3_5[gil,temp].avg;
           temp:=1*data2[7,7]+3*data2[7,6]+9*data2[7,5]+27*data2[6,7]+
           81*data2[6,6]+243*data2[6,5]+729*data2[5,7]+2187*data2[5,6]+
			  6561*data2[5,5];
           if temp<>0 then pola:=pola+corner3x3_5[gil,temp].avg;

           if temp<>0 then pola:=pola+horiz2_5[gil,temp].avg;
           temp:=1*data2[6,0]+3*data2[6,1]+9*data2[6,2]+27*data2[6,3]+
           81*data2[6,4]+243*data2[6,5]+729*data2[6,6]+2187*data2[6,7];
           if temp<>0 then pola:=pola+horiz2_5[gil,temp].avg;
           temp:=data2[0,1]+3*data2[1,1]+9*data2[2,1]+27*data2[3,1]+
           81*data2[4,1]+243*data2[5,1]+729*data2[6,1]+2187*data2[7,1];
           if temp<>0 then pola:=pola+horiz2_5[gil,temp].avg;
           temp:=1*data2[0,6]+3*data2[1,6]+9*data2[2,6]+27*data2[3,6]+
           81*data2[4,6]+243*data2[5,6]+729*data2[6,6]+2187*data2[7,6];
           if temp<>0 then pola:=pola+horiz2_5[gil,temp].avg;
   end else
   if data.bl+data.wh>=48 then begin
	        temp:=1*data2[0,0]+3*data2[0,1]+9*data2[0,2]+27*data2[1,0]+
           81*data2[1,1]+243*data2[1,2]+729*data2[2,0]+2187*data2[2,1]+
			  6561*data2[2,2];
           if temp<>0 then pola:=pola+corner3x3_4[gil,temp].avg;
           temp:=1*data2[0,7]+3*data2[0,6]+9*data2[0,5]+27*data2[1,7]+
           81*data2[1,6]+243*data2[1,5]+729*data2[2,7]+2187*data2[2,6]+
			  6561*data2[2,5];
           if temp<>0 then pola:=pola+corner3x3_4[gil,temp].avg;
           temp:=1*data2[7,0]+3*data2[7,1]+9*data2[7,2]+27*data2[6,0]+
           81*data2[6,1]+243*data2[6,2]+729*data2[5,0]+2187*data2[5,1]+
			  6561*data2[5,2];
           if temp<>0 then pola:=pola+corner3x3_4[gil,temp].avg;
           temp:=1*data2[7,7]+3*data2[7,6]+9*data2[7,5]+27*data2[6,7]+
           81*data2[6,6]+243*data2[6,5]+729*data2[5,7]+2187*data2[5,6]+
			  6561*data2[5,5];
           if temp<>0 then pola:=pola+corner3x3_4[gil,temp].avg;

		  temp:=1*data2[1,0]+3*data2[1,1]+9*data2[1,2]+27*data2[1,3]+
           81*data2[1,4]+243*data2[1,5]+729*data2[1,6]+2187*data2[1,7];
           if temp<>0 then pola:=pola+horiz2_4[gil,temp].avg;
           temp:=1*data2[6,0]+3*data2[6,1]+9*data2[6,2]+27*data2[6,3]+
           81*data2[6,4]+243*data2[6,5]+729*data2[6,6]+2187*data2[6,7];
           if temp<>0 then pola:=pola+horiz2_4[gil,temp].avg;
           temp:=1*data2[0,1]+3*data2[1,1]+9*data2[2,1]+27*data2[3,1]+
           81*data2[4,1]+243*data2[5,1]+729*data2[6,1]+2187*data2[7,1];
           if temp<>0 then pola:=pola+horiz2_4[gil,temp].avg;
           temp:=1*data2[0,6]+3*data2[1,6]+9*data2[2,6]+27*data2[3,6]+
           81*data2[4,6]+243*data2[5,6]+729*data2[6,6]+2187*data2[7,6];
           if temp<>0 then pola:=pola+horiz2_4[gil,temp].avg;
   end else
   if data.bl+data.wh>=40 then begin
        temp:=1*data2[0,0]+3*data2[0,1]+9*data2[0,2]+27*data2[1,0]+
           81*data2[1,1]+243*data2[1,2]+729*data2[2,0]+2187*data2[2,1]+
			  6561*data2[2,2];
           if temp<>0 then pola:=pola+corner3x3_3[gil,temp].avg;
           temp:=1*data2[0,7]+3*data2[0,6]+9*data2[0,5]+27*data2[1,7]+
           81*data2[1,6]+243*data2[1,5]+729*data2[2,7]+2187*data2[2,6]+
			  6561*data2[2,5];
           if temp<>0 then pola:=pola+corner3x3_3[gil,temp].avg;
           temp:=1*data2[7,0]+3*data2[7,1]+9*data2[7,2]+27*data2[6,0]+
           81*data2[6,1]+243*data2[6,2]+729*data2[5,0]+2187*data2[5,1]+
			  6561*data2[5,2];
           if temp<>0 then pola:=pola+corner3x3_3[gil,temp].avg;
           temp:=1*data2[7,7]+3*data2[7,6]+9*data2[7,5]+27*data2[6,7]+
           81*data2[6,6]+243*data2[6,5]+729*data2[5,7]+2187*data2[5,6]+
			  6561*data2[5,5];
           if temp<>0 then pola:=pola+corner3x3_3[gil,temp].avg;

		  temp:=1*data2[1,0]+3*data2[1,1]+9*data2[1,2]+27*data2[1,3]+
           81*data2[1,4]+243*data2[1,5]+729*data2[1,6]+2187*data2[1,7];
           if temp<>0 then pola:=pola+horiz2_3[gil,temp].avg;
           temp:=1*data2[6,0]+3*data2[6,1]+9*data2[6,2]+27*data2[6,3]+
           81*data2[6,4]+243*data2[6,5]+729*data2[6,6]+2187*data2[6,7];
           if temp<>0 then pola:=pola+horiz2_3[gil,temp].avg;
           temp:=1*data2[0,1]+3*data2[1,1]+9*data2[2,1]+27*data2[3,1]+
           81*data2[4,1]+243*data2[5,1]+729*data2[6,1]+2187*data2[7,1];
           if temp<>0 then pola:=pola+horiz2_3[gil,temp].avg;
           temp:=1*data2[0,6]+3*data2[1,6]+9*data2[2,6]+27*data2[3,6]+
           81*data2[4,6]+243*data2[5,6]+729*data2[6,6]+2187*data2[7,6];
           if temp<>0 then pola:=pola+horiz2_3[gil,temp].avg;
   end else
   if data.bl+data.wh>=32 then begin
           temp:=1*data2[0,0]+3*data2[0,1]+9*data2[0,2]+27*data2[1,0]+
           81*data2[1,1]+243*data2[1,2]+729*data2[2,0]+2187*data2[2,1]+
			  6561*data2[2,2];
           if temp<>0 then pola:=pola+corner3x3_2[gil,temp].avg;
           temp:=1*data2[0,7]+3*data2[0,6]+9*data2[0,5]+27*data2[1,7]+
           81*data2[1,6]+243*data2[1,5]+729*data2[2,7]+2187*data2[2,6]+
			  6561*data2[2,5];
           if temp<>0 then pola:=pola+corner3x3_2[gil,temp].avg;
           temp:=1*data2[7,0]+3*data2[7,1]+9*data2[7,2]+27*data2[6,0]+
           81*data2[6,1]+243*data2[6,2]+729*data2[5,0]+2187*data2[5,1]+
			  6561*data2[5,2];
           if temp<>0 then pola:=pola+corner3x3_2[gil,temp].avg;
           temp:=1*data2[7,7]+3*data2[7,6]+9*data2[7,5]+27*data2[6,7]+
           81*data2[6,6]+243*data2[6,5]+729*data2[5,7]+2187*data2[5,6]+
			  6561*data2[5,5];
           if temp<>0 then pola:=pola+corner3x3_2[gil,temp].avg;

			  temp:=1*data2[1,0]+3*data2[1,1]+9*data2[1,2]+27*data2[1,3]+
           81*data2[1,4]+243*data2[1,5]+729*data2[1,6]+2187*data2[1,7];
           if temp<>0 then pola:=pola+horiz2_2[gil,temp].avg;
           temp:=1*data2[6,0]+3*data2[6,1]+9*data2[6,2]+27*data2[6,3]+
           81*data2[6,4]+243*data2[6,5]+729*data2[6,6]+2187*data2[6,7];
           if temp<>0 then pola:=pola+horiz2_2[gil,temp].avg;
           temp:=1*data2[0,1]+3*data2[1,1]+9*data2[2,1]+27*data2[3,1]+
           81*data2[4,1]+243*data2[5,1]+729*data2[6,1]+2187*data2[7,1];
           if temp<>0 then pola:=pola+horiz2_2[gil,temp].avg;
           temp:=1*data2[0,6]+3*data2[1,6]+9*data2[2,6]+27*data2[3,6]+
           81*data2[4,6]+243*data2[5,6]+729*data2[6,6]+2187*data2[7,6];
           if temp<>0 then pola:=pola+horiz2_2[gil,temp].avg;
   end else
   if data.bl+data.wh>=24 then begin
           temp:=1*data2[0,0]+3*data2[0,1]+9*data2[0,2]+27*data2[1,0]+
           81*data2[1,1]+243*data2[1,2]+729*data2[2,0]+2187*data2[2,1]+
			  6561*data2[2,2];
           if temp<>0 then pola:=pola+corner3x3_1[gil,temp].avg;
           temp:=1*data2[0,7]+3*data2[0,6]+9*data2[0,5]+27*data2[1,7]+
           81*data2[1,6]+243*data2[1,5]+729*data2[2,7]+2187*data2[2,6]+
			  6561*data2[2,5];
           if temp<>0 then pola:=pola+corner3x3_1[gil,temp].avg;
           temp:=1*data2[7,0]+3*data2[7,1]+9*data2[7,2]+27*data2[6,0]+
           81*data2[6,1]+243*data2[6,2]+729*data2[5,0]+2187*data2[5,1]+
			  6561*data2[5,2];
           if temp<>0 then pola:=pola+corner3x3_1[gil,temp].avg;
           temp:=1*data2[7,7]+3*data2[7,6]+9*data2[7,5]+27*data2[6,7]+
           81*data2[6,6]+243*data2[6,5]+729*data2[5,7]+2187*data2[5,6]+
			  6561*data2[5,5];
           if temp<>0 then pola:=pola+corner3x3_1[gil,temp].avg;

			  temp:=1*data2[1,0]+3*data2[1,1]+9*data2[1,2]+27*data2[1,3]+
           81*data2[1,4]+243*data2[1,5]+729*data2[1,6]+2187*data2[1,7];
           if temp<>0 then
           pola:=pola+horiz2_1[gil,temp].avg;
           temp:=1*data2[6,0]+3*data2[6,1]+9*data2[6,2]+27*data2[6,3]+
           81*data2[6,4]+243*data2[6,5]+729*data2[6,6]+2187*data2[6,7];
           if temp<>0 then
           pola:=pola+horiz2_1[gil,temp].avg;
           temp:=1*data2[0,1]+3*data2[1,1]+9*data2[2,1]+27*data2[3,1]+
           81*data2[4,1]+243*data2[5,1]+729*data2[6,1]+2187*data2[7,1];
           if temp<>0 then
           pola:=pola+horiz2_1[gil,temp].avg;
           temp:=1*data2[0,6]+3*data2[1,6]+9*data2[2,6]+27*data2[3,6]+
           81*data2[4,6]+243*data2[5,6]+729*data2[6,6]+2187*data2[7,6];
           if temp<>0 then pola:=pola+horiz2_1[gil,temp].avg;
   end;

   temp:=data2[0,0]+3*data2[0,1]+9*data2[0,2]+27*data2[0,3]+81*data2[0,4]+243*data2[0,5]+729*data2[0,6]+2187*data2[0,7];
   hitam:=hitam+bill8[temp].hitam;
   putih:=putih+bill8[temp].putih;
   atas:=temp;
   atas2:=data2[0,7]+3*data2[0,6]+9*data2[0,5]+27*data2[0,4]+81*data2[0,3]+243*data2[0,2]+729*data2[0,1]+2187*data2[0,0];
   temp:=data2[1,0]+3*data2[1,1]+9*data2[1,2]+27*data2[1,3]+81*data2[1,4]+243*data2[1,5]+729*data2[1,6]+2187*data2[1,7];
   hitam:=hitam+bill8[temp].hitam;
   putih:=putih+bill8[temp].putih;
   temp:=data2[2,0]+3*data2[2,1]+9*data2[2,2]+27*data2[2,3]+81*data2[2,4]+243*data2[2,5]+729*data2[2,6]+2187*data2[2,7];
   hitam:=hitam+bill8[temp].hitam;
   putih:=putih+bill8[temp].putih;
   temp:=data2[3,0]+3*data2[3,1]+9*data2[3,2]+27*data2[3,3]+81*data2[3,4]+243*data2[3,5]+729*data2[3,6]+2187*data2[3,7];
   hitam:=hitam+bill8[temp].hitam;
   putih:=putih+bill8[temp].putih;
   temp:=data2[4,0]+3*data2[4,1]+9*data2[4,2]+27*data2[4,3]+81*data2[4,4]+243*data2[4,5]+729*data2[4,6]+2187*data2[4,7];
   hitam:=hitam+bill8[temp].hitam;
   putih:=putih+bill8[temp].putih;
   temp:=data2[5,0]+3*data2[5,1]+9*data2[5,2]+27*data2[5,3]+81*data2[5,4]+243*data2[5,5]+729*data2[5,6]+2187*data2[5,7];
   hitam:=hitam+bill8[temp].hitam;
   putih:=putih+bill8[temp].putih;
   temp:=data2[6,0]+3*data2[6,1]+9*data2[6,2]+27*data2[6,3]+81*data2[6,4]+243*data2[6,5]+729*data2[6,6]+2187*data2[6,7];
   hitam:=hitam+bill8[temp].hitam;
   putih:=putih+bill8[temp].putih;
   temp:=data2[7,0]+3*data2[7,1]+9*data2[7,2]+27*data2[7,3]+81*data2[7,4]+243*data2[7,5]+729*data2[7,6]+2187*data2[7,7];
   hitam:=hitam+bill8[temp].hitam;
   putih:=putih+bill8[temp].putih;
   bawah:=temp;
   bawah2:=data2[7,7]+3*data2[7,6]+9*data2[7,5]+27*data2[7,4]+81*data2[7,3]+243*data2[7,2]+729*data2[7,1]+2187*data2[7,0];
   temp:=data2[0,0]+3*data2[1,0]+9*data2[2,0]+27*data2[3,0]+81*data2[4,0]+243*data2[5,0]+729*data2[6,0]+2187*data2[7,0];
   hitam:=hitam+bill8[temp].hitam;
   putih:=putih+bill8[temp].putih;
   kiri:=temp;
   kiri2:=data2[7,0]+3*data2[6,0]+9*data2[5,0]+27*data2[4,0]+81*data2[3,0]+243*data2[2,0]+729*data2[1,0]+2187*data2[0,0];
   temp:=data2[0,1]+3*data2[1,1]+9*data2[2,1]+27*data2[3,1]+81*data2[4,1]+243*data2[5,1]+729*data2[6,1]+2187*data2[7,1];
   hitam:=hitam+bill8[temp].hitam;
   putih:=putih+bill8[temp].putih;
   temp:=data2[0,2]+3*data2[1,2]+9*data2[2,2]+27*data2[3,2]+81*data2[4,2]+243*data2[5,2]+729*data2[6,2]+2187*data2[7,2];
   hitam:=hitam+bill8[temp].hitam;
   putih:=putih+bill8[temp].putih;
   temp:=data2[0,3]+3*data2[1,3]+9*data2[2,3]+27*data2[3,3]+81*data2[4,3]+243*data2[5,3]+729*data2[6,3]+2187*data2[7,3];
   hitam:=hitam+bill8[temp].hitam;
   putih:=putih+bill8[temp].putih;
   temp:=data2[0,4]+3*data2[1,4]+9*data2[2,4]+27*data2[3,4]+81*data2[4,4]+243*data2[5,4]+729*data2[6,4]+2187*data2[7,4];
   hitam:=hitam+bill8[temp].hitam;
   putih:=putih+bill8[temp].putih;
   temp:=data2[0,5]+3*data2[1,5]+9*data2[2,5]+27*data2[3,5]+81*data2[4,5]+243*data2[5,5]+729*data2[6,5]+2187*data2[7,5];
   hitam:=hitam+bill8[temp].hitam;
   putih:=putih+bill8[temp].putih;
   temp:=data2[0,6]+3*data2[1,6]+9*data2[2,6]+27*data2[3,6]+81*data2[4,6]+243*data2[5,6]+729*data2[6,6]+2187*data2[7,6];
   hitam:=hitam+bill8[temp].hitam;
   putih:=putih+bill8[temp].putih;
   temp:=data2[0,7]+3*data2[1,7]+9*data2[2,7]+27*data2[3,7]+81*data2[4,7]+243*data2[5,7]+729*data2[6,7]+2187*data2[7,7];
   hitam:=hitam+bill8[temp].hitam;
   putih:=putih+bill8[temp].putih;
   kanan:=temp;
   kanan2:=data2[7,7]+3*data2[6,7]+9*data2[5,7]+27*data2[4,7]+81*data2[3,7]+243*data2[2,7]+729*data2[1,7]+2187*data2[0,7];
   temp:=data2[0,0]+3*data2[1,1]+9*data2[2,2]+27*data2[3,3]+81*data2[4,4]+243*data2[5,5]+729*data2[6,6]+2187*data2[7,7];
//   if (n>=36) and (n<56) and (temp<>0) then
//   	inc(pola,diag8[(n-36) div 4,gil,temp].avg);

   hitam:=hitam+bill8[temp].hitam;
   putih:=putih+bill8[temp].putih;
   temp:=data2[0,7]+3*data2[1,6]+9*data2[2,5]+27*data2[3,4]+81*data2[4,3]+243*data2[5,2]+729*data2[6,1]+2187*data2[7,0];
//    if (n>=36) and (n<56) and (temp<>0) then
//   	inc(pola,diag8[(n-36) div 4,gil,temp].avg);

   hitam:=hitam+bill8[temp].hitam;
   putih:=putih+bill8[temp].putih;

   temp:=data2[1,0]+3*data2[2,1]+9*data2[3,2]+27*data2[4,3]+81*data2[5,4]+243*data2[6,5]+729*data2[7,6];
   hitam:=hitam+bill7[temp].hitam;
   putih:=putih+bill7[temp].putih;
   temp:=data2[0,1]+3*data2[1,2]+9*data2[2,3]+27*data2[3,4]+81*data2[4,5]+243*data2[5,6]+729*data2[6,7];
   hitam:=hitam+bill7[temp].hitam;
   putih:=putih+bill7[temp].putih;
	temp:=data2[6,0]+3*data2[5,1]+9*data2[4,2]+27*data2[3,3]+81*data2[2,4]+243*data2[1,5]+729*data2[0,6];
   hitam:=hitam+bill7[temp].hitam;
   putih:=putih+bill7[temp].putih;
   temp:=data2[7,1]+3*data2[6,2]+9*data2[5,3]+27*data2[4,4]+81*data2[3,5]+243*data2[2,6]+729*data2[1,7];
   hitam:=hitam+bill7[temp].hitam;
   putih:=putih+bill7[temp].putih;

   temp:=data2[2,0]+3*data2[3,1]+9*data2[4,2]+27*data2[5,3]+81*data2[6,4]+243*data2[7,5];
   hitam:=hitam+bill6[temp].hitam;
   putih:=putih+bill6[temp].putih;
   temp:=data2[0,2]+3*data2[1,3]+9*data2[2,4]+27*data2[3,5]+81*data2[4,6]+243*data2[5,7];
   hitam:=hitam+bill6[temp].hitam;
   putih:=putih+bill6[temp].putih;
   temp:=data2[5,0]+3*data2[4,1]+9*data2[3,2]+27*data2[2,3]+81*data2[1,4]+243*data2[0,5];
   hitam:=hitam+bill6[temp].hitam;
   putih:=putih+bill6[temp].putih;
   temp:=data2[7,2]+3*data2[6,3]+9*data2[5,4]+27*data2[4,5]+81*data2[3,6]+243*data2[2,7];
   hitam:=hitam+bill6[temp].hitam;
   putih:=putih+bill6[temp].putih;

   temp:=data2[3,0]+3*data2[4,1]+9*data2[5,2]+data2[6,3]*27+data2[7,4]*81;
   hitam:=hitam+bill5[temp].hitam;
   putih:=putih+bill5[temp].putih;
   temp:=data2[0,3]+3*data2[1,4]+9*data2[2,5]+27*data2[3,6]+81*data2[4,7];
   hitam:=hitam+bill5[temp].hitam;
   putih:=putih+bill5[temp].putih;
   temp:=data2[4,0]+3*data2[3,1]+9*data2[2,2]+27*data2[1,3]+81*data2[0,4];
   hitam:=hitam+bill5[temp].hitam;
   putih:=putih+bill5[temp].putih;
   temp:=data2[7,3]+3*data2[6,4]+9*data2[5,5]+27*data2[4,6]+81*data2[3,7];
   hitam:=hitam+bill5[temp].hitam;
   putih:=putih+bill5[temp].putih;

   temp:=data2[4,0]+3*data2[5,1]+9*data2[6,2]+27*data2[7,3];
//   if (n>=36) and (n<56) and (temp<>0) then
//   	inc(pola,diag4[(n-36) div 4,gil,temp].avg);
   hitam:=hitam+bill4[temp].hitam;
   putih:=putih+bill4[temp].putih;
   temp:=data2[0,4]+3*data2[1,5]+9*data2[2,6]+27*data2[3,7];
//   if (n>=36) and (n<56) and (temp<>0) then
//   	inc(pola,diag4[(n-36) div 4,gil,temp].avg);

   hitam:=hitam+bill4[temp].hitam;
   putih:=putih+bill4[temp].putih;
   temp:=data2[5,0]+3*data2[4,1]+9*data2[3,2]+27*data2[2,3];
//   if (n>=36) and (n<56) and (temp<>0) then
//   	inc(pola,diag4[(n-36) div 4,gil,temp].avg);
   hitam:=hitam+bill4[temp].hitam;
   putih:=putih+bill4[temp].putih;
   temp:=data2[7,4]+3*data2[6,5]+9*data2[5,6]+27*data2[4,7];
//   if (n>=36) and (n<56) and (temp<>0) then
//   	inc(pola,diag4[(n-36) div 4,gil,temp].avg);
   hitam:=hitam+bill4[temp].hitam;
   putih:=putih+bill4[temp].putih;


 if ya then begin
  if com=2 then begin
//  if (edge[kanan]<>0) or (edge[atas]<>0) or (edge[kiri]<>0)or (edge[bawah]<>0) then begin
   putih:=putih+edge[kanan];
   putih:=putih+edge[atas];
   putih:=putih+edge[kiri];
   putih:=putih+edge[bawah];
//   end;
   if gil= 2 then begin
//   if (edgep[kanan]<>0) or (edgep[atas]<>0) or (edgep[kiri]<>0)or (edgep[bawah]<>0) then begin
   putih:=putih+edgep[kanan];
   putih:=putih+edgep[atas];
   putih:=putih+edgep[kiri];
   putih:=putih+edgep[bawah];
   putih:=putih+edgep[kanan2];
   putih:=putih+edgep[atas2];
   putih:=putih+edgep[kiri2];
   putih:=putih+edgep[bawah2];
//    end;
   end else
   if gil=1 then begin
 //  if (edgeh[kanan]<>0) or (edgeh[atas]<>0) or (edgeh[kiri]<>0)or (edgeh[bawah]<>0) then begin
    putih:=putih-edgeh[kanan];
    putih:=putih-edgeh[atas];
    putih:=putih-edgeh[kiri];
    putih:=putih-edgeh[bawah];
    putih:=putih-edgeh[kanan2];
    putih:=putih-edgeh[atas2];
    putih:=putih-edgeh[kiri2];
    putih:=putih-edgeh[bawah2];
 //  end;
  end;
 // end;
  end else begin
   hitam:=hitam-edge[kanan];
   hitam:=hitam-edge[atas];
   hitam:=hitam-edge[kiri];
   hitam:=hitam-edge[bawah];
   if gil =1 then begin
//   if (edgeh[kanan]<>0) or (edgeh[atas]<>0) or (edgeh[kiri]<>0)or (edgeh[bawah]<>0) then begin
     hitam:=hitam+edgeh[kanan];
     hitam:=hitam+edgeh[atas];
     hitam:=hitam+edgeh[kiri];
     hitam:=hitam+edgeh[bawah];
     hitam:=hitam+edgeh[kanan2];
     hitam:=hitam+edgeh[atas2];
     hitam:=hitam+edgeh[kiri2];
     hitam:=hitam+edgeh[bawah2];
//   end;
   end else if gil= 2 then begin
     hitam:=hitam-edgep[kanan];
     hitam:=hitam-edgep[atas];
     hitam:=hitam-edgep[kiri];
     hitam:=hitam-edgep[bawah];
     hitam:=hitam-edgep[kanan2];
     hitam:=hitam-edgep[atas2];
     hitam:=hitam-edgep[kiri2];
     hitam:=hitam-edgep[bawah2];
   end;
  end;
  end;
// end;
  //if (data.bl+data.wh<=38) then begin
  // hitam:=hitam-(data.bl shl 1);
  // putih:=putih-(data.wh shl 1);
 // end;
//  countstable(data,pp,hh);
//  hitam:=hitam+(data.bs*10);
//  putih:=putih+(data.ws*10);
//  putih:=putih+random(4);
//  hitam:=hitam+random(4);
{     if com=2 then
     putih:=putih+nilaidatabase(data,database) else
     hitam:=hitam+nilaidatabase(data,database2);}
  if com=1 then begin
  	dec(putih,pola);
  end else inc(hitam,pola);
  if com=2 then score:=(putih)-(hitam) else score:=(hitam)-(putih);
  {$R-}
end;

procedure tform1.gambargaris;
var a:integer;
begin

  image1.canvas.pen.color:=clblack;
 for a:=0 to 8 do begin
   image1.canvas.moveto(a*size+kiri,atas);
   image1.canvas.lineto(a*size+kiri,atas+size*8);
 end;
 for a:=0 to 8 do begin
   image1.canvas.moveto(0+kiri,(a*size)+atas);
   image1.canvas.lineto(size*8+kiri,(a*size)+atas);
 end;
end;


Procedure tform1.gambar(data2:tdata;c:byte);
var a,b:integer;
//temp,t2:tmatrix;
begin
//if c<>0 then form1.canvas.lock;

 if com=2 then
   Shape1.brush.color:=clblack else
 shape1.brush.color:=clwhite;
// form1.canvas.ellipse(size*8+116,100,size*8+146,130);
 if com=2 then
 form1.shape2.brush.color:=clwhite else
   form1.shape2.brush.color:=clblack;
// form1.canvas.ellipse(size*8+116,163,size*8+146,193);
 with data2 do begin
  if terbalik then
   for a:=0 to 7 do
   for b:=0 to 7 do begin
   	image1.canvas.pen.color:=backg;
      image1.canvas.brush.color:=backg;
      image1.canvas.rectangle(b*size+kiri,a*size+atas,(b+1)*size+kiri,(a+1)*size+atas);
   	if data2.papan[a,7-b]=2 then begin
      	 image1.canvas.draw(b*size+kiri,a*size+atas,g);
   	end else
      if data2.papan[a,7-b]=1 then begin
      	 image1.canvas.draw(b*size+kiri,a*size+atas,gh);
     	end;
   end else

  if not terbalik then
   for a:=0 to 7 do
   for b:=0 to 7 do begin
   	image1.canvas.pen.color:=backg;
      image1.canvas.brush.color:=backg;
      image1.canvas.rectangle(b*size+kiri,a*size+atas,(b+1)*size+kiri,(a+1)*size+atas);
   	if data2.papan[a,b]=2 then begin
      	 image1.canvas.draw(b*size+kiri,a*size+atas,g);
   	end else
      if data2.papan[a,b]=1 then begin
      	 image1.canvas.draw(b*size+kiri,a*size+atas,gh);
     	end;
   end;
 end;
 gambargaris;
// if c<>0 then form1.canvas.unlock;
end;
Procedure tform1.showpossiblemove(p:byte);
var a,b:byte;
sukses:boolean;
temp:tdata;
//pp:pmatrix;
//xx:pint;
begin
//form1.Canvas.Lock;
  image1.canvas.brush.color:=backg;
  image1.canvas.pen.color:=wputih;
  if terbalik then
  for a:=0 to 7 do
  for b:=0 to 7 do begin
   temp:=data;
   if data.papan[a,7-b]=4 then begin
  	 	move2(data,sukses,7-b,a,p,false);
    	if sukses then
     		image1.canvas.ellipse(b*size+2+kiri,a*size+2+atas,(b+1)*size-2+kiri,(a+1)*size-2+atas);
	end;
  end else
  for a:=0 to 7 do
  for b:=0 to 7 do begin
   temp:=data;
   if data.papan[a,b]=4 then begin
  	 	move2(data,sukses,b,a,p,false);
    	if sukses then
     		image1.canvas.ellipse(b*size+2+kiri,a*size+2+atas,(b+1)*size-2+kiri,(a+1)*size-2+atas);
	end;
  end;
//  form1.canvas.Unlock;
end;
Procedure marklastmove(x1,y1:byte);
begin
 if terbalik then x1:=7-x1;
 with form1.image1.canvas do begin
  pen.color:=clred;
  moveto(x1*size+size div 2+kiri,y1*size+5+atas);
  lineto(x1*size+size div 2+kiri,y1*size+(size-5)+atas);
  moveto(x1*size+5+kiri,y1*size+size div 2 +atas);
  lineto(x1*size+(size-5)+kiri,y1*size+size div 2+atas);
 end;
end;

procedure TForm1.FormPaint(Sender: TObject);
begin
 awal:=false;

end;
Procedure initlist;
begin
 list[1].x:=1;
 list[1].y:=0;
 list[2].x:=-1;
 list[2].y:=0;
 list[3].x:=0;
 list[3].y:=1;
 list[4].x:=0;
 list[4].y:=-1;
 list[5].x:=1;
 list[5].y:=1;
 list[6].x:=-1;
 list[6].y:=-1;
 list[7].x:=1;
 list[7].y:=-1;
 list[8].x:=-1;
 list[8].y:=1;

 list2[1].x:=-1;
 list2[1].y:=-1;
 list2[2].x:=1;
 list2[2].y:=0;
 list2[3].x:=-1;
 list2[3].y:=0;
 list2[4].x:=0;
 list2[4].y:=-1;
 list2[5].x:=0;
 list2[5].y:=1;
 list2[6].x:=1;
 list2[6].y:=-1;
 list2[7].x:=1;
 list2[7].y:=1;
 list2[8].x:=-1;
 list2[8].y:=1;

 pl:=@list;
end;
Procedure stateawal(var data:tdata);
var a,b:integer;
begin
with data do begin
//	fillchar(st,sizeof(st),0);
   for a:=0 to 7 do
   for b:=0 to 7 do
    papan[a,b]:=0;
   papan[3,3]:=1;
   papan[3,4]:=2;
   papan[4,3]:=2;
   papan[4,4]:=1;
//   papan[0,4]:=1;
   putar(data,3,3);
   putar(data,3,4);
   putar(data,4,3);
   putar(data,4,4);
   bl:=2;
   wh:=2;
//   bs:=0;ws:=0;
 end;
end;
Procedure stateawal2(var data:tdata);
var a,b:integer;
begin
with data do begin
//	fillchar(st,sizeof(st),0);
   for a:=0 to 7 do
   for b:=0 to 7 do
    papan[a,b]:=0;
   papan[3,3]:=2;
   papan[3,4]:=1;
   papan[4,3]:=1;
   papan[4,4]:=2;
//   papan[0,4]:=1;
   bl:=2;
   wh:=2;
//   bs:=0;ws:=0;
 end;
end;

Procedure initkey;
var a,b:byte;
begin
  randseed:=10240;
  for a:=0 to 7 do
  for b:=0 to 7 do begin
    key[a,b]:=random(99569840);
  end;
end;
Procedure initkeyb;
var a,b:byte;
begin
  randseed:=1024;
  for a:=0 to 7 do
  for b:=0 to 7 do begin
    keyb[a,b]:=random(96563840);
  end;
end;
Procedure initkeyw;
var a,b:byte;
begin
  randseed:=30023;
  for a:=0 to 7 do
  for b:=0 to 7 do begin
    keyw[a,b]:=random(8963840);
  end;
end;
procedure QuickSort(var A: topen; Lo, Hi: Integer);

procedure Sort(l, r: Integer);
var
  i, j, x: integer;
  temp:topening;
begin
  i := l; j := r; x := a[(l+r) DIV 2].keyb+a[(l+r) DIV 2].keyw;
  repeat
    while a[i].keyw+a[i].keyb < x do i := i + 1;
    while x < a[j].keyw+a[j].keyb do j := j - 1;
    if i <= j then
    begin
      temp := a[i]; a[i] := a[j]; a[j] := temp;
      i := i + 1; j := j - 1;
    end;
  until i > j;
  if l < j then Sort(l, j);
  if i < r then Sort(i, r);
end;

begin {QuickSort};
  Sort(Lo,Hi);
end;
function searchbuku(kb,kw:longint;var movex,movey:byte):boolean;
var a,c:word;
temp:array[1..15] of txy;
sukses:boolean;
begin
 randomize;
 searchbuku:=false;
 sukses:=false;
 c:=1;
 for a:=1 to opening.jumlah do begin
  if (opening.list[a].keyb=kb) and (opening.list[a].keyw=kw) then
  begin
     sukses:=true;
     temp[c].x:=opening.list[a].movex;
     temp[c].y:=opening.list[a].movey;
     inc(c);
  end;
  if opening.list[a].keyb+opening.list[a].keyw>kb+kw then break;
 end;
 if sukses then begin
   searchbuku:=true;
   a:=random(c-1)+1;
   movex:=temp[a].x;
   movey:=temp[a].y;
 end;
end;
function isthere(kb,kw:longint;x,y:byte):boolean;
var a:word;
begin
 isthere:=false;
 for a:=1 to opening.jumlah do begin
  if (opening.list[a].keyb=kb) and (opening.list[a].keyw=kw) and (opening.list[a].movex=x) and (opening.list[a].movey=y) then begin
   isthere:=true;
   exit;
  end;
end;
end;
Procedure heuristic(data:tdata;var kb,kw:longint);
var a,b:byte;
begin
 kb:=0;kw:=0;
 for a:=0 to 7 do
 for b:=0 to 7 do
  if data.papan[a,b] =1 then inc(kb,keyb[a,b]) else
  if data.papan[a,b]=2 then inc(kw,keyw[a,b]);
end;
Procedure heuristic2(var kb,kw:longint);
var a,b:byte;
begin
 kb:=0;kw:=0;
 for a:=0 to 7 do
 for b:=0 to 7 do
  if data.papan[7-b,a] =1 then inc(kb,keyb[7-b,a]) else
  if data.papan[7-b,a]=2 then inc(kw,keyw[7-b,a]);
end;

Function hx(data:tmatrix):cardinal;
var a,b:byte;
k:cardinal;
begin
 k:=0;
 for a:=0 to 7 do
 begin
 b:=0;
 while b<=7 do begin
  if data[a,b]=1 then inc(k,keyb[a,b]) else
  if data[a,b]=2 then inc(k,keyw[a,b]);
//  inc(k,data[a,b]*keyb[a,b]);
  inc(b);
//  if data[a,b]=0 then inc(b,2);
 end;
 end;
  hx:=k;
end;

{Function hx2(data:tmatrix):cardinal;assembler
var a,b:byte;
p:pmatrix;
pb,pw:pkey;
var k,l:cardinal;
begin
  k:=0;
  p:=@data;
  pb:=@keyb;
  pw:=@keyw;
  a:=0;
  asm
      mov cx,64
      @loop1:
       cmp [p], 1
       jne  @hitam
       @hitam:
//       mov ax,[pb+a]
  //     add k,[pb]
  end;
  hx2:=k;
end;}



Procedure loadbook;
begin
 //	opening.jumlah:=0;
  while not eof(fopening) do begin
    inc(opening.jumlah);
    read(fopening,opening.list[opening.jumlah]);
  end;
  quicksort(opening.list,1,opening.jumlah);
end;
procedure input3x3(rst:shortint;gil:byte;p:cardinal;jum:byte);
begin
	if p<>0 then begin
   		if jum>=56 then begin
         end else
			if jum>=52 then begin
           		inc(corner3x3_5[gil,p].avg,rst);
               inc(corner3x3_5[gil,p].jum);
         end else
         if jum>=48 then begin
           		inc(corner3x3_4[gil,p].avg,rst);
               inc(corner3x3_4[gil,p].jum);
         end else
         if jum>=40 then begin
           		inc(corner3x3_3[gil,p].avg,rst);
               inc(corner3x3_3[gil,p].jum);
         end else
         if jum>=32 then begin
           		inc(corner3x3_2[gil,p].avg,rst);
               inc(corner3x3_2[gil,p].jum);
         end else
         if jum>=24 then begin
           		inc(corner3x3_1[gil,p].avg,rst);
               inc(corner3x3_1[gil,p].jum);
         end;
   end;
end;
procedure inputhoriz2(rst:shortint;gil:byte;p:cardinal;jum:byte);
begin
	if p<>0 then begin
   		if jum>=56 then begin
         end else
			if jum>=52 then begin
           		inc(horiz2_5[gil,p].avg,rst);
               inc(horiz2_5[gil,p].jum);
         end else
         if jum>=48 then begin
           		inc(horiz2_4[gil,p].avg,rst);
               inc(horiz2_4[gil,p].jum);
         end else
         if jum>=44 then begin
           		inc(horiz2_3[gil,p].avg,rst);
               inc(horiz2_3[gil,p].jum);
         end else
         if jum>=40 then begin
           		inc(horiz2_2[gil,p].avg,rst);
               inc(horiz2_2[gil,p].jum);
         end else
         if jum>=36 then begin
           		inc(horiz2_1[gil,p].avg,rst);
               inc(horiz2_1[gil,p].jum);
         end;
   end;
end;

procedure hitungavg;
var a,b,c,d:integer;
CONST N=110;
begin

	for a:=1 to 81 do
   	for b:=1 to 2 do
      	for c:=0 to 4 do
            if diag4[c,b,a].jum<n then diag4[c,b,a].avg:=0 else
     			 	diag4[c,b,a].avg:=(diag4[c,b,a].avg div diag4[c,b,a].jum);
 	for a:=1 to 6561 do
   	for b:=1 to 2 do
      	for c:=0 to 4 do
            if diag8[c,b,a].jum<n then diag8[c,b,a].avg:=0 else
     			 	diag8[c,b,a].avg:=(diag8[c,b,a].avg div diag8[c,b,a].jum);
   for a:=1 to 19683 do begin
    for b:=1 to 2 do begin
    	if corner3x3_1[b,a].jum<n then
                corner3x3_1[b,a].avg:=0 else
      	corner3x3_1[b,a].avg:=(corner3x3_1[b,a].avg div corner3x3_1[b,a].jum);
      if corner3x3_2[b,a].jum<n then corner3x3_1[b,a].avg:=0 else
      	corner3x3_2[b,a].avg:=(corner3x3_2[b,a].avg div corner3x3_2[b,a].jum);
      if corner3x3_3[b,a].jum<n then corner3x3_1[b,a].avg:=0 else
      	corner3x3_3[b,a].avg:=(corner3x3_3[b,a].avg div corner3x3_3[b,a].jum);
      if corner3x3_4[b,a].jum<n then corner3x3_1[b,a].avg:=0 else
      	corner3x3_4[b,a].avg:=(corner3x3_4[b,a].avg div corner3x3_4[b,a].jum);
      if corner3x3_5[b,a].jum<n then corner3x3_1[b,a].avg:=0 else
      	corner3x3_5[b,a].avg:=(corner3x3_5[b,a].avg div corner3x3_5[b,a].jum);

    end;
   end;

	for a:=1 to 6561 do begin
    for b:=1 to 2 do begin
    	c:=b;
      d:=a;
     if horiz2_1[c,d].jum<n then horiz2_1[c,d].avg:=0 else
      	horiz2_1[c,d].avg:=(horiz2_1[c,d].avg div horiz2_1[c,d].jum) div 3;
     if horiz2_2[b,a].jum<n then horiz2_2[b,a].avg:=0 else
       	horiz2_2[b,a].avg:=(horiz2_2[b,a].avg div horiz2_2[b,a].jum) div 3;
     if horiz2_3[b,a].jum<n then horiz2_3[b,a].avg:=0 else
      	horiz2_3[b,a].avg:=(horiz2_3[b,a].avg div horiz2_3[b,a].jum) div 3;
     if horiz2_4[b,a].jum<n then horiz2_4[b,a].avg:=0 else
      	horiz2_4[b,a].avg:=(horiz2_4[b,a].avg div horiz2_4[b,a].jum) div 3;
     if horiz2_5[b,a].jum<n then horiz2_5[b,a].avg:=0 else
      	horiz2_5[b,a].avg:=(horiz2_5[b,a].avg div horiz2_5[b,a].jum) div 3;
    end;
   end;
end;
procedure loaddatabase;
var dbase:tdatabase;
data:tdata;
a,b,gil,x,y:byte;
p:cardinal;
d:integer;
begin
	assignfile(fdatabase,'database.dat');
   reset(fdatabase);

      d:=1;
//   for d:=1 to 10000 do begin
      while not eof(fdatabase) {and (d<=70000)} do begin
      inc(d);
	   read(fdatabase,dbase);
   	if dbase.num<=60 then begin
         stateawal2(data);
         for a:=2 to dbase.num do begin
           if  dbase.list[a]>=128 then begin
             gil:=2;
             dbase.list[a]:=dbase.list[a]-128;
             if dbase.list[a]>=34 then inc(dbase.list[a],4) else
             if dbase.list[a]>=28 then inc(dbase.list[a],2);
           end else begin
             gil:=1;
             if dbase.list[a]>=34 then inc(dbase.list[a],4) else
             if dbase.list[a]>=28 then inc(dbase.list[a],2);
           end;
           dec(dbase.list[a]);
           x:=dbase.list[a] mod 8;
           y:=dbase.list[a] div 8;
           //corner 3x3
          p:=1*data.papan[0,0]+3*data.papan[0,1]+9*data.papan[0,2]+27*data.papan[1,0]+
           81*data.papan[1,1]+243*data.papan[1,2]+729*data.papan[2,0]+2187*data.papan[2,1]+
			  6561*data.papan[2,2];
           input3x3(dbase.result,gil,p,data.bl+data.wh);

           p:=1*data.papan[0,7]+3*data.papan[0,6]+9*data.papan[0,5]+27*data.papan[1,7]+
           81*data.papan[1,6]+243*data.papan[1,5]+729*data.papan[2,7]+2187*data.papan[2,6]+
			  6561*data.papan[2,5];
           input3x3(dbase.result,gil,p,data.bl+data.wh);

           p:=1*data.papan[7,0]+3*data.papan[7,1]+9*data.papan[7,2]+27*data.papan[6,0]+
           81*data.papan[6,1]+243*data.papan[6,2]+729*data.papan[5,0]+2187*data.papan[5,1]+
			  6561*data.papan[5,2];
           input3x3(dbase.result,gil,p,data.bl+data.wh);

           p:=1*data.papan[7,7]+3*data.papan[7,6]+9*data.papan[7,5]+27*data.papan[6,7]+
           81*data.papan[6,6]+243*data.papan[6,5]+729*data.papan[5,7]+2187*data.papan[5,6]+
			  6561*data.papan[5,5];
           input3x3(dbase.result,gil,p,data.bl+data.wh);
 //horizontal 2
           p:=1*data.papan[1,0]+3*data.papan[1,1]+9*data.papan[1,2]+27*data.papan[1,3]+
           81*data.papan[1,4]+243*data.papan[1,5]+729*data.papan[1,6]+2187*data.papan[1,7];
           inputhoriz2(dbase.result,gil,p,data.bl+data.wh);

           p:=1*data.papan[6,0]+3*data.papan[6,1]+9*data.papan[6,2]+27*data.papan[6,3]+
           81*data.papan[6,4]+243*data.papan[6,5]+729*data.papan[6,6]+2187*data.papan[6,7];
           inputhoriz2(dbase.result,gil,p,data.bl+data.wh);

           p:=1*data.papan[0,1]+3*data.papan[1,1]+9*data.papan[2,1]+27*data.papan[3,1]+
           81*data.papan[4,1]+243*data.papan[5,1]+729*data.papan[6,1]+2187*data.papan[7,1];
           inputhoriz2(dbase.result,gil,p,data.bl+data.wh);

           p:=1*data.papan[0,6]+3*data.papan[1,6]+9*data.papan[2,6]+27*data.papan[3,6]+
           81*data.papan[4,6]+243*data.papan[5,6]+729*data.papan[6,6]+2187*data.papan[7,6];
           inputhoriz2(dbase.result,gil,p,data.bl+data.wh);

           p:=1*data.papan[4,0]+3*data.papan[5,1]+9*data.papan[6,2]+27*data.papan[7,3];
           if (data.bl+data.wh>=27) and (data.bl+data.wh<57) then  begin
	           inc(diag4[((data.bl+data.wh)-36) div 4,gil,p].avg,dbase.result);
   	        inc(diag4[((data.bl+data.wh)-36) div 4,gil,p].jum);
           end;
           p:=1*data.papan[0,4]+3*data.papan[1,5]+9*data.papan[2,6]+27*data.papan[3,7];
           if (data.bl+data.wh>=27) and (data.bl+data.wh<57) then  begin
	           inc(diag4[((data.bl+data.wh)-36) div 4,gil,p].avg,dbase.result);
   	        inc(diag4[((data.bl+data.wh)-36) div 4,gil,p].jum);
           end;

   		  p:=1*data.papan[5,0]+3*data.papan[4,1]+9*data.papan[3,2]+27*data.papan[2,3];
           if (data.bl+data.wh>=27) and (data.bl+data.wh<57) then  begin
	           inc(diag4[((data.bl+data.wh)-36) div 4,gil,p].avg,dbase.result);
   	        inc(diag4[((data.bl+data.wh)-36) div 4,gil,p].jum);
           end;

			  p:=1*data.papan[7,4]+3*data.papan[6,5]+9*data.papan[5,6]+27*data.papan[4,7];
           if (data.bl+data.wh>=27) and (data.bl+data.wh<57) then  begin
	           inc(diag4[((data.bl+data.wh)-36) div 4,gil,p].avg,dbase.result);
   	        inc(diag4[((data.bl+data.wh)-36) div 4,gil,p].jum);
           end;
           p:=1*data.papan[0,0]+3*data.papan[1,1]+9*data.papan[2,2]+27*data.papan[3,3]+81*data.papan[4,4]+243*data.papan[5,5]+729*data.papan[6,6]+2187*data.papan[7,7];
           if (data.bl+data.wh>=27) and (data.bl+data.wh<57) then  begin
	           inc(diag8[((data.bl+data.wh)-36) div 4,gil,p].avg,dbase.result);
   	        inc(diag8[((data.bl+data.wh)-36) div 4,gil,p].jum);
           end;

			  p:=1*data.papan[0,7]+3*data.papan[1,6]+9*data.papan[2,5]+27*data.papan[3,4]+81*data.papan[4,3]+243*data.papan[5,2]+729*data.papan[6,1]+2187*data.papan[7,0];
           if (data.bl+data.wh>=27) and (data.bl+data.wh<57) then  begin
	           inc(diag8[((data.bl+data.wh)-36) div 4,gil,p].avg,dbase.result);
   	        inc(diag8[((data.bl+data.wh)-36) div 4,gil,p].jum);
           end;

//           if data.papan+data.bl>55 then
           if move88(@data.papan,dbase.list[a],x,y,gil,data.bl,data.wh)<>1 then begin
             	form1.label6.caption:='fail'+inttostr(b)+inttostr(d);
           end;
         end;//for a:=2
   	end;//if dbas>=60
   end;//while not eof
//   hitungavg;
   closefile(fdatabase);
end;
Procedure addtobook(movex,movey:byte);
var temp:topening;
//c:integer;
begin
 heuristic(data,temp.keyb,temp.keyw);
 if not isthere(temp.keyb,temp.keyw,movex,movey) then begin
  temp.movex:=movex;
  temp.movey:=movey;
  write(fopening,temp);
 form1.label7.caption:='Sukses';
 end else
  form1.label7.caption:='Gagal';
end;
function loadfrombook:boolean;
var kb,kw:longint;
movex,movey:byte;   sukses:boolean;
//a,b:byte;
//temp:tdata;
begin
  randomize;
  heuristic(data,kb,kw);
  loadfrombook:=false;
  if searchbuku(kb,kw,movex,movey) then begin
    move3(data,sukses,movex,movey,giliran);
    loadfrombook:=true;
    updatebiji(data);
    if not sukses then begin
      loadfrombook:=false;
    end;
    exit;
  end;
end;
{Procedure addtotable(key:cardinal;movelist:torder);
begin
 if pos<hash then begin
 inc(pos);
 table[pos].key:=key;
 table[pos].movelist:=movelist;
 end;
end;}
procedure initedge;
const v=45;
p=35;
c=20;
var et:array[0..7] of byte;
a,b:integer;
begin
 et[0]:=0;
 et[1]:=1;
 et[2]:=0;
 et[3]:=2;
 et[4]:=0;
 et[5]:=0;
 et[6]:=0;
 et[7]:=0;
 b:=0;
 for a:=0 to 7 do  b:=b+et[a]*round(power(3,a));
 edge[891]:=12;		{00002010}
 edge[1539]:=-12;		{00001020}
 edge[33]:=-12; 		{02010000}
 edge[57]:=12;			{01020000}
 edgep[1659]:=v;     {01112020}
 edgeh[888]:=v;     {02221010}
 edge[2184]:=10;   {02222220}
 edge[1092]:=-10;   {01111110}
 edge[2183]:=-p;   {21222220}
 edge[1096]:=p;     {12111110}
 edge[5829]:=-p;     {02222212}
 edge[4008]:=p;     {01111121}
 edge[1467]:=-c;     {00100020}
 edge[747]:=c;     {00200010}
 edge[489]:=c;     {01000200}
 edge[249]:=-c;     {02000100}
 edge[1629]:=-c;     {00102020}
 edge[909]:=c;     {00202010}
 edge[543]:=c;     {01020200}
 edge[276]:=-c;     {02010100}
 edge[3]:=8;      {01000000}
 edge[729]:=8;    {00000010}
 edge[1458]:=-8;   {00000020}
 edge[6]:=-8;      {02000000}
 edge[3312]:=-v;      {12111110}
 edge[1413]:=v;     {00221120}
 edge[1854]:=-v;     {00221120}
 edge[1096]:=v;      {12111110}
 edge[1096]:=-v;      {02221112}
//edgeh[2181]:=v;    {01222220}
//edge[615]:=v;      {01211200}
 edgeh[420]:=v;     {02102100}
 edgeh[582]:=v;     {02101200}
 edgeh[339]:=v;     {02101100}
 edgeh[663]:=v;     {02102200}
 edgeh[501]:=v;     {02100200}
 edgeh[258]:=v;     {02100100}
 edgeh[1590]:=v;    {02211020}
 edgeh[1509]:=v;    {02210020}
 edgeh[537]:=v;     {02210200}
 edgeh[780]:=v;     {02210010}
 edgeh[294]:=v;     {02210100}
 edgeh[483]:=v;     {02222100}
 edgeh[1455]:=v;    {02222210}
 edgeh[402]:=v;     {02221100}
 edgeh[159]:=v;     {02221000}
 edgeh[1131]:=v;    {02221110}
 edgeh[132]:=v;    {02211000}
 edgeh[375]:=v;    {02211100}
 edgeh[1104]:=v;   {02211110}
 edgeh[1095]:=v;   {02111110}
 edgeh[366]:=v;    {02111100}
 edgeh[123]:=v;    {02111000}
 edgeh[42]:=v;     {02110000}
 edgeh[15]:=v;     {02100000}
 edge[1089]:=20;    {00111110}
// edge[1080]:=8;    {00111110}
 edge[363]:=20;     {01111100}
// edge[120]:=4;     {01111000}
// edge[1080]:=4;    {00011110}
// edge[1053]:=6;    {00001110}
// edge[39]:=6;      {01110000}
// edge[78]:=-6;    {02220000}
// edge[2106]:=-6;    {00002220}
 edge[726]:=-20;     {02222200}
 edge[2178]:=-20;    {00222220}
// edge[2160]:=-4;     {00022220}
// edge[240]:=-4;      {02222000}
 edgep[831]:=v;     {01201010}
 edgep[561]:=v;     {01220200}
 edgep[318]:=v;     {01220100}
 edgep[1047]:=v;    {01220110}
 edgep[804]:=v;     {01220010}
 edgep[966]:=v;     {01222010}
 edgep[957]:=v;     {01122010}
 edgep[1821]:=v;    {01111120}
 edgep[2064]:=v;    {01111220}
// edgep[1095]:=v;    {02111110}
 edgep[2145]:=v;    {01112220}
 edgep[201]:=v;     {01112000}
 edgep[687]:=v;     {01112200}
 edgep[228]:=v;     {01122000}
 edgep[714]:=v;     {01122200}
 edgep[2172]:=v;    {01122220}
 edgep[930]:=v;     {01112010}
 edgep[309]:=v;     {01120100}
 edgep[552]:=v;     {01120200}
 edgep[1038]:=v;    {01120110}
 edgep[1524]:=v;    {01120020}
 edgep[795]:=v;     {01120010}
 edgep[1479]:=v;    {01200020}
 edgep[750]:=v;     {01200010}
 edge[1737]:=-v;    {00110120}
 edge[1287]:=v;     {00220210}
 edge[1287]:=v;     {00220210}
 edge[1166]:=v;     {01012110}
 edge[1326]:=v;     {01011210}
 edge[1407]:=v;     {01012210}
 edge[1326]:=v;     {01011210}
 edge[1326]:=v;     {01011210}
 edge[1923]:=-v;    {02022120}
 edge[1842]:=-v;    {02021120}
 edge[2085]:=-v;    {02021220}
 edge[1881]:=-v;    {00202120}
 edge[1872]:=-v;    {00102120}
 edge[1314]:=v;     {00201210}
 edge[1305]:=v;     {00101210}
 edge[798]:=-v;     {02120010}
 edge[1527]:=-v;    {02120020}
 edge[1506]:=v;     {01210020}
 edge[777]:=v;      {01210010}
 edge[858]:=v;      {01211010}
 edge[1689]:=-v;    {02122020}
 edge[555]:=-v;     {02120200}
 edge[312]:=-v;     {02120100}
 edge[534]:=v;      {01210200}
 edge[291]:=v;      {01210100}
 edge[1662]:=-v;    {02112020}
 edge[885]:=v;      {01221010}
 edge[1128]:=v;     {01221110}
 edge[2148]:=-v;     {02112220}
 edge[1860]:=-v;     {02221120}
 edge[1416]:=v;     {01112210}
 edge[690]:=-v;    {02112200}
 edge[399]:=v;     {01221100}
 edge[480]:=v;     {01222100}
 edge[609]:=-v;    {02111200}
 edge[618]:=-v;    {02211200}
 edge[471]:=v;     {01122100}
 edge[1824]:=-v;   {02111120}
 edge[1452]:=v;   {01222210}
 edge[1209]:=v;   {01222110}
 edge[2067]:=-v;  {02111220}
 edge[2076]:=-v;   {02211220}
 edge[1200]:=v;   {01122110}
 edge[2070]:=-v;  {00211220}
 edge[1197]:=v;   {00122110}
 edge[1908]:=-v;  {00212120}
 edge[1359]:=v;   {00121210}
 edge[1899]:=-v;  {00212120}
 edge[1368]:=v;   {00221210}
 edge[1926]:=-v;  {00122120}
 edge[1341]:=v;   {00211210}
 edge[1845]:=-v;  {00121120}
 edge[1422]:=v;   {00212210}
 edge[2088]:=-v;  {00121220}
 edge[1179]:=v;   {00212110}
 edge[1890]:=-v;  {00012120}
 edge[1350]:=v;   {00021210}
 edgep[426]:=v;   {01202100}
 edgep[588]:=v;   {01201200}
 edgep[1965]:=v;  {01200220}
 edgep[507]:=v;   {01200200}
 edgep[183]:=v;   {01202000}
 edgep[1074]:=v;  {01201110}
 edgep[993]:=v;   {01200110}
 edgep[102]:=v;   {01201000}
 edgep[345]:=v;   {01201100}
 edgep[264]:=v;   {01200100}
 edgep[1455]:=v;   {02222210}
 edgep[669]:=v;   {01202200}
 edgep[21]:=v;   {01200000}
 edgep[75]:=v;   {01220000}
 edgep[237]:=v;   {01222000}
 edgep[723]:=v;   {01222200}
 edgep[2181]:=v;   {01222220}
 edge[96]:=-v;   {02101000}
 edge[1728]:=-v;   {00010120}
 edge[183]:=v;   {01202000}
 edge[1269]:=v;   {00020210}
 edge[1863]:=-v;   {00002120}
 edge[2079]:=-v;   {00021220}
 edge[2097]:=-v;   {00221220}
 edge[2103]:=-v;   {02221220}
 edge[2157]:=-v;   {02212220}
 edge[699]:=-v;   {02212200}
 edge[213]:=-v;   {02212000}
 edge[2175]:=-v;   {02122220}
 edge[717]:=-v;   {02122200}
 edge[231]:=-v;   {02122000}
 edge[69]:=-v;   {02120000}
 edge[1323]:=v;   {00011210}
 edge[1296]:=v;   {00001210}
 edge[1161]:=v;   {00012110}
 edge[1170]:=v;   {00112110}
 edge[390]:=v;   {01211100}
 edge[1101]:=v;   {01211110}
 edge[1119]:=v;   {01121110}
 edge[1173]:=v;   {01112110}
 edge[360]:=-8; {00111100}
 edge[246]:=v;   {01000100}
 edge[129]:=v;   {01211000}
 edge[48]:=v;   {01210000}
 edge[372]:=v;   {01211100}
 edge[738]:=v;   {00100010}
 edge[1476]:=-v;  {00200020}
 edge[492]:=-v;   {02000200}
 edge[60]:=-v;   {02020000}
 edge[303]:=-v;   {02020100}
 edge[1629]:=-v;   {00102020}
 edge[516]:=v;   {01010200}
 edge[828]:=v;   {00201010}
 edge[204]:=-v;  {02112000}
 edge[156]:=v;   {01221000}
 edge[1404]:=v;  {00012210}
 edge[222]:=-v;  {02022000}
 edge[849]:=v; {01111010}
 edge[1620]:=-v;{00002020}
 edge[1674]:=-v;{00022020}
 edge[1692]:=-v;{00222020}
// edge[612]:=-2;
// edge[1485]:=-v;
// edge[87]:=-v;
 edge[1008]:=v;
 edge[999]:=v;
 edge[1065]:=v;
 edge[336]:=v;
 edge[93]:=v;
 edge[720]:=8;
 edge[846]:=v;
// edge[165]:=v;
// edge[783]:=v;
 edge[810]:=v;
 edge[30]:=v;
 edge[111]:=v;
 edge[354]:=v;
 edge[837]:=v;
 form1.label1.caption:=inttostr(b);
end;
procedure coba(var a:byte);stdcall;
begin
	asm
   	mov eax,a
      add byte ptr [eax],8
   end;
end;
procedure initpola;
begin
	fillchar(diag4,sizeof(diag4),0);
   fillchar(diag8,sizeof(diag8),0);
	fillchar(corner3x3_1,sizeof(corner3x3_1),0);
 	fillchar(corner3x3_2,sizeof(corner3x3_1),0);
   fillchar(corner3x3_3,sizeof(corner3x3_1),0);
   fillchar(corner3x3_4,sizeof(corner3x3_1),0);
   fillchar(corner3x3_5,sizeof(corner3x3_1),0);
   fillchar(horiz2_1,sizeof(horiz2_1),0);
   fillchar(horiz2_2,sizeof(horiz2_1),0);
   fillchar(horiz2_3,sizeof(horiz2_1),0);
   fillchar(horiz2_4,sizeof(horiz2_1),0);
   fillchar(horiz2_5,sizeof(horiz2_1),0);
end;
procedure TForm1.FormCreate(Sender: TObject);
var a:byte;
temp:tarr;
begin
//initpola;
npc:=36;
probcut:=true;
tiga[0]:=1;
 tiga[1]:=3;
 tiga[2]:=9;
 tiga[3]:=27;
 tiga[4]:=81;
 tiga[5]:=243;
 tiga[6]:=729;
 tiga[7]:=2187;
 tiga[8]:=6561;
 initlist;
fillchar(temp,sizeof(temp),0);
fillchar(bill8,sizeof(bill8),0);
fillchar(bill7,sizeof(bill7),0);
fillchar(bill6,sizeof(bill6),0);
fillchar(bill5,sizeof(bill5),0);
fillchar(bill4,sizeof(bill4),0);
initbillmobility(0,temp,0);
kalah:=false;
terbalik:=false;
lx:=100;ly:=100;
{$I-}
com:=2;
g:=tbitmap.create;
time:=0;
//loaddatabase;
//hitungavg;
g.loadfromfile('putih.bmp');
gh:=tbitmap.create;
gh.loadfromfile('hitam.bmp');
 usob:=true;notimer:=true;
// label6.caption:=inttostr(sizeof(table));
 timeputih:=0;timehitam:=0;
 lasttimep:=0;lasttimeh:=0;
 jum:=0;pos:=0;abc:=0;
 adaob:=true;
 mlist.pos:=1;
 {$I-}
 assignfile(fopening,'opening.book');
 reset(fopening);
//rewrite(fopening);
 if ioresult<>0 then adaob:=false;
 {$I+}
 adaob:=true;
 opening.jumlah:=0;
 awal:=true;
 tottime:=0;
 if adaob then
   loadbook;
//  label8.caption:=inttostr(opening.jumlah);
 showmove:=true;
 giliran:=1;

 randomize;
 proses:=false;

 stateawal(data);
 initstack(undo);
 push(undo,data);
 level:=10;
 la:=10;
 initkey;
 initkeyb;
 initkeyw;
// label1.caption:=inttostr(pow(3,7));
 fillchar(edge,sizeof(edge),0);
 fillchar(edgep,sizeof(edgep),0);
 fillchar(edgeh,sizeof(edgeh),0);
 initedge;
// usob:=false;
 randomize;
 a:=6;
 coba(a);
// test(data.papan,a);
label8.caption:=inttostr(a);
   form1.StatusBar1.Panels[4].text:=inttostr(8);
// gambar(data,0);

             awal:=false;
 gambargaris;
 gambar(data,0);
 if (showmove) and (com<>giliran) then showpossiblemove(giliran);
 if com<>giliran then marklastmove(lx,ly);

end;

function cannotmove(biji:byte;var data:tdata;var num:byte):boolean;
var a,b:byte;
sukses:boolean;
begin
cannotmove:=true;
  for a:=0 to 7 do
  for b:=0 to 7 do begin
    move2(data,sukses,b,a,biji,true);
    if sukses then begin
      cannotmove:=false;
      posi:=b;
      exit;
      //inc(num);
    end;
  end;
//  cannotmove:=true;
end;
Function gameover(var data:tdata;var jp,jh:byte):boolean;
begin
 gameover:=false;
 if (data.bl+data.wh=64) or (cannotmove(1,data,jh) and cannotmove(2,data,jp)) then begin
   gameover:=true;
   exit;
 end;
end;
function searchtable(t:ptable;key:cardinal;aa,bb:integer;level:byte;var nilai:integer;var amax,bmax:byte):ptable;
begin
 if t=nil then begin
   searchtable:=nil;
 end
 else begin
   if (key=t^.key)then begin
{        inc(c);
        inc(samenode);}
{      amax:=t^.ma;
      bmax:=t^.mb;}
      if t^.level>=level then begin
        if (t^.upper=t^.lower) or (t^.upper<=aa) then begin
                searchtable:=t;
                nilai:=t^.upper;exit;
        end else
        if (t^.lower>=bb) then begin
                searchtable:=t;
                nilai:=t^.lower;exit;
        end;
      end;
   end;
   if key<=t^.key then searchtable:=searchtable(t^.left,key,aa,bb,level,nilai,amax,bmax) else
   if key>t^.key then searchtable:=searchtable(t^.right,key,aa,bb,level,nilai,amax,bmax);
 end;
end;
function searchtable2(t:ptable2;key:cardinal):ptable2;
begin
 if t=nil then begin
   searchtable2:=nil;
 end
 else
 if (key=t^.key)
 then searchtable2:=t else
 if key<=t^.key then searchtable2:=searchtable2(t^.left,key) else
 if key>t^.key then searchtable2:=searchtable2(t^.right,key);
end;

procedure deletetree(var t:ptable);
begin
 if t<>nil then begin
   if (t^.left=nil) and (t^.right=nil) then begin
    dispose(t);t:=nil;
   end
   else begin
     if t^.left<>nil then deletetree(t^.left);
     if t^.right<>nil then deletetree(t^.right);
     dispose(t);
     t:=nil;
   end;
 end;
end;
procedure deletetree2(var t:ptable2);
begin
 if t<>nil then begin
   if (t^.left=nil) and (t^.right=nil) then begin
    dispose(t);t:=nil;
   end
   else begin
     if t^.left<>nil then deletetree2(t^.left);
     if t^.right<>nil then deletetree2(t^.right);
     dispose(t);
     t:=nil;
   end;
 end;
end;

procedure addtable(var t:ptable;key:cardinal;aa,bb:integer;level,amax,bmax:byte);
var temp,root:ptable;finish:boolean;
begin
 new(temp);
 inc(ttt);
 {temp^.ma:=amax;
 temp^.mb:=bmax;}
 temp^.key:=key;temp^.upper:=aa;temp^.lower:=bb;
 temp^.level:=level;
 temp^.left:=nil;temp^.right:=temp^.left;
 if t=nil then begin
   t:=temp;
   exit;
 end else begin
   root:=t;
   finish:=false;
   while not finish do
   begin
     if key<=root^.key then begin
       if root^.left<>nil then root:=root^.left else
       begin
         root^.left:=temp;
         finish:=true;
       end;
     end//key<root^.info
     else
     if key>root^.key then begin
       if root^.right<>nil then root:=root^.right else
       begin
         root^.right:=temp;
         finish:=true;
       end;
     end //key>root^.info
     else finish:=true;
   end;//while not finish
 end;//else
end;

{Procedure addp(var q:pmoveorder;x,y:byte;nilai:integer);
var baru,cari:pmoveorder;
begin
 new(baru);
// baru^.isi:=x;
 baru^.x:=x;
 baru^.y:=y;
 baru^.nilai:=nilai;
// baru^.next:=nil;
 if q=nil then begin
   q:=baru;
//   q^.next:=nil;
 end else begin
   if q^.nilai>=nilai then begin
//     baru^.next:=q;
     q:=baru;
   end else begin
     cari:=q;
     while (cari^.next<>nil) and (cari^.next^.nilai<nilai) do
       cari:=cari^.next;
     baru^.next:=cari^.next;
     cari^.next:=baru;
   end;
 end;
end;}

Procedure Ai2(level,gilir,giliran:byte;var data2:tdata;var nilai:integer;aa,bb:integer;go:byte;pakett:boolean);
label addt;
var temp:tdata;
//tt:tmatrix;
sukses:integer;
ada,sk:boolean;
ma,mb,amax,bmax,g:byte;
nnnn,c,e,f,r,a,b,alpha,beta,bound,jum:integer;
order:torder;
n:ptable;
h:cardinal;
begin
 bisa:=true;
 if (data2.bl+data2.wh=64) or (data2.bl=0) or (data2.wh=0) {and gameover(data2,pp,ph)} then begin
           inc(posi);
           if com=2 then nilai:=(data2.wh-data2.bl)*1 else nilai:=(data2.bl-data2.wh)*1;
 end else
 if level=0 then begin
            inc(posi);
            nilai:=score(data2,giliran,true);
 end else {begin}
 begin
     if not form1.notimer1.checked and (timer>=abc2) then
        exit;
     g:=gilir mod 2;
     if (level>=4) and (level<=10) and probcut {and (aa=bb-1)} then
     begin
       if g=0 then
       begin
         beta:=bb+npc;
         AI2(level shr 1,gilir,giliran,data2,nilai,beta-1,beta,0,false);
         if not bisa then
	         AI2(level shr 1,gilir+1,3-giliran,data2,nilai,beta-1,beta,0,false);
         if nilai>=beta then
         begin
      	   nilai:=bb;
           inc(cutoff);
           exit;
         end;
       end else
       begin
         alpha:=aa-npc;
         AI2(level shr 1,gilir,giliran,data2,nilai,alpha,alpha+1,0,false);
         if not bisa then
      	   AI2(level shr 1,gilir+1,3-giliran,data2,nilai,alpha,alpha+1,0,false);
         if nilai<=alpha then
         begin
      	   nilai:=aa;
           inc(cutoff);
      	   exit;
         end;
       end;
     end;//if level>=4 and probcut
     alpha:=aa;
     beta:=bb;
     ada:=false;
//     nnnn:=35000;
     sk:=(level>=uppe) and (level<=lowe) and pakett;
     if sk then
     begin
     	h:=hx(data2.papan);
        ma:=255;mb:=255;
        n:=searchtable(table[h mod hashsize],h,aa,bb,0,nilai,ma,mb);
        if (n<>nil){ and (n^.upper<=aa) and (n^.lower>=bb)}  then
        begin
//              inc(samenode);
              inc(notused);
//              nnnn:=nilai;
              exit;
        end;
     end;
     r:=0;
     if level>=orde then
     begin
       if level=6 then inc(totnode);
       jum:=0;
       temp:=data2;
       for a:=0 to 7 do
       for b:=0 to 7 do
       begin
          if data2.papan[a,b]=4 then
          begin
    	     if move88(@data2.papan,r,b,a,giliran,data2.bl,data2.wh)=1 then
             begin
               inc(jum);
               order.data[jum].x:=b;
               order.data[jum].y:=a;
               putar2(@data2.papan,r,b,a);
               order.data[jum].nilai:=score(data2,giliran,false);
{               if (a=ma) and (b=mb) then
                  inc(order.data[jum].nilai,550);}
               data2:=temp;
             end;//move8
          end;//data.papan=4
          inc(r);
       end;//for b=0 to 7
       quicksort2(order,jum);
       ada:=jum>0;
       if g=1 then
       begin
          for a:=1 to jum do
          begin
//      	    a:=b;
            temp:=data2;
            e:=order.data[a].x;
            f:=order.data[a].y;
            c:=f shl 3 +e;
            move88(@temp.papan,c,e,f,giliran,temp.bl,temp.wh);
            putar2(@temp.papan,c,e,f);
            AI2(level-1,gilir+1,3-giliran,temp,nilai,alpha,beta,0,true);
            if not bisa then
            begin
               AI2(level-1,gilir,giliran,temp,nilai,alpha,beta,1,true);
	             if (nilai<beta) and (alpha<>aa) then
                 AI2(level-1,gilir,giliran,temp,nilai,aa,nilai,1,true)
            end else
            begin
   	       if  (nilai<beta) and (alpha<>aa) then
               begin
                 AI2(level-1,gilir+1,3-giliran,temp,nilai,aa,nilai,0,true)
               end;
            end;
            if isgo and (nilai<0) then begin
               exit;
            end;
            if nilai<beta then begin
               amax:=f;
               bmax:=e;
               beta:=nilai;
            end;
            if aa>=beta then
            begin
      	       break;
            end;
            alpha:=beta-1;
          end;//for b
       end//if g=1
       else
       for a:=jum downto 1 do
       begin
          temp:=data2;
          e:=order.data[a].x;
          f:=order.data[a].y;
          c:=f shl 3 +e;
   	  move88(@temp.papan,c,e,f,giliran,temp.bl,temp.wh);
          putar2(@temp.papan,c,e,f);
          AI2(level-1,gilir+1,3-giliran,temp,nilai,alpha,beta,0,true);
          if not bisa then
          begin
            AI2(level-1,gilir,giliran,temp,nilai,alpha,beta,1,true);
   	        if (nilai>alpha)  and (beta<>bb) then
               AI2(level-1,gilir,giliran,temp,nilai,nilai,bb,0,true);
            end else
            begin
	            if (nilai>alpha) and (beta<>bb) then
              begin
                 AI2(level-1,gilir+1,3-giliran,temp,nilai,nilai,bb,0,true);
              end;
            end;
            if isgo and (nilai>0) then begin
               exit;
            end;
            if nilai>alpha then begin
               alpha:=nilai;
               amax:=f;
               bmax:=e;
            end;
            if alpha>=bb then begin
					     break;
            end;
            beta:=alpha+1;
       end;//for b
     end else//if level<=orde ->tidak diorder!
     begin
        r:=0;
        e:=3-giliran;
        f:=gilir+1;
        c:=level-1;
        temp:=data2;
        if g=1 then
        begin
          for a:=0 to 7 do
          for b:=0 to 7 do
          begin
            if data2.papan[a,b]=4 then
            begin
              if move88(@data2.papan, r,b,a,giliran,data2.bl,data2.wh)=1 then
              begin
    	        putar2(@data2.papan,r,b,a);
                ada:=true;
                AI2(c,f,e,data2,nilai,alpha,beta,0,true);
                if not bisa then
                   AI2(c,gilir,giliran,data2,nilai,alpha,beta,1,true);
                data2:=temp;
                if isgo and (nilai<0) then
                begin
                  exit;
                end;
                if nilai<beta then begin
                   beta:=nilai;
                   amax:=a;
                   bmax:=b;
                   if alpha>=beta then
                   goto addt;
                end;
              end;//move8
            end;//data.papan=4
            inc(r);
          end;//for b=0 to 7
        end else
        for a:=0 to 7 do
        for b:=0 to 7 do
        begin
          if data2.papan[a,b]=4 then
          begin
             if move88(@data2.papan,r,b,a,giliran,data2.bl,data2.wh)=1 then
             begin
	        putar2(@data2.papan,r,b,a);
                ada:=true;
                AI2(c,f,e,data2,nilai,alpha,beta,0,true);
                if not bisa then
                   AI2(c,gilir,giliran,data2,nilai,alpha,beta,1,true);
                data2:=temp;
                if isgo and (nilai>0) then
                begin
                  exit;
                end;
                if nilai>alpha then begin
                  alpha:=nilai;
                  amax:=a;
                  bmax:=b;
                  if alpha>=beta then
                  goto addt;
                end;
             end;//move8
          end;//data.papan=4
          inc(r);
        end;//for b=0 to 7
     end;
addt:
      if ada then begin
      if g=1 then
        nilai:=beta
      else
        nilai:=alpha;
      if sk then begin
//         h:=hx(data2.papan);
{         if (nilai<>nnnn) and (nnnn<>35000) then begin
           inc(posi,n^.upper);
         end;}
         if (nilai>aa) and (nilai<bb) then
          addtable(table[h mod hashsize],h,nilai,nilai,level,amax,bmax)
           else
         if nilai<=aa then
           addtable(table[h mod hashsize],h,nilai,-33000,level,amax,bmax)
         else if nilai>=bb then
           addtable(table[h mod hashsize],h,33000,nilai,level,amax,bmax);
        end;
     end else begin
       if go=1 then begin
         if com=2 then nilai:=(data2.wh-data2.bl)*1 else nilai:=(data2.bl-data2.wh)*1;
         bisa:=true;
         inc(posi);
       end else
       bisa:=false;
     end;
 end;
end;

Procedure AI(la2,level,gilir,giliran:byte;var data2:tdata;var nilai:integer;var mx,my:byte;var bisa2:boolean;aa,bb:integer;go:byte;isgo2:boolean);
var temp:tdata;
//tt:tmatrix;
sukses:integer;
ada,adat,sk:boolean;
a,b,g,amax,bmax,e,f,r,jum:byte;
alpha,beta:integer;
order:torder;
n:ptable;
h:cardinal;
begin
{SR+}
//	n2:=la2-orde;
 bisa:=true;
 amax:=my;bmax:=mx;
 begin
     g:=gilir mod 2;
     alpha:=aa;
     beta:=bb;
     ada:=false;
//     order.pos:=0;
	jum:=0;
     n:=nil;
     adat:=false;
     if n=nil then begin
     r:=0;
     for a:=0 to 7 do
     for b:=0 to 7 do  begin
     if data2.papan[a,b]=4 then begin
       if move8(@data2.papan,r,b,a,giliran)=1 then begin
         inc(jum);
         order.data[jum].x:=b;
         order.data[jum].y:=a;
         if level>=orde then begin
           temp:=data2;
	    move88(@temp.papan,r,b,a,giliran,temp.bl,temp.wh);
            putar2(@temp.papan,r,b,a);
            AI2(2,gilir+1,3-giliran,temp,nilai,alpha,beta,0,true);
           order.data[jum].nilai:=nilai;
         end
       end;
     end;
          inc(r);
     end;
     end;
    if level>=orde then begin
      quicksort2(order,jum);
    end;
//    s:=3-giliran;
    for b:=jum downto 1 do begin
         if g=0 then
         a:=b else a:=jum-b+1;
         temp:=data2;
         e:=order.data[a].x;
         f:=order.data[a].y;
   	 move88(@temp.papan,(f shl 3)+e,e,f,giliran,temp.bl,temp.wh);
         putar2(@temp.papan,f shl 3+e,e,f);
//         if not form1.notimer1.checked and (timer>=abc2) then exit;
         ada:=true;
         isgo:=isgo2;
         AI2(level-1,gilir+1,3-giliran,temp,nilai,alpha,beta,0,true);
         if not bisa then begin
            AI2(level-1,gilir,giliran,temp,nilai,alpha,beta,1,true);
        	   if (b<>jum) and (nilai>alpha) and (level>1) and (beta<>bb) then
         	    AI2(level-1,gilir,giliran,temp,nilai,nilai,bb,0,true);
         end else begin
	   	   if (b<>jum) and (nilai>alpha) and (level>1) and (beta<>bb) then
         	    AI2(level-1,gilir+1,3-giliran,temp,nilai,nilai,bb,0,true);
         end;
         if g=1 then begin
            if isgo and (nilai<0) then begin
              my:=f;
              mx:=e;
              exit;
            end;
             if nilai<beta then begin
               beta:=nilai;
               amax:=f;
               bmax:=e;
             end;
             if aa>=beta then begin
               nilai:=beta;
               exit;
             end;
             alpha:=beta-1;
         end else begin
           if isgo and (nilai>0) then begin
              my:=f;
              mx:=e;
              exit;
            end;
             if nilai>alpha then begin
               alpha:=nilai;
               amax:=f;
               bmax:=e;
             end;
             if alpha>=bb then begin
                nilai:=alpha;
                exit;
             end;
             beta:=alpha+1
     end;
     end;
     if ada then begin
      if g=1 then
        nilai:=beta
      else
        nilai:=alpha;
      my:=amax;
      mx:=bmax;
{      if sk and not adat then begin
        addtable(table[h mod 1000],h,aa,bb,nilai);
      end;}
     end else begin
       if go=1 then begin
         if com=2 then nilai:=(data2.wh-data2.bl)*100 else nilai:=(data2.bl-data2.wh)*100;
         bisa:=true;
         inc(posi);
       end else
       bisa:=false;
     end;
 end;
end;
Procedure tampiljumlahbiji;
begin
    if com=2 then
    form1.label4.caption:=inttostr(data.bl) else
    form1.label4.caption:=inttostr(data.wh);
    if com=2 then
    form1.label5.caption:=inttostr(data.wh) else
    form1.label5.caption:=inttostr(data.bl);
    if giliran=2 then form1.statusbar1.panels[3].text:='White to move' else
 if  giliran=1 then form1.statusbar1.panels[3].text:='Black to move';
end;
Procedure messagegameover;
var h,p:byte;
begin
   h:=data.bl;
   p:=data.wh;
  try
   if ((com=2) and (h<p)) or ((com=1) and (p<h)) then begin
   form1.statusbar1.panels[3].text:='You lose'
//     messagedlg('You lose !',mtinformation,[mbok],0);
   end else
   if ((com=2) and (h>p)) or ((com=1) and (p>h)) then begin
   form1.statusbar1.panels[3].text:='You win'
  //   messagedlg('You win !',mtinformation,[mbok],0);
   end else
   if ((com=2) and (h=p)) or ((com=1) and (p=h)) then begin
   form1.statusbar1.panels[3].text:='Draw'
    // messagedlg('It''s Draw !',mtinformation,[mbok],0);
   end;
   finally
   end;
end;
procedure randommove(p:byte);
var temp2:array[1..15] of txy;
a,b,c:byte;sukses:boolean;
temp:tdata;
begin
 c:=1;
 for a:=0 to 7 do
 for b:=0 to 7 do begin
   temp:=data;
   move2(temp,sukses,b,a,p,true);
   if sukses then begin
     temp2[c].x:=b;
     temp2[c].y:=a;
     inc(c);
   end;
  end;
   a:=random(c-1)+1;
   move3(data,sukses,temp2[a].x,temp2[a].y,p);

end;
procedure hapustree;
var zz:integer;
begin
     zz:=0;
     while zz<=hashsize do begin
        deletetree(table[zz]);
        inc(zz);
     end;
end;
procedure hapustree2;
var zz:integer;
begin
     zz:=0;
     while zz<=50000 do begin
        deletetree2(table2[zz]);
        inc(zz);
     end;
end;

procedure env_gameover;
begin
        form1.statusbar1.panels[3].text:='Game Over';
        if giliran<>4 then messagegameover;
        giliran:=4;
end;

procedure env_cannotmove;
begin
          if com=2 then
                form1.statusbar1.panels[3].text:='Black can''t move'
          else
                 form1.statusbar1.panels[3].text:='White can''t move';
          form1.timer1.enabled:=false;
          form1.button1.enabled:=true;
          form1.label12.visible:=true;
{
          if com=2 then
                messagedlg('Black can''t move. White''s turn',mtinformation,[mbok],0)
          else
                messagedlg('White can''t move. Black''s turn',mtinformation,[mbok],0);
}
end;

function cekgameover:boolean;
var p,q:byte;
begin
        cekgameover:=true;
        if gameover(data,p,q) then begin
                env_gameover;
        end else
        if cannotmove(giliran,data,q) then begin
          env_cannotmove;
          giliran:=3-giliran;
          if not form1.notimer1.checked then
                form1.timer1.enabled:=true;
        end else
                cekgameover:=false;
end;


procedure aspiration_search(level,nilai:integer;var g:integer;var amax,bmax:byte);
var error:byte;
anu:boolean;
begin
        error:=10;
        hapustree;
        AI(level,level,0,giliran,data,g,amax,bmax,anu,nilai-error,nilai+error,0,false);
        if g<=nilai-error then begin
           hapustree;
           AI(level,level,0,giliran,data,g,amax,bmax,anu,-32000,g,0,false);
        end else
        if g>=nilai+error then begin
           hapustree;
           AI(level,level,0,giliran,data,g,amax,bmax,anu,g,32000,0,false);
        end;
//        g:=nilai;
end;

procedure setup_aspiration_search(var g:integer;var amax,bmax:byte);
var anu:boolean;
nilai:integer;
begin
      hapustree;
      if (level-4>=1) then
              AI(level-4,level-4,0,giliran,data,nilai,amax,bmax,anu,-32000,32000,0,false)
      else nilai:=0;
      aspiration_search(level,nilai,g,amax,bmax);
end;


procedure iterative_deepening(var g:integer;var amax,bmax:byte);
var upper,lower,tot:integer;
a2,b2,l:byte;anu:boolean;
begin
              jum:=0;pos:=0;abc:=0;
              if giliran=2 then lower:=timeputih else
              lower:=timehitam;
              l:=2;
              abc2:=(lower div ((64-(data.bl+data.wh))div 2 +1));
              abc2:=strtoint(form1.edit1.text);
              timer:=0;
              tot:=0;
              timer:=0;
              form1.caption:=inttostr(timer);
              repeat
                probcut:=true;
                a2:=amax;
                b2:=bmax;
                tot:=g;
                hapustree;
                if data.bl+data.wh+l>=56 then
                 AI(l,l,0,giliran,data,g,amax,bmax,anu,-32000,32000,0,false)
                else
                aspiration_search(l,tot,g,amax,bmax);
                jum:=pos;
                inc(l,2);
              until (timer>=abc2) or (data.bl+data.wh+l>=64);
              form1.caption:=inttostr(l);
              if timer>=abc2 then begin
                amax:=a2;
                bmax:=b2;
                g:=tot;
              end;//timer>=abc2
end;

procedure tform1.show_environment(g:integer;amax,bmax:byte);
var sukses:boolean;
begin
      if g>=0 then
                form1.statusbar1.Panels[0].text:='+'+inttostr(g) else
      form1.statusbar1.Panels[0].text:=inttostr(g);
      if ref=0 then form1.statusbar1.Panels[1].text:=inttostr(0)+' pos/sec' else
      form1.statusbar1.Panels[1].text:=inttostr(round(posi / ref *1000))+' pos/sec';
      form1.statusbar1.Panels[2].text:=inttostr(posi)+' positions';
      form1.statusbar1.Panels[5].text:=inttostr(ref)+' ms';
      move3(data,sukses,amax,bmax,giliran);
      updatebiji(data);
//      gambar(data,1);
      tampiljumlahbiji;
//      form1.Image1.repaint;
      //marklastmove(amax,bmax);

end;

procedure update_AI_setting(var l3:byte;ll:byte);
begin
 uppe:=3;
 l3:=la;
 orde:=3;
 if data.bl+data.wh>=24 then npc:=40;
 if data.bl+data.wh>=34 then npc:=48;
 if data.bl+data.wh>=40 then probcut:=false else probcut:=true;
 if (data.bl+data.wh >=42) and (la>=5) then level:=la+2;
 if (data.bl+data.wh >=ll) and (la>=5) then begin
   level:=(64-(data.bl+data.wh)+2);
   if kalah and (data.bl+data.wh<49) then level:=la;
   uppe:=7;
   l3:=10;
   orde:=7;
 end;

end;

procedure win_loss_draw(var g:integer;var amax,bmax:byte);
var anu:boolean;
begin
        orde:=8;
        AI(5,level,0,giliran,data,g,amax,bmax,anu,-32000,32000,0,true);
        if g<0 then begin
           g:=0;
	   amax:=100;
           bmax:=100;
	   kalah:=true;
           hapustree;
           AI(5,la,0,giliran,data,g,amax,bmax,anu,-32000,32000,0,true);
        end;
end;

procedure tform1.redraw;
begin

// gambargaris;
 gambar(data,0);
 if (showmove) and (com<>giliran) then showpossiblemove(giliran);
 if com<>giliran then marklastmove(lx,ly);
//image1.invalidate;

end;

procedure tthrid.terminated;
begin
  form1.redraw;
end;

procedure tthrid.execute;
const ll=46;
var
sukses,anu:boolean;
n,a,b,upper,lower,g,tot:integer;
p,q,amax,bmax,l:byte;
a2,b2,l3:byte;
begin
{$R-}
try
        jumta:=0;
        update_AI_setting(l3,ll);
        proses:=true;
        form1.undo1.enabled:=true;
        giliran:=3-giliran;
        tampiljumlahbiji;
        //gambar(data,1);
        if not cekgameover then
        begin
          posi:=0;
          ref:=gettickcount;
          g:=0;
          amax:=100;
          bmax:=100;
//          usob:=false;
          if (usob=false) or (data.bl+data.wh>30) or (loadfrombook=false) then
          begin
            if form1.notimer1.checked then
            begin
              hapustree;
              jumta:=0;
              if (data.bl+data.wh in [ll..48]) and not kalah then
                win_loss_draw(g,amax,bmax)
              else
              begin
                ttt:=1;
                totnode:=0;
                cutoff:=1;
                samenode:=0;notused:=0;
//                setup_aspiration_search(g,amax,bmax);
                AI(l3,level,0,giliran,data,g,amax,bmax,anu,-32000,32000,0,false);
                form1.caption:=inttostr(ttt)+'-'+inttostr(samenode)+'-'+inttostr(notused);
              end;
            end else//if notimer.checked
            begin
                iterative_deepening(g,amax,bmax);
            end;
          end;//if not opening book
          ref:=gettickcount-ref;
          form1.show_environment(g,amax,bmax);
          giliran:=3-giliran;
          if gameover(data,p,q) then begin
            env_gameover;
          end else begin
              ref:=gettickcount;
              while cannotmove(giliran,data,p) and not gameover(data,p,q) do
              begin
                update_ai_setting(l3,ll);
	        env_cannotmove;
                suspend;

                giliran:=3-giliran;
                ref:=gettickcount;
                posi:=0;
                fillchar(table,sizeof(table),0);
                hapustree;
                if form1.notimer1.checked then
                begin
                  if (data.bl+data.wh in [ll..48]) and not kalah then
                    win_loss_draw(g,amax,bmax)
              	  else
                    AI(l3,level,0,giliran,data,g,amax,bmax,anu,-32000,32000,0,false);
                end else
                begin
            	  iterative_deepening(g,amax,bmax);
                end;
                ref:=gettickcount-ref;
                form1.show_environment(g,amax,bmax);
                giliran:=3-giliran;
              end;//while cannotmove
              if gameover(data,p,q) then begin
                 env_gameover;
              end
          end;
          push(undo,data);
          form1.cursor:=crarrow;
      end;
finally
      form1.cursor:=crdefault;
      tampiljumlahbiji;
      proses:=false;
      lx:=amax;
      ly:=bmax;



end;
end;
procedure TForm1.Exit1Click(Sender: TObject);
begin
 close;
end;
Procedure newgame;
begin
 npc:=32;
 stateawal(data);
 form1.gambar(data,0);
 kalah:=false;
end;
Procedure uncheck;
begin
   form1.veryeasy1.checked:=false;
   form1.easy1.checked:=false;
   form1.normal1.checked:=false;
   form1.hard1.checked:=false;
   form1.veryhard1.checked:=false;
   form1.n12moves1.checked:=false;
end;
procedure TForm1.Easy1Click(Sender: TObject);
begin
 uncheck;
// lev:=2;
 easy1.checked:=true;
 level:=4;
  la:=4;
   form1.StatusBar1.Panels[4].text:=inttostr(level);
end;

procedure TForm1.Normal1Click(Sender: TObject);
begin
  uncheck;
//  lev:=3;
  normal1.checked:=true;
  level:=6;
  la:=6;
   form1.StatusBar1.Panels[4].text:=inttostr(level);
end;

procedure TForm1.Hard1Click(Sender: TObject);
begin
   uncheck;
//   lev:=4;
   hard1.checked:=true;
   level:=8;
   la:=8;
      form1.StatusBar1.Panels[4].text:=inttostr(level);
end;

procedure TForm1.About1Click(Sender: TObject);
var a:taboutbox;
begin
  a:=taboutbox.create(self);
  a.showmodal;
end;

procedure TForm1.Undo1Click(Sender: TObject);
begin
if not proses then begin
 data:=pop(undo);
 lx:=100;ly:=100;
 level:=la;
 redomove1.enabled:=true;
 tampiljumlahbiji;
 if empty(undo) then undo1.enabled:=false;
 gambar(data,1);
 dec(tottime,lastref);
 if (com<>3) then giliran:=3-com else giliran:=3-giliran;
 if showmove then
 showpossiblemove(giliran);
end;
end;
procedure emptypanel;
begin
 form1.statusbar1.Panels[0].text:='0';
 form1.statusbar1.Panels[1].text:='0';
  form1.statusbar1.Panels[2].text:='0';
end;
procedure TForm1.AsBlack1Click(Sender: TObject);
begin
if not proses then begin
 newgame;
// fillchar(tpatt,sizeof(tpatt),0);
// fillchar(tpatt2,sizeof(tpatt2),0);
 if not notimer1.checked then
 writetime;
 timeputih:=lasttp;
 timehitam:=lastth;
 emptypanel;
 giliran:=1;
 com:=2;
 level:=la;
 initstack(undo);
 push(undo,data);
 tampiljumlahbiji;
 label2.caption:='Player   :';
 label3.caption:='Computer :';
 gambar(data,1);
 if showmove then
 showpossiblemove(giliran);
 stateawal(data);
end;
end;

procedure TForm1.AsWhite1Click(Sender: TObject);
begin
if not proses then begin
 newgame;
// fillchar(tpatt,sizeof(tpatt),0);
// fillchar(tpatt2,sizeof(tpatt2),0);

 timeputih:=lasttp;
 timehitam:=lastth;
 if not notimer1.checked then
 writetime;
 randomize;
 emptypanel;
 com:=1;
 giliran:=1;
 level:=la;
{ AI(level,0,giliran,data,n,amax,bmax,anu);
 move(data,sukses,amax,bmax,giliran,false);}
 randommove(giliran);
 giliran:=2;
 tampiljumlahbiji;
 label2.caption:='Player        :';
 label3.caption:='Computer :';
 initstack(undo);
 push(undo,data);
 gambar(data,1);
{marklastmove(amax,bmax);}
 if showmove then
 showpossiblemove(giliran);
end;
end;
procedure TForm1.FormMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
  var sukses:boolean;
  a,b:byte;
  t:pmatrix;
  p:tmatrix;
begin
if button1.enabled then exit;
 if not proses and (com<>3) then begin
   redomove1.enabled:=false;
   x:=(x-kiri) div size;
   y:=(y-atas) div size;
   if terbalik then x:=7-x;
   sukses:=false;
   p:=data.papan;
   data3:=@p;
   move2(data,sukses,x,y,giliran,false);
   if sukses then begin
   move88(@data.papan,y*8+x,x,y,giliran,data.bl,data.wh);
   putar(data,x,y);
   	a:=1;
		form1.cursor:=crhourglass;

 gambargaris;
 gambar(data,0);


   	thrid:=tthrid.create(x,y);
      form1.cursor:=crarrow;

  	end;

 end else if com=3 then begin
   x:=(x-kiri) div size;
   y:=(y-atas) div size;
   if terbalik then x:=7-x;
   move2(data,sukses,x,y,giliran,true);
   if sukses then begin
{   if form1.ya.checked then
   addtobook(x,y);}
   move88(@data.papan,y*8+x,x,y,giliran,data.bl,data.wh);
   putar2(@data.papan,y*8+x,x,y);
//   putar(data,x,y);
//    move3(data,sukses,x,y,giliran);
     giliran:=3-giliran;
     if gameover(data,a,b) then begin
          form1.statusbar1.panels[1].text:='Game Over';
          if giliran<>4 then messagegameover;
          giliran:=4;
     end else if cannotmove(giliran,data,a) then begin
       if giliran=1 then form1.statusbar1.panels[3].text:='Black can''t move' else
          form1.statusbar1.panels[3].text:='White can''t move';
       if giliran=1 then messagedlg('Black can''t move. White''s turn',mtinformation,[mbok],0) else
          messagedlg('White can''t move. Black''s turn',mtinformation,[mbok],0);
       giliran:=3-giliran;
     end;
     gambar(data,1);
     tampiljumlahbiji;
     if showmove then showpossiblemove(giliran);
   end;
   undo1.enabled:=true;
 push(undo,data);
 end;
end;

procedure TForm1.VeryHard1Click(Sender: TObject);
begin
 uncheck;
// lev:=5;
 veryhard1.checked:=true;
 level:=10;
 la:=10;
  form1.StatusBar1.Panels[4].text:=inttostr(level);
end;

procedure TForm1.VeryEasy1Click(Sender: TObject);
begin
 uncheck;
// lev:=1;
 veryeasy1.checked:=true;
 level:=2;
 la:=2;
 form1.StatusBar1.Panels[4].text:=inttostr(level);
end;

procedure TForm1.RedoMove1Click(Sender: TObject);
begin
if not proses then begin
 inc(undo.pos);
  lx:=100;ly:=100;
 data:=undo.isi[undo.pos];
 if undo.pos=undo.top then redomove1.enabled:=false;
 undo1.enabled:=true;
 gambar(data,1);
 tampiljumlahbiji;
 if com<>3 then giliran:=3-com else giliran:=3-giliran;
 if showmove then
 showpossiblemove(giliran);
end;
end;

procedure TForm1.Show1Click(Sender: TObject);
begin
 show1.checked:=not(show1.checked);
 showmove:=show1.checked;
 if showmove then showpossiblemove(giliran) else gambar(data,1);
end;

procedure TForm1.Save1Click(Sender: TObject);
var temp:tfile;
fname:string;
begin
if savedialog1.execute then begin
  fname:=savedialog1.filename;
  if uppercase(copy(fname,length(fname)-2,3))<>uppercase('sav') then fname:=fname+'.sav';
  {$I-}
  assignfile(f,fname);
  rewrite(f,1);
  temp.data:=data;
  temp.timehitam:=timehitam;
  temp.timeputih:=timeputih;
  temp.time:=time;
  temp.com:=com;
  temp.undo:=undo;
  temp.giliran:=giliran;
  blockwrite(f,temp,sizeof(temp));
  {$I+}
end;
end;
procedure uncheck2;
begin
with form1 do begin
 notimer1.checked:=false;
 n5.checked:=false;
 n2min.checked:=false;
 n10.checked:=false;
 n15.checked:=false;
 n30.checked:=false;
 n1.checked:=false;
end;
end;

procedure TForm1.Load1Click(Sender: TObject);
var temp:tfile;
begin
  if opendialog1.execute then begin
  	kalah:=false;
    {$I-}
    fname:=opendialog1.filename;
    if uppercase(copy(fname,length(fname)-2,3))<>uppercase('sav') then fname:=fname+'.sav';
    assignfile(f,fname);
    reset(f,1);
    if ioresult=0 then begin
      blockread(f,temp,sizeof(temp));
      data:=temp.data;
      com:=temp.com;
      undo:=temp.undo;
    if empty(undo) then undo1.enabled:=false else
      undo1.enabled:=true;
      giliran:=temp.giliran;
      gambar(data,1);
      timehitam:=temp.timehitam;
      timeputih:=temp.timeputih;
      time:=temp.time;
      if (timehitam=0) and (timeputih=0) then form1.notimer1.checked:=true else begin
      uncheck2;
      case time of
       1: form1.n2min.checked:=true;
       2: form1.N5.checked:=true;
       3: form1.N10.checked:=true;
       4: form1.n15.checked:=true;
       5: form1.N3.checked:=true;
       6: form1.n1hr.checked:=true;
      end;
      form1.Notimer1.checked:=false;
      end;
      tampiljumlahbiji;
      if showmove then showpossiblemove(giliran);
    end;
  end;
  {$I+}
end;

procedure TForm1.TwoClick(Sender: TObject);
begin
if not proses then begin
 com:=3;
 emptypanel;
 stateawal(data);
 giliran:=1;
 tampiljumlahbiji;
 label2.caption:='Player 1   :';
 label3.caption:='Player 2   :';
 gambar(data,1);
initstack(undo);
 push(undo,data);
 if showmove then showpossiblemove(giliran);
 end;
end;


procedure TForm1.Timer1Timer(Sender: TObject);
begin
 inc(long);
end;



procedure TForm1.UseOpeningBook1Click(Sender: TObject);
begin
 usob:=not usob;
 if not adaob then usob:=false;
 UseOpeningBook1.checked:=usob;
end;


procedure TForm1.SwitchSide1Click(Sender: TObject);
begin
if not proses and (com in [1,2]) then begin
   redomove1.enabled:=false;
   com:=3-com;
   giliran:=3-giliran;
   thrid:=tthrid.create(0,0);
end else
if com=3 then begin
	giliran:=3-giliran;
   gambar(data,1);
   showpossiblemove(giliran);
end;
end;
procedure TForm1.N5Click(Sender: TObject);
begin
if data.bl+data.wh=4 then begin
 timeputih:=60*5;
 time:=2;
 timehitam:=60*5;
 lasttp:=60*5;
 lastth:=60*5;
 writetime;
 uncheck2;
 n5.checked:=true;
 notimer:=false;
end;
end;

procedure TForm1.N10Click(Sender: TObject);
begin
if data.bl+data.wh=4 then begin
 timeputih:=60*10;
 time:=3;
 timehitam:=60*10;
 lasttp:=60*10;
 lastth:=60*10;
 writetime;
 uncheck2;
 n10.checked:=true;
end;
end;

procedure TForm1.N15Click(Sender: TObject);
begin
if data.bl+data.wh=4 then begin
 timeputih:=60*15;
 time:=4;
 timehitam:=60*15;
 lasttp:=60*15;
 lastth:=60*15;
 writetime;
 uncheck2;
 n15.checked:=true;
end;
end;

procedure TForm1.N30Click(Sender: TObject);
begin
if data.bl+data.wh=4 then begin
 time:=5;
 timeputih:=60*30;
 timehitam:=60*30;
 lasttp:=60*30;
 lastth:=60*30;
 writetime;
 uncheck2;
 n30.checked:=true;
end;
end;

procedure TForm1.N1hrClick(Sender: TObject);
begin
if data.bl+data.wh=4 then begin
 time:=6;
 timeputih:=60*60;
 timehitam:=60*60;
 lasttp:=60*60;
 lastth:=60*60;
 writetime;
 uncheck2;
 n1.checked:=true;
end;
end;

procedure TForm1.Timer2Timer(Sender: TObject);
begin
 if not notimer1.checked then begin
   {if giliran=1 then dec(timehitam,1);
   if giliran=2 then dec(timeputih,1);}
   writetime;
   if (timehitam=0) or (timeputih=0)then begin
     giliran:=4;
     timer2.enabled:=false;
     if (com=2) and (timehitam=0) then messagedlg('Time is up. You lose',mtinformation,[mbok],0) else
     if (com=1) and (timeputih=0) then messagedlg('Time is up. You lose',mtinformation,[mbok],0);
   end;
   inc(timer);
 end;
end;

procedure TForm1.Notimer1Click(Sender: TObject);
begin
 uncheck2;
 time:=0;
 notimer1.checked:=true;
 statusbar1.Panels[4].text:='';
 statusbar1.Panels[5].text:='';
end;

procedure TForm1.N2minClick(Sender: TObject);
begin
 if data.bl+data.wh=4 then begin
 timeputih:=60*2;
 time:=1;
 timehitam:=60*2;
 lasttp:=60*2;
 lastth:=60*2;
 writetime;
 uncheck2;
 n2min.checked:=true;
end;
end;

procedure TForm1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   savedialog1.free;
      opendialog1.free;
   hapustree;
   g.free;
   gh.free;
   closefile(fopening);
end;


procedure TForm1.InvertDisc1Click(Sender: TObject);
begin
  terbalik:=not terbalik;
  gambar(data,1);
  if showmove then showpossiblemove(giliran);
end;

procedure TForm1.N12Moves1Click(Sender: TObject);
begin
 uncheck;
// lev:=5;
 n12moves1.checked:=true;
 level:=12;
 la:=12;
  form1.StatusBar1.Panels[4].text:=inttostr(level);
end;

procedure TForm1.FormActivate(Sender: TObject);
begin
  redraw;
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
  button1.enabled:=false;label12.visible:=false;
  gambar(data,1);
  thrid.resume;
end;

end.


