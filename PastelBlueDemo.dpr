program PastelBlueDemo;

uses
  Vcl.Forms,
  Vcl.Themes,
  Vcl.Styles,
  Winapi.Windows,
  Main in 'Main.pas' {MainForm};

{$R 'Style\PastelBlue.res'}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  TStyleManager.AutoDiscoverStyleResources := False;
  try
    TStyleManager.LoadFromResource(HInstance, 'PASTELBLUE');
  except
  end;
  if not TStyleManager.TrySetStyle('Pastel Blue', False) then
    TStyleManager.TrySetStyle('Aqua Light Slate', False);
  Application.CreateForm(TMainForm, MainForm);
  Application.Run;
end.


