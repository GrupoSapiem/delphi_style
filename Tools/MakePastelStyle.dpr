program MakePastelStyle;

{$APPTYPE CONSOLE}

uses
  System.SysUtils,
  Winapi.Windows,
  Vcl.Graphics,
  Vcl.StyleBitmap,
  Vcl.StyleAPI;

const
  CanvasColor     = TColor($00FFFAF5);
  SurfaceColor    = TColor($00FDF4EA);
  CardColor       = TColor($00FFFFFF);
  ButtonNormal    = TColor($00FCEEDC);
  ButtonHot       = TColor($00FAE5CB);
  ButtonPressed   = TColor($00F4D9B7);
  ButtonDisabled  = TColor($00FAF4ED);
  BorderColor     = TColor($00E8CCA9);
  SelectionColor  = TColor($00F2CD9F);
  TextColor       = TColor($004A3822);
  MutedText       = TColor($009B876E);
  DisabledText    = TColor($00CABAA9);
  HintTop         = TColor($00FFF6EB);
  HintBottom      = TColor($00FFFDFA);
  CaptionColor    = TColor($00FAEBD6);
  InactiveCaption = TColor($00FAF2E6);

function Luminance(C: TColor): Integer;
begin
  Result := (GetRValue(C) * 29 + GetGValue(C) * 150 + GetBValue(C) * 77) shr 8;
end;

function Blend(C1, C2: TColor; T: Double): TColor;
var
  R, G, B: Integer;
begin
  R := Round(GetRValue(C1) + (GetRValue(C2) - GetRValue(C1)) * T);
  G := Round(GetGValue(C1) + (GetGValue(C2) - GetGValue(C1)) * T);
  B := Round(GetBValue(C1) + (GetBValue(C2) - GetBValue(C1)) * T);
  Result := RGB(R, G, B);
end;

function MapLightColor(L: Integer): TColor;
begin
  if L <= 200 then
    Result := Blend(BorderColor, ButtonNormal, (L - 96) / 104)
  else
    Result := Blend(ButtonNormal, CanvasColor, (L - 200) / 55);
end;

function MapObjectColor(C: TColor): TColor;
var
  L: Integer;
begin
  if (C = clNone) or (C < 0) then
    Exit(C);
  if C = clBlue then
    Exit(SelectionColor);
  L := Luminance(C);
  if L < 96 then
    Result := C
  else
    Result := MapLightColor(L);
end;

procedure FindMaskRect(O: TSeStyleObject; Img: TseBitmap; var R: TRect; var Found: Boolean);
var
  I: Integer;
  Link: TseBitmapLink;
begin
  if (not Found) and (O is TSeBitmapObject) and SameText(O.Name, 'Mask') then
  begin
    Link := TSeBitmapObject(O).Bitmap;
    if Link.Assigned and (Link.Image = Img) then
    begin
      R := Link.Rect;
      Found := True;
    end;
  end;
  for I := 0 to O.Count - 1 do
    FindMaskRect(O[I], Img, R, Found);
end;

procedure RecolorBitmap(B: TseBitmap; const MaskRect: TRect; HasMask: Boolean);
var
  X, Y, L: Integer;
  P: PByte;
  C: TColor;
  Skip: Boolean;
begin
  if B.PixelFormat = pf32bit then
  begin
    for Y := 0 to B.Height - 1 do
    begin
      P := B.ScanLine[Y];
      for X := 0 to B.Width - 1 do
      begin
        Skip := HasMask and (X >= MaskRect.Left) and (X < MaskRect.Right) and
          (Y >= MaskRect.Top) and (Y < MaskRect.Bottom);
        if not Skip then
        begin
          L := (P[2] * 29 + P[1] * 150 + P[0] * 77) shr 8;
          if L >= 96 then
          begin
            C := MapLightColor(L);
            P[0] := GetBValue(C);
            P[1] := GetGValue(C);
            P[2] := GetRValue(C);
          end;
        end;
        Inc(P, 4);
      end;
    end;
  end
  else if B.PixelFormat = pf24bit then
  begin
    for Y := 0 to B.Height - 1 do
    begin
      P := B.ScanLine[Y];
      for X := 0 to B.Width - 1 do
      begin
        Skip := HasMask and (X >= MaskRect.Left) and (X < MaskRect.Right) and
          (Y >= MaskRect.Top) and (Y < MaskRect.Bottom);
        if not Skip then
        begin
          L := (P[2] * 29 + P[1] * 150 + P[0] * 77) shr 8;
          if L >= 96 then
          begin
            C := MapLightColor(L);
            P[0] := GetBValue(C);
            P[1] := GetGValue(C);
            P[2] := GetRValue(C);
          end;
        end;
        Inc(P, 3);
      end;
    end;
  end
  else
  begin
    for Y := 0 to B.Height - 1 do
      for X := 0 to B.Width - 1 do
      begin
        Skip := HasMask and (X >= MaskRect.Left) and (X < MaskRect.Right) and
          (Y >= MaskRect.Top) and (Y < MaskRect.Bottom);
        if not Skip then
        begin
          C := B.Canvas.Pixels[X, Y];
          L := Luminance(C);
          if L >= 96 then
            B.Canvas.Pixels[X, Y] := MapLightColor(L);
        end;
      end;
  end;
end;

procedure RecolorBitmaps(S: TSeStyleSource);
var
  I: Integer;
  R: TRect;
  Found: Boolean;
begin
  for I := 0 to S.Bitmaps.Count - 1 do
  begin
    R.Left := 0;
    R.Top := 0;
    R.Right := 0;
    R.Bottom := 0;
    Found := False;
    if S.Form <> nil then
      FindMaskRect(S.Form, S.Bitmaps[I], R, Found);
    RecolorBitmap(S.Bitmaps[I], R, Found);
  end;
end;

procedure RecolorObjects(O: TSeStyleObject);
var
  I: Integer;
begin
  O.Color := MapObjectColor(O.Color);
  for I := 0 to O.Count - 1 do
    RecolorObjects(O[I]);
end;

procedure SetFontColor(S: TSeStyleSource; Font: TSeStyleFont; AColor: TColor);
begin
  S.Fonts[Font].Color := AColor;
end;

procedure ApplyPalette(S: TSeStyleSource);
begin
  S.SysColors[clWindow] := CanvasColor;
  S.SysColors[clBtnFace] := SurfaceColor;
  S.SysColors[clWindowText] := TextColor;
  S.SysColors[clBtnText] := TextColor;
  S.SysColors[clHighlight] := SelectionColor;
  S.SysColors[clHighlightText] := TextColor;
  S.SysColors[clActiveCaption] := CaptionColor;
  S.SysColors[clInactiveCaption] := InactiveCaption;
  S.SysColors[clCaptionText] := TextColor;
  S.SysColors[clInactiveCaptionText] := MutedText;
  S.SysColors[clMenu] := CardColor;
  S.SysColors[clMenuText] := TextColor;
  S.SysColors[clMenuBar] := SurfaceColor;
  S.SysColors[clMenuHighlight] := SelectionColor;
  S.SysColors[clBtnShadow] := BorderColor;
  S.SysColors[clBtnHighlight] := CardColor;
  S.SysColors[cl3DLight] := CardColor;
  S.SysColors[cl3DDkShadow] := BorderColor;
  S.SysColors[clWindowFrame] := BorderColor;
  S.SysColors[clInfoBk] := HintBottom;
  S.SysColors[clInfoText] := TextColor;
  S.SysColors[clBackground] := CanvasColor;
  S.SysColors[clAppWorkSpace] := CanvasColor;
  S.SysColors[clActiveBorder] := BorderColor;
  S.SysColors[clInactiveBorder] := BorderColor;
  S.SysColors[clScrollBar] := SurfaceColor;
  S.SysColors[clGrayText] := DisabledText;

  S.Colors[ktcWindow] := CanvasColor;
  S.Colors[ktcGenericBackground] := CanvasColor;
  S.Colors[ktcGenericGradientBase] := CardColor;
  S.Colors[ktcGenericGradientEnd] := SurfaceColor;
  S.Colors[ktcPanel] := CardColor;
  S.Colors[ktcPanelDisabled] := ButtonDisabled;
  S.Colors[ktcButton] := ButtonNormal;
  S.Colors[ktcButtonHot] := ButtonHot;
  S.Colors[ktcButtonPressed] := ButtonPressed;
  S.Colors[ktcButtonFocused] := ButtonHot;
  S.Colors[ktcButtonDisabled] := ButtonDisabled;
  S.Colors[ktcEdit] := CardColor;
  S.Colors[ktcEditDisabled] := ButtonDisabled;
  S.Colors[ktcComboBox] := CardColor;
  S.Colors[ktcComboBoxDisabled] := ButtonDisabled;
  S.Colors[ktcListBox] := CardColor;
  S.Colors[ktcListBoxDisabled] := ButtonDisabled;
  S.Colors[ktcListView] := CardColor;
  S.Colors[ktcTreeView] := CardColor;
  S.Colors[ktcGrid] := CardColor;
  S.Colors[ktcBorder] := BorderColor;
  S.Colors[ktcSplitter] := SurfaceColor;
  S.Colors[ktcHintGradientBase] := HintTop;
  S.Colors[ktcHintGradientEnd] := HintBottom;
  S.Colors[ktcToolBarGradientBase] := SurfaceColor;
  S.Colors[ktcToolBarGradientEnd] := CardColor;
  S.Colors[ktcCategoryButtons] := SurfaceColor;
  S.Colors[ktcCategoryButtonsGradientBase] := CardColor;
  S.Colors[ktcCategoryButtonsGradientEnd] := SurfaceColor;
  S.Colors[ktcCategoryPanelGroup] := SurfaceColor;
  S.Colors[ktcFocusEffect] := SelectionColor;
  S.Colors[ktsAlternatingRowBackground] := CanvasColor;

  SetFontColor(S, ktfCaptionTextNormal, TextColor);
  SetFontColor(S, ktfCaptionTextInactive, MutedText);
  SetFontColor(S, ktfSmCaptionTextNormal, TextColor);
  SetFontColor(S, ktfSmCaptionTextInactive, MutedText);
  SetFontColor(S, ktfStaticTextNormal, TextColor);
  SetFontColor(S, ktfStaticTextDisabled, DisabledText);
  SetFontColor(S, ktfPanelTextNormal, TextColor);
  SetFontColor(S, ktfPanelTextDisabled, DisabledText);
  SetFontColor(S, ktfButtonTextNormal, TextColor);
  SetFontColor(S, ktfButtonTextPressed, TextColor);
  SetFontColor(S, ktfButtonTextHot, TextColor);
  SetFontColor(S, ktfButtonTextFocused, TextColor);
  SetFontColor(S, ktfButtonTextDisabled, DisabledText);
  SetFontColor(S, ktfCheckBoxTextNormal, TextColor);
  SetFontColor(S, ktfCheckBoxTextDisabled, DisabledText);
  SetFontColor(S, ktfRadioButtonTextNormal, TextColor);
  SetFontColor(S, ktfRadioButtonTextDisabled, DisabledText);
  SetFontColor(S, ktfGroupBoxTextNormal, TextColor);
  SetFontColor(S, ktfGroupBoxTextDisabled, DisabledText);
  SetFontColor(S, ktfWindowTextNormal, TextColor);
  SetFontColor(S, ktfWindowTextDisabled, DisabledText);
  SetFontColor(S, ktfEditBoxTextNormal, TextColor);
  SetFontColor(S, ktfEditBoxTextDisabled, DisabledText);
  SetFontColor(S, ktfEditBoxTextSelected, TextColor);
  SetFontColor(S, ktfMenuItemTextNormal, TextColor);
  SetFontColor(S, ktfMenuItemTextSelected, TextColor);
  SetFontColor(S, ktfMenuItemTextDisabled, DisabledText);
  SetFontColor(S, ktfToolItemTextNormal, TextColor);
  SetFontColor(S, ktfToolItemTextSelected, TextColor);
  SetFontColor(S, ktfToolItemTextDisabled, DisabledText);
  SetFontColor(S, ktfStatusPanelTextNormal, TextColor);
  SetFontColor(S, ktfStatusPanelTextDisabled, DisabledText);
  SetFontColor(S, ktfTabTextInactiveNormal, MutedText);
  SetFontColor(S, ktfTabTextInactiveDisabled, DisabledText);
  SetFontColor(S, ktfTabTextActiveNormal, TextColor);
  SetFontColor(S, ktfTabTextActiveDisabled, DisabledText);
  SetFontColor(S, ktfListItemTextNormal, TextColor);
  SetFontColor(S, ktfListItemTextSelected, TextColor);
  SetFontColor(S, ktfListItemTextDisabled, DisabledText);
  SetFontColor(S, ktfComboBoxItemNormal, TextColor);
  SetFontColor(S, ktfComboBoxItemSelected, TextColor);
  SetFontColor(S, ktfComboBoxItemDisabled, DisabledText);
  SetFontColor(S, ktfGridItemNormal, TextColor);
  SetFontColor(S, ktfGridItemSelected, TextColor);
  SetFontColor(S, ktfGridItemFixedNormal, TextColor);
  SetFontColor(S, ktfTreeItemTextNormal, TextColor);
  SetFontColor(S, ktfTreeItemTextSelected, TextColor);
  SetFontColor(S, ktfTreeItemTextDisabled, DisabledText);
end;

var
  SourceFile, DestFile: string;
  Style: TSeStyleSource;
  I: Integer;
begin
  try
    if ParamCount < 2 then
    begin
      Writeln('Usage: MakePastelStyle.exe <source.vsf> <dest.vsf>');
      Halt(1);
    end;
    SourceFile := ExpandFileName(ParamStr(1));
    DestFile := ExpandFileName(ParamStr(2));
    if not FileExists(SourceFile) then
    begin
      Writeln('Source not found: ', SourceFile);
      Halt(1);
    end;
    Style := TSeStyleSource.Create(nil);
    try
      Style.LoadFromFile(SourceFile);
      Style.Name := 'Pastel Blue';
      Style.Version := '1.0';
      Style.Author := 'Delphi 13 Florence Sample';
      Style.AuthorEMail := '';
      Style.AuthorURL := '';
      Style.Description := 'Soft pastel light-blue VCL style for Delphi 13 Florence';
      ApplyPalette(Style);
      RecolorBitmaps(Style);
      for I := 0 to Style.Count - 1 do
        RecolorObjects(Style[I]);
      Style.SaveToFile(DestFile);
      Writeln('Created: ', DestFile);
      Writeln('Style name: ', Style.Name);
    finally
      Style.Free;
    end;
  except
    on E: Exception do
    begin
      Writeln('Error: ', E.Message);
      Halt(1);
    end;
  end;
end.
