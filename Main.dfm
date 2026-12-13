object MainForm: TMainForm
  Left = 0
  Top = 0
  Caption = 'Delphi 13 Florence - VCL Pastel Blue Style Demo'
  ClientHeight = 720
  ClientWidth = 1080
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Segoe UI'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object HeaderPanel: TPanel
    Left = 0
    Top = 0
    Width = 1080
    Height = 56
    Align = alTop
    BevelOuter = bvNone
    Caption = ''
    TabOrder = 0
    object HeaderLabel: TLabel
      Left = 16
      Top = 18
      Width = 300
      Height = 21
      Caption = 'Soft Pastel Blue VCL Style'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 56
    Width = 1080
    Height = 625
    ActivePage = TabSheetButtons
    Align = alClient
    TabOrder = 1
    object TabSheetButtons: TTabSheet
      Caption = 'Buttons && Inputs'
      object GroupBox1: TGroupBox
        Left = 16
        Top = 16
        Width = 520
        Height = 272
        Caption = 'Buttons & Inputs'
        TabOrder = 0
        object Label1: TLabel
          Left = 16
          Top = 88
          Width = 24
          Height = 13
          Caption = 'Edit:'
        end
        object Label2: TLabel
          Left = 16
          Top = 136
          Width = 38
          Height = 13
          Caption = 'Combo:'
        end
        object Button1: TButton
          Left = 16
          Top = 24
          Width = 120
          Height = 25
          Caption = 'Normal Button'
          TabOrder = 0
        end
        object Button2: TButton
          Left = 152
          Top = 24
          Width = 120
          Height = 25
          Caption = 'Default Button'
          Default = True
          TabOrder = 1
        end
        object Button3: TButton
          Left = 288
          Top = 24
          Width = 120
          Height = 25
          Caption = 'Disabled Button'
          Enabled = False
          TabOrder = 2
        end
        object BitBtn1: TBitBtn
          Left = 16
          Top = 64
          Width = 120
          Height = 25
          Caption = 'BitBtn'
          TabOrder = 3
        end
        object Edit1: TEdit
          Left = 16
          Top = 107
          Width = 392
          Height = 21
          TabOrder = 4
          Text = 'Sample text input'
        end
        object ComboBox1: TComboBox
          Left = 16
          Top = 155
          Width = 392
          Height = 21
          Style = csDropDownList
          TabOrder = 5
        end
        object SpinEdit1: TSpinEdit
          Left = 16
          Top = 203
          Width = 121
          Height = 22
          MaxValue = 0
          MinValue = 0
          TabOrder = 6
          Value = 10
        end
      end
      object GroupBox2: TGroupBox
        Left = 16
        Top = 304
        Width = 520
        Height = 120
        Caption = 'Options'
        TabOrder = 1
        object CheckBox1: TCheckBox
          Left = 16
          Top = 32
          Width = 150
          Height = 17
          Caption = 'Enabled checkbox'
          TabOrder = 0
        end
        object CheckBox2: TCheckBox
          Left = 16
          Top = 56
          Width = 150
          Height = 17
          Caption = 'Checked checkbox'
          Checked = True
          State = cbChecked
          TabOrder = 1
        end
        object RadioButton1: TRadioButton
          Left = 208
          Top = 32
          Width = 113
          Height = 17
          Caption = 'Option A'
          Checked = True
          TabOrder = 2
          TabStop = True
        end
        object RadioButton2: TRadioButton
          Left = 208
          Top = 56
          Width = 113
          Height = 17
          Caption = 'Option B'
          TabOrder = 3
        end
      end
      object Memo1: TMemo
        Left = 560
        Top = 16
        Width = 488
        Height = 408
        Lines.Strings = (
          'This is a TMemo with multi-line text.'
          'Styled with soft pastel blue colors.')
        ScrollBars = ssBoth
        TabOrder = 2
      end
    end
    object TabSheetLists: TTabSheet
      Caption = 'Lists & Navigation'
      ImageIndex = 1
      object ListBox1: TListBox
        Left = 16
        Top = 16
        Width = 256
        Height = 200
        ItemHeight = 13
        TabOrder = 0
      end
      object ListView1: TListView
        Left = 288
        Top = 16
        Width = 360
        Height = 200
        Columns = <>
        TabOrder = 1
        ViewStyle = vsReport
      end
      object TreeView1: TTreeView
        Left = 16
        Top = 232
        Width = 256
        Height = 192
        Indent = 19
        TabOrder = 2
      end
      object ScrollBar1: TScrollBar
        Left = 288
        Top = 232
        Width = 360
        Height = 17
        LargeChange = 10
        Min = 0
        PageSize = 0
        TabOrder = 3
      end
      object Label3: TLabel
        Left = 288
        Top = 264
        Width = 43
        Height = 13
        Caption = 'ScrollBar:'
      end
    end
    object TabSheetData: TTabSheet
      Caption = 'Data'
      ImageIndex = 2
      object StringGrid1: TStringGrid
        Left = 16
        Top = 16
        Width = 1032
        Height = 408
        TabOrder = 0
      end
    end
    object TabSheetFeedback: TTabSheet
      Caption = 'Feedback'
      ImageIndex = 3
      object ProgressBar1: TProgressBar
        Left = 16
        Top = 16
        Width = 640
        Height = 17
        TabOrder = 0
      end
      object TrackBar1: TTrackBar
        Left = 16
        Top = 56
        Width = 640
        Height = 45
        TabOrder = 1
      end
      object ToolBar1: TToolBar
        Left = 16
        Top = 120
        Width = 640
        Height = 29
        ButtonHeight = 21
        ButtonWidth = 65
        Caption = 'ToolBar1'
        ShowCaptions = True
        TabOrder = 2
        object ToolButton1: TToolButton
          Left = 0
          Top = 0
          Caption = 'New'
        end
        object ToolButton2: TToolButton
          Left = 65
          Top = 0
          Caption = 'Open'
        end
        object ToolButton3: TToolButton
          Left = 130
          Top = 0
          Caption = 'Save'
        end
      end
      object Panel1: TPanel
        Left = 16
        Top = 168
        Width = 640
        Height = 80
        Caption = ''
        TabOrder = 3
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 681
    Width = 1080
    Height = 39
    Panels = <>
    SimplePanel = True
  end
  object MainMenu1: TMainMenu
    Left = 992
    Top = 16
    object File1: TMenuItem
      Caption = '&File'
      object New1: TMenuItem
        Caption = '&New'
      end
      object Open1: TMenuItem
        Caption = '&Open'
      end
      object Exit1: TMenuItem
        Caption = 'E&xit'
        OnClick = Exit1Click
      end
    end
    object EditMenu: TMenuItem
      Caption = '&Edit'
      object Copy1: TMenuItem
        Caption = '&Copy'
      end
      object Paste1: TMenuItem
        Caption = '&Paste'
      end
    end
  end
end
