unit Main;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.StdCtrls,
  FMX.Controls.Presentation, FMX.Edit, FMX.Objects, FMX.Colors;

type
  TForm1 = class(TForm)
    ToolBar1: TToolBar;
    Label1: TLabel;
    Label2: TLabel;
    TrackBar1: TTrackBar;
    TrackBar2: TTrackBar;
    TrackBar3: TTrackBar;
    TrackBar4: TTrackBar;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Edit1: TEdit;
    Button1: TButton;
    Edit2: TEdit;
    Label7: TLabel;
    Button2: TButton;
    Label8: TLabel;
    ColorButton1: TColorButton;
    procedure TrackBar1Change(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.fmx}

function IntToBin2(Value: Integer): string;
var
  i, pol: Integer;
begin
  Result:= '';
  for i := 1 to Value do
  begin
    pol:= Value div 2;
    Result:= IntToStr(Value - pol * 2) + Result;
    Value:= pol;
    if pol = 0 then
      Break;
  end;
end;

function ARGB(const A, R, G, B : Byte) : TAlphaColor;
begin
 Result := B + G SHL 8 + R SHL 16 + A SHL 24;
end;

procedure TForm1.Button1Click(Sender: TObject);
var i:integer;
    word : string; outword : string;
begin
  word := Edit1.Text;
  outword := '';
  for i:=1 to Length(word) do
  begin
    outword := outword + Ord(word[i]).ToString + #13#10;
  end;
  ShowMessage(outword);
end;

procedure TForm1.Button2Click(Sender: TObject);
var s : string;
    spl : TArray<string>;
    i : integer;
    sout : string;
begin
  s := Edit2.Text;
  sout := '';
  spl:=s.Split([' ']);
  for i:=0 to Length(spl)-1 do
  begin
    sout := sout + Char(Integer.Parse(spl[i])) + #13#10;
  end;
  ShowMessage(sout);
end;

procedure TForm1.TrackBar1Change(Sender: TObject);
begin

  ColorButton1.Color :=  ARGB(Round(Trackbar1.Value), Round(Trackbar2.Value),
  Round(Trackbar3.Value), Round(Trackbar4.Value));
  Label8.Text := 'R=' + Round(Trackbar2.Value).ToString + '  ' + IntToBin2(Round(Trackbar2.Value)) + #13#10 + 'G=' +
    Round(Trackbar3.Value).ToString + '  ' + IntToBin2(Round(Trackbar3.Value)) +  #13#10 + 'B=' + Round(Trackbar4.Value).ToString
    + '  ' + IntToBin2(Round(Trackbar4.Value));
end;

end.
