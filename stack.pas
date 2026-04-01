unit stack;
interface
const
 maxstack=62;

 type tmatrix=array[0..7,0..7] of byte;
       type  pmatrix=^tmatrix;
type
  tdata=record
    bl,wh:byte;
    papan:tmatrix
  end;
  pdata=^tdata;
  datatype=tdata;
 stacktype=record
                 Isi: array[1..maxstack] of datatype;
                 top,pos:word;
 end;
Function jumelemen(s:stacktype):integer;
Function full(s:stacktype):boolean;
Function empty(s:stacktype):boolean;
Function pop(var s:stacktype):datatype;
Function top(var s:stacktype):datatype;
Procedure push(var s:stacktype;data:datatype);
Procedure initstack(var s:stacktype);
implementation
Function jumelemen(s:stacktype):integer;
begin
 jumelemen:=s.top;
end;
Function full;
begin
 full:=(s.top=maxstack);
end;
Function empty;
begin
 empty:=(s.pos=1);
end;
Function pop;
begin
 s.pos:=s.pos-1;
 pop:=s.isi[s.pos];
end;
Procedure push;
begin
 if s.top=s.pos then begin
   s.top:=s.top+1;
   inc(s.pos);
   s.isi[s.top]:=data;
 end else begin
   inc(s.pos);
   s.isi[s.pos]:=data;
   s.top:=s.pos;
 end;
end;
Procedure initstack;
begin
 s.top:=0;
 s.pos:=0;
end;
Function top;
begin
 top:=s.isi[s.top];
end;
end.
