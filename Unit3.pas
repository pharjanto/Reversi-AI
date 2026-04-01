unit Unit3;

interface

uses Windows, SysUtils, Classes, Graphics, Forms, Controls, StdCtrls,
  Buttons, ExtCtrls;

type
  TAboutBox = class(TForm)
    Panel1: TPanel;
    ProductName: TLabel;
    Copyright: TLabel;
    OKButton: TButton;
    Label1: TLabel;
    Label2: TLabel;
    procedure OKButtonClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  AboutBox: TAboutBox;
  nama:string;

implementation

{$R *.DFM}

procedure TAboutBox.OKButtonClick(Sender: TObject);
begin
 modalresult:=mrok;
end;

procedure TAboutBox.FormCreate(Sender: TObject);
var a,b:integer;
begin
  randseed:=57823;
  nama:='∞#Æ∆ùX[‰ç/8û‚)';
  for a:=1 to length(nama) do nama[a]:=chr(ord(nama[a])-random(200));
  copyright.caption:='Created by '+nama;

end;

end.

