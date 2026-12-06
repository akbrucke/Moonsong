[Setup]
AppName=Moonsong
AppVersion=1.1.6
AppPublisher=Hanging Puppet Audio
DefaultDirName={autopf64}\Hanging Puppet Audio\Moonsong
DefaultGroupName=Hanging Puppet Audio\Moonsong
OutputDir=..\installer_out
OutputBaseFilename=Moonsong-1.1.6-Windows-Setup
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
Compression=lzma2
SolidCompression=yes

[Components]
Name: "vst3"; Description: "VST3 Plugin (64-bit)"; Types: full compact custom
Name: "clap"; Description: "CLAP Plugin (64-bit)"; Types: full compact custom
Name: "presets"; Description: "Factory Presets"; Types: full compact custom
Name: "docs"; Description: "User Manual (PDF)"; Types: full custom

[Files]
; VST3 bundle (recursive copy of the .vst3 folder)
Source: "..\build\Moonsong_artefacts\Release\VST3\Moonsong.vst3\*"; DestDir: "{commoncf64}\VST3\Hanging Puppet Audio\Moonsong.vst3"; Components: vst3; Flags: ignoreversion recursesubdirs createallsubdirs

; CLAP plugin (single .clap binary)
Source: "..\build\Moonsong_artefacts\Release\CLAP\Moonsong.clap"; DestDir: "{commoncf64}\CLAP\Hanging Puppet Audio"; Components: clap; Flags: ignoreversion

; Factory XML presets -> Documents\VST3 Presets\Hanging Puppet Audio\Moonsong
Source: "..\Presets\*.xml"; DestDir: "{userdocs}\VST3 Presets\Hanging Puppet Audio\Moonsong"; Components: presets; Flags: onlyifdoesntexist

; User Manual -> Program Files\Hanging Puppet Audio\Moonsong
Source: "..\docs\Moonsong User Manual.pdf"; DestDir: "{app}"; Components: docs; Flags: ignoreversion

[Run]
Filename: "{app}\Moonsong User Manual.pdf"; Description: "Open User Manual"; Components: docs; Flags: postinstall shellexec skipifsilent unchecked