; SPDX-License-Identifier: GPL-3.0-or-later
; SlideShowScreenSaver - Copyright (c) 2021-2026 Markus Debus
; https://github.com/fixsomebits/SlideShowScreenSaver
;
; Inno Setup script (Inno Setup 6.5 or later) for SlideShowScreenSaver-<version>-Setup.exe.
; The setup contains exactly the files of the release folder dist\SlideShowScreenSaver-<version>\ (the content of the
; release ZIP): SlideShowScreenSaver.scr goes to the Windows system folder, README, CHANGELOG, LICENSE and NOTICE to
; the program folder (together with the uninstaller).
;
; Compile (in the project folder):
;   ISCC.exe /DAppVersion=1.6.3 installer\SlideShowScreenSaver.iss
; Optional: /DSourceDir=<folder> (default ..\dist\SlideShowScreenSaver-<version>),
;           /DSignToolName=<name> (Inno Setup signs the setup and the uninstaller),
;           /DPresignedUninstaller (embeds a separately signed uninstaller from ..\signed-uninstaller\ - without it the
;           compiler writes the unsigned uninstaller there, sign it and compile again)
; The own texts of the setup are in messages.iss.

#ifndef AppVersion
  #error Please define the version: ISCC.exe /DAppVersion=1.6.3 installer\SlideShowScreenSaver.iss
#endif
#define AppName      "FixSomeBits SlideShowScreenSaver"
; file and folder name (no spaces)
#define AppFile      "SlideShowScreenSaver"
#define AppPublisher "fixsomebits"
#define AppCopyright "(c) 2021-2026 Markus Debus"
#define AppURL       "https://github.com/fixsomebits/SlideShowScreenSaver"
#ifndef SourceDir
  #define SourceDir  "..\dist\" + AppFile + "-" + AppVersion
#endif

[Setup]
; AppId identifies the screen saver for updates and uninstallation - never change it.
AppId={{949F084F-1E29-46F0-A6C3-96371D2C4441}
AppName={#AppName}
AppVersion={#AppVersion}
AppVerName={#AppName} {#AppVersion}
AppPublisher={#AppPublisher}
AppPublisherURL={#AppURL}
AppSupportURL={#AppURL}/issues
AppUpdatesURL={#AppURL}/releases
AppCopyright={#AppCopyright}
; The screen saver goes to the Windows system folder; the program folder only holds the documentation and the
; uninstaller.
DefaultDirName={autopf}\fixsomebits\{#AppFile}
DisableDirPage=yes
DisableProgramGroupPage=yes
DisableWelcomePage=yes
PrivilegesRequired=admin
; x64compatible = 64-bit Windows on x64 and on ARM64 (the x64 build runs there). The screen saver is released as a
; 64-bit build only, so 32-bit Windows is not supported.
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0
WizardStyle=modern
ShowLanguageDialog=auto
Compression=lzma2/max
SolidCompression=yes
OutputDir=..\dist
OutputBaseFilename={#AppFile}-{#AppVersion}-Setup
SetupIconFile=..\{#AppFile}.ico
UninstallDisplayName={#AppName}
UninstallDisplayIcon={sys}\{#AppFile}.scr
; Open Screen Saver Settings and a running SlideShowScreenSaver are closed by the code below (after asking). What is
; still in use afterwards is closed by Setup or, if that is not possible, replaced after a restart.
CloseApplications=yes
CloseApplicationsFilter=*.scr
RestartApplications=no
VersionInfoVersion={#AppVersion}
VersionInfoProductVersion={#AppVersion}
VersionInfoCompany={#AppPublisher}
VersionInfoCopyright={#AppCopyright}
VersionInfoProductName={#AppName}
VersionInfoDescription={#AppName} - Setup
#ifdef PresignedUninstaller
; Uninstaller signed separately: the compiler asks for a signed uninst-<version>-<hash>.e32 in ..\signed-uninstaller
; and embeds it. It changes with every version.
SignedUninstaller=yes
SignedUninstallerDir=..\signed-uninstaller
#endif
#ifdef SignToolName
; Signing (setup and uninstaller)
SignTool={#SignToolName}
SignedUninstaller=yes
#endif

[Languages]
Name: "english";    MessagesFile: "compiler:Default.isl"
Name: "czech";      MessagesFile: "compiler:Languages\Czech.isl"
Name: "danish";     MessagesFile: "compiler:Languages\Danish.isl"
Name: "german";     MessagesFile: "compiler:Languages\German.isl"
Name: "spanish";    MessagesFile: "compiler:Languages\Spanish.isl"
Name: "finnish";    MessagesFile: "compiler:Languages\Finnish.isl"
Name: "french";     MessagesFile: "compiler:Languages\French.isl"
Name: "italian";    MessagesFile: "compiler:Languages\Italian.isl"
Name: "dutch";      MessagesFile: "compiler:Languages\Dutch.isl"
Name: "norwegian";  MessagesFile: "compiler:Languages\Norwegian.isl"
Name: "polish";     MessagesFile: "compiler:Languages\Polish.isl"
Name: "portuguese"; MessagesFile: "compiler:Languages\Portuguese.isl"
Name: "russian";    MessagesFile: "compiler:Languages\Russian.isl"
Name: "swedish";    MessagesFile: "compiler:Languages\Swedish.isl"
Name: "ukrainian";  MessagesFile: "compiler:Languages\Ukrainian.isl"

[Files]
; {sys} is the real System32 folder (64-bit install mode)
Source: "{#SourceDir}\{#AppFile}.scr"; DestDir: "{sys}"; Flags: ignoreversion restartreplace uninsrestartdelete
Source: "{#SourceDir}\README.md";      DestDir: "{app}"; Flags: ignoreversion
Source: "{#SourceDir}\CHANGELOG.md";   DestDir: "{app}"; Flags: ignoreversion
Source: "{#SourceDir}\LICENSE";        DestDir: "{app}"; Flags: ignoreversion
Source: "{#SourceDir}\NOTICE";         DestDir: "{app}"; Flags: ignoreversion

[Run]
; Same as "Install" in the context menu of the .scr (and install.cmd): selects SlideShowScreenSaver as the screen saver
; of the current user and opens the Windows Screen Saver Settings
Filename: "{sys}\rundll32.exe"; Parameters: "desk.cpl,InstallScreenSaver {sys}\{#AppFile}.scr"; WorkingDir: "{win}"; Description: "{cm:SelectSaver}"; Flags: postinstall nowait skipifsilent runasoriginaluser

[CustomMessages]
#include "messages.iss"

[Code]
const
  DesktopKey  = 'Control Panel\Desktop';
  VendorKey   = 'Software\fixsomebits';
  SettingsKey = 'Software\fixsomebits\{#AppFile}';
  SaverName   = '{#AppFile}';

function ScrPath: String;
begin
  Result := ExpandConstant('{sys}\' + SaverName + '.scr');
end;

function HasParam(const Name: String): Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := 1 to ParamCount do
    if CompareText(ParamStr(I), Name) = 0 then
    begin
      Result := True;
      Exit;
    end;
end;

{ Is SlideShowScreenSaver the active screen saver of the current user? Windows often stores the path as a short 8.3
  path, which does not contain the name - so the short name is compared as well. }
function IsActiveScreenSaver: Boolean;
var
  Current, ShortName: String;
begin
  Result := False;
  if not RegQueryStringValue(HKCU, DesktopKey, 'SCRNSAVE.EXE', Current) then
    Exit;
  Current := Trim(RemoveQuotes(Trim(Current)));
  if Current = '' then
    Exit;
  if CompareText(ExtractFileName(Current), SaverName + '.scr') = 0 then
  begin
    Result := True;
    Exit;
  end;
  if FileExists(ScrPath) then
  begin
    ShortName := GetShortName(ScrPath);
    if (ShortName <> '') and (CompareText(ExtractFileName(Current), ExtractFileName(ShortName)) = 0) then
      Result := True;
  end;
end;

{ --- Close open windows ------------------------------------------------------------------------------------------ }

{ Looks for the Windows Screen Saver Settings (rundll32.exe with desk.cpl) and a running SlideShowScreenSaver (full
  screen, preview or settings window). Pids receives their process ids - the screen saver first, because closing the
  Windows dialog ends its preview anyway -, the result is a list for the user. }
function FindOpenWindows(var Pids: TArrayOfInteger): String;
var
  Locator, Service, Processes, Process: Variant;
  I, Pass: Integer;
  Name, CommandLine, Line: String;
begin
  Result := '';
  SetArrayLength(Pids, 0);
  try
    Locator := CreateOleObject('WbemScripting.SWbemLocator');
    Service := Locator.ConnectServer('.', 'root\CIMV2');
    for Pass := 1 to 2 do
    begin
      Processes := Service.ExecQuery('SELECT ProcessId, Name, CommandLine FROM Win32_Process');
      for I := 0 to Processes.Count - 1 do
      begin
        Process := Processes.ItemIndex(I);
        Name := Process.Name;
        Line := '';
        if Pass = 1 then
        begin
          if CompareText(Name, SaverName + '.scr') = 0 then
            Line := SaverName;
        end
        else if (CompareText(Name, 'rundll32.exe') = 0) and not VarIsNull(Process.CommandLine) then
        begin
          CommandLine := Process.CommandLine;
          CommandLine := Lowercase(CommandLine);
          if (Pos('desk.cpl', CommandLine) > 0) and
             ((Pos('screensaver', CommandLine) > 0) or (Pos('desk.cpl,,1', CommandLine) > 0)) then
            Line := CustomMessage('WindowsDialog');
        end;
        if Line <> '' then
        begin
          SetArrayLength(Pids, GetArrayLength(Pids) + 1);
          Pids[GetArrayLength(Pids) - 1] := Process.ProcessId;
          Line := '- ' + Line + #13#10;
          if Pos(Line, Result) = 0 then
            Result := Result + Line;
        end;
      end;
    end;
  except
    Log('Open windows could not be determined: ' + GetExceptionMessage);
  end;
end;

procedure TaskKill(const Params: String);
var
  Code: Integer;
begin
  Exec(ExpandConstant('{sys}\taskkill.exe'), Params, '', SW_HIDE, ewWaitUntilTerminated, Code);
  Log('taskkill ' + Params + ': ' + IntToStr(Code));
end;

{ Closes the open windows after asking (silent: without asking). Returns '' if nothing is open any more, otherwise
  the list. }
function CloseOpenWindows(Silent: Boolean): String;
var
  Pids: TArrayOfInteger;
  I, Round: Integer;
begin
  Result := FindOpenWindows(Pids);
  if Result = '' then
    Exit;
  Log('Open:' + #13#10 + Result);
  if not Silent then
    if MsgBox(FmtMessage(CustomMessage('AskClose'), [Result]), mbConfirmation, MB_YESNO) <> IDYES then
      Exit;
  for Round := 1 to 3 do
  begin
    { first ask the windows to close, then end what is left }
    for I := 0 to GetArrayLength(Pids) - 1 do
      TaskKill('/PID ' + IntToStr(Pids[I]));
    Sleep(1000);
    Result := FindOpenWindows(Pids);
    if Result = '' then
      Exit;
    for I := 0 to GetArrayLength(Pids) - 1 do
      TaskKill('/F /PID ' + IntToStr(Pids[I]));
    Sleep(500);
    Result := FindOpenWindows(Pids);
    if Result = '' then
      Exit;
  end;
end;

{ --- Setup ------------------------------------------------------------------------------------------------------- }

{ Runs before anything is changed. A text as the result stops the setup and is shown to the user, who can go back or
  try again. }
function PrepareToInstall(var NeedsRestart: Boolean): String;
var
  Open: String;
begin
  Result := '';
  Open := CloseOpenWindows(WizardSilent);
  if Open <> '' then
  begin
    if WizardSilent then
      Log('Still open, files in use are replaced after a restart')
    else
      Result := FmtMessage(CustomMessage('CloseRefused'), [Open]);
  end;
end;

{ --- Uninstall --------------------------------------------------------------------------------------------------- }

procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
var
  DelSettings: Boolean;
  Open: String;
begin
  if CurUninstallStep = usAppMutexCheck then
  begin
    { before anything is removed }
    Open := CloseOpenWindows(UninstallSilent);
    if (Open <> '') and not UninstallSilent then
    begin
      MsgBox(FmtMessage(CustomMessage('CloseRefused'), [Open]), mbInformation, MB_OK);
      Abort;
    end;
  end;
  if CurUninstallStep <> usUninstall then
    Exit;

  { Windows must not point to a file that no longer exists }
  if IsActiveScreenSaver then
  begin
    RegDeleteValue(HKCU, DesktopKey, 'SCRNSAVE.EXE');
    Log('Deactivated the active screen saver');
  end;

  { Settings are kept unless the user agrees or /DELETESETTINGS is given }
  DelSettings := HasParam('/DELETESETTINGS');
  if (not DelSettings) and (not UninstallSilent) and RegKeyExists(HKCU, SettingsKey) then
    DelSettings := MsgBox(CustomMessage('AskDeleteSettings'), mbConfirmation, MB_YESNO or MB_DEFBUTTON2) = IDYES;
  if DelSettings then
  begin
    RegDeleteKeyIncludingSubkeys(HKCU, SettingsKey);
    RegDeleteKeyIfEmpty(HKCU, VendorKey);
    Log('Settings deleted');
  end;
end;
