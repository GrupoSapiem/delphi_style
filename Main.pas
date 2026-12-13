unit Main;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ExtCtrls,
  Vcl.Menus, Vcl.ToolWin, Vcl.Grids, Vcl.Samples.Spin, Vcl.CheckLst, Vcl.Buttons;

type
  TMainForm = class(TForm)
    HeaderPanel: TPanel;
    HeaderLabel: TLabel;
    PageControl1: TPageControl;
    TabSheetButtons: TTabSheet;
    TabSheetLists: TTabSheet;
    TabSheetData: TTabSheet;
    TabSheetFeedback: TTabSheet;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    BitBtn1: TBitBtn;
    Edit1: TEdit;
    Memo1: TMemo;
    ComboBox1: TComboBox;
    SpinEdit1: TSpinEdit;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    ListBox1: TListBox;
    ListView1: TListView;
    TreeView1: TTreeView;
    ScrollBar1: TScrollBar;
    StringGrid1: TStringGrid;
    ProgressBar1: TProgressBar;
    TrackBar1: TTrackBar;
    StatusBar1: TStatusBar;
    MainMenu1: TMainMenu;
    File1: TMenuItem;
    New1: TMenuItem;
    Open1: TMenuItem;
    Exit1: TMenuItem;
    EditMenu: TMenuItem;
    Copy1: TMenuItem;
    Paste1: TMenuItem;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    Panel1: TPanel;
    Label3: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure TrackBar1Change(Sender: TObject);
    procedure ScrollBar1Change(Sender: TObject);
    procedure Exit1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  MainForm: TMainForm;

implementation

{$R *.dfm}

procedure TMainForm.FormCreate(Sender: TObject);
var
  I: Integer;
  Node: TTreeNode;
begin
  Caption := 'Delphi 13 Florence - VCL Pastel Blue Style Demo';
  HeaderLabel.Caption := 'Soft Pastel Blue VCL Style - Common Controls Demo';
  StatusBar1.SimpleText := 'Style: Pastel Blue (derived from Aqua Light Slate)';

  // Buttons & Inputs
  Button1.Caption := 'Normal Button';
  Button2.Caption := 'Default Button';
  Button3.Caption := 'Disabled Button';
  Button3.Enabled := False;
  BitBtn1.Caption := 'BitBtn';
  Edit1.Text := 'Sample text input';
  Memo1.Lines.Clear;
  Memo1.Lines.Add('This is a TMemo with multi-line text.');
  Memo1.Lines.Add('Styled with soft pastel blue colors.');
  ComboBox1.Items.Clear;
  ComboBox1.Items.Add('Option 1');
  ComboBox1.Items.Add('Option 2');
  ComboBox1.Items.Add('Option 3');
  ComboBox1.ItemIndex := 0;
  SpinEdit1.Value := 10;
  CheckBox1.Caption := 'Enabled checkbox';
  CheckBox2.Caption := 'Checked checkbox';
  CheckBox2.Checked := True;
  RadioButton1.Caption := 'Option A';
  RadioButton2.Caption := 'Option B';
  RadioButton1.Checked := True;
  GroupBox1.Caption := 'Buttons & Inputs';
  GroupBox2.Caption := 'Options';
  Label1.Caption := 'Edit:';
  Label2.Caption := 'Combo:';

  // Lists
  ListBox1.Items.Clear;
  for I := 1 to 8 do
    ListBox1.Items.Add('List item ' + IntToStr(I));
  ListBox1.ItemIndex := 0;

  ListView1.ViewStyle := vsReport;
  ListView1.Columns.Clear;
  with ListView1.Columns.Add do
  begin
    Caption := 'Name';
    Width := 120;
  end;
  with ListView1.Columns.Add do
  begin
    Caption := 'Value';
    Width := 150;
  end;
  ListView1.Items.Clear;
  with ListView1.Items.Add do
  begin
    Caption := 'Item 1';
    SubItems.Add('Value A');
  end;
  with ListView1.Items.Add do
  begin
    Caption := 'Item 2';
    SubItems.Add('Value B');
  end;
  with ListView1.Items.Add do
  begin
    Caption := 'Item 3';
    SubItems.Add('Value C');
  end;

  TreeView1.Items.Clear;
  Node := TreeView1.Items.Add(nil, 'Root');
  TreeView1.Items.AddChild(Node, 'Child 1');
  TreeView1.Items.AddChild(Node, 'Child 2');
  TreeView1.Items.AddChild(Node, 'Child 3');
  TreeView1.Items.AddChild(TreeView1.Items.Item[1], 'Sub-child');
  Node.Expanded := True;

  ScrollBar1.Min := 0;
  ScrollBar1.Max := 100;
  ScrollBar1.Position := 30;

  // Data
  StringGrid1.ColCount := 4;
  StringGrid1.RowCount := 6;
  StringGrid1.Cells[0,0] := 'Column 1';
  StringGrid1.Cells[1,0] := 'Column 2';
  StringGrid1.Cells[2,0] := 'Column 3';
  StringGrid1.Cells[3,0] := 'Column 4';
  for I := 1 to 5 do
  begin
    StringGrid1.Cells[0,I] := 'Row' + IntToStr(I);
    StringGrid1.Cells[1,I] := 'Data ' + IntToStr(I);
    StringGrid1.Cells[2,I] := IntToStr(I * 10);
    StringGrid1.Cells[3,I] := 'Info';
  end;

  // Feedback
  ProgressBar1.Min := 0;
  ProgressBar1.Max := 100;
  ProgressBar1.Position := 65;
  TrackBar1.Min := 0;
  TrackBar1.Max := 100;
  TrackBar1.Position := 65;
  TrackBar1.OnChange := TrackBar1Change;
  ScrollBar1.OnChange := ScrollBar1Change;

  ToolButton1.Caption := 'New';
  ToolButton2.Caption := 'Open';
  ToolButton3.Caption := 'Save';
  Panel1.Caption := '';
  Label3.Caption := 'ToolBar:';
end;

procedure TMainForm.TrackBar1Change(Sender: TObject);
begin
  ProgressBar1.Position := TrackBar1.Position;
  StatusBar1.SimpleText := 'Progress: ' + IntToStr(TrackBar1.Position) + '%';
end;

procedure TMainForm.ScrollBar1Change(Sender: TObject);
begin
  StatusBar1.SimpleText := 'Scroll position: ' + IntToStr(ScrollBar1.Position);
end;

procedure TMainForm.Exit1Click(Sender: TObject);
begin
  Close;
end;

end.
