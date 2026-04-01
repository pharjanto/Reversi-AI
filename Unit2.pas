unit Unit2;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, StdCtrls;

type
  TForm2 = class(TForm)
    sg: TStringGrid;
    Button1: TButton;
    Button2: TButton;
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form2: TForm2;

implementation
uses unit1;
{$R *.DFM}
Procedure showstat;
begin

end;
procedure TForm2.FormCreate(Sender: TObject);
var a:byte;
begin
 sg.Cells[0,0]:='Level:';
 sg.Cells[1,0]:='   Games:';
 sg.Cells[2,0]:='    Won:';
 sg.Cells[3,0]:='    Lost:';
 sg.Cells[4,0]:='    Draw:';
 sg.Cells[5,0]:='    % Winning ';
 sg.Cells[0,1]:='Beginner';
 sg.Cells[0,2]:='Novice';
 sg.Cells[0,3]:='Intermediate';
 sg.Cells[0,4]:='Advance';
 sg.Cells[0,5]:='Expert';
 sg.Cells[0,6]:='Master';
 sg.Cells[0,7]:='Grand Master';
 sg.Cells[0,8]:='Super GM';
 for a:=1 to 8 do begin
   sg.cells[1,a]:='       '+inttostr(sta[a].won+sta[a].lost+sta[a].draw);
   sg.cells[2,a]:='       '+inttostr(sta[a].won);
   sg.cells[3,a]:='       '+inttostr(sta[a].lost);
   sg.cells[4,a]:='       '+inttostr(sta[a].draw);
   if sta[a].won+sta[a].lost+sta[a].draw>0 then
   sg.cells[5,a]:='       '+inttostr(round((sta[a].won/(sta[a].won+sta[a].lost+sta[a].draw))*100))+' %' else
   sg.cells[5,a]:='       '+'0 %';
 end;
end;

procedure TForm2.Button1Click(Sender: TObject);
begin
 modalresult:=mrok;
end;

procedure TForm2.Button2Click(Sender: TObject);
var a:byte;
begin
 fillchar(sta,sizeof(sta),0);
// sg.Cells[5,0]:='Draw:';
sg.Cells[0,0]:='Level:';
 sg.Cells[1,0]:='  Games:';
 sg.Cells[2,0]:='   Won:';
 sg.Cells[3,0]:='   Lost:';
 sg.Cells[4,0]:='   Draw:';
 sg.Cells[5,0]:='   % Winning ';
 sg.Cells[0,1]:='Beginner';
 sg.Cells[0,2]:='Novice';
 sg.Cells[0,3]:='Intermediate';
 sg.Cells[0,4]:='Advance';
 sg.Cells[0,5]:='Expert';
 sg.Cells[0,6]:='Master';
 sg.Cells[0,7]:='Grand Master';
 sg.Cells[0,8]:='Super GM';
 for a:=1 to 8 do begin
   sg.cells[1,a]:='       '+inttostr(sta[a].won+sta[a].lost+sta[a].draw);
   sg.cells[2,a]:='       '+inttostr(sta[a].won);
   sg.cells[3,a]:='       '+inttostr(sta[a].lost);
   sg.cells[4,a]:='       '+inttostr(sta[a].draw);
   if sta[a].won+sta[a].lost+sta[a].draw>0 then
   sg.cells[5,a]:='       '+inttostr(round((sta[a].won/(sta[a].won+sta[a].lost+sta[a].draw))*100))+' %' else
   sg.cells[5,a]:='       '+'0 %';
 end;
end;

end.
