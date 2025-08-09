#pragma parseroption -u+
#pragma option -v+

#define MyAppName "App Name"
#define MyInstFolder "MyApp/App Name"

#define MyAppVersion "1.0.0.0.[00000001]"
#define MyAppPublisher "Repack Name"
#define AddWelcomeLabel_Text "Repack Name"
#define MyAppURL "https://url.com/"

#define MyDestDirFile "input"
#define MyAppExeName "mode.iss"

#define Mode_DiskSpanning false;

#define Mode_InstallPlugin false; ###Checking Program installation and getting its installation directory
#define InstallPluginPath "Python\PythonCore\2.7" ; RegQuery SubKeyName in [HKLM(HKCU)\SOFTWARE\(Wow6432Node)\^] Format "Program\Folder"
#define InstallPluginValueName "InstallPath"; InstallPath RegQuery ValueName
#define MyInstSubFolder "Inst Folder Name"

#define Mode_PlayVoiceText  true;
#define Mode_PlayVoiceTextSynchronously  true;
#define Mode_PlayVoiceText_ru "Уважаемый  ' + ExpandConstant('{%username|DefaultValue}') + ' . Вы собрались установить App Name"
#define Mode_PlayVoiceText_en "Dear  ' + ExpandConstant('{%username|DefaultValue}') + ' . You are going to install a App Name"

#define Mode_PlayMusic  false;
#define MyPlayFile "In_the_Hall_of_the_Mountain_King.wav"; only wav format ### https://alexiii.github.io/web-wav-converter/

#define Mode_WelcomePageWizard   true;
#define MyImageFile "WelcomeWiz.bmp"; only bmp format
//Standart WizardBitmapImage scale 164x314 /0 ###integer format or math ##example # "WizardForm.ClientWidth/2"
#define Width_WizardBitmapImage "WizardForm.Width/3"
#define Height_WizardBitmapImage "314"
#define Top_WizardBitmapImage "0"

#define Mode_BorderStyleNone false;

#define MySmallBitmapImage "logo.bmp"; only bmp format
#define SmallBitmapImage_Width "WizardForm.ClientWidth/9"; Standart 58 ###integer format or math

#define Mode_ImageAsinstallerBackground false;  For SelectDirPage  ### Use Background.bmp

#define Mode_CloneStaticTextToLabel  false;  Transparency under text in page name and description labels ### Use banner.bmp

//###---Core code---###\\
#ifexist "setup.iss"
#if (includeS != "true")
#define includeS "true"
#include "setup.iss"
#endif
#else
#error Dont setup.iss file
#endif

[Setup] 

; NOTE: The value of AppId uniquely identifies this application. Do not use the same AppId value in installers for other applications.
; (To generate a new GUID, click Tools | Generate GUID inside the IDE.)
AppId={{E3D79EDD-F5D4-48B4-8CC1-5A46D04706D8}

[Types]
;Name: LITE; Description: Lite installation
;Name: FULL; Description: Full installation; 
Name: CUSTOM; Description: Custom installation; Flags: iscustom

[CustomMessages]
english.TOGETHERDesc=Examples bmp for banner
russian.TOGETHERDesc=Примеры bmp для баннера

[Components]

;Name: CORE; Description: Delphi Core Files; Types: FULL LITE CUSTOM; Flags: fixed
;Name: X64; Description: 64 Bit Delphi Compiler; Types: LITE FULL
Name: TOGETHER; Description: {cm:TOGETHERDesc}; Types: CUSTOM;

[Files]
Source: "bmp/*"; DestDir: "{app}/bmp"; Flags: ignoreversion recursesubdirs createallsubdirs sortfilesbyextension sortfilesbyname; Components: TOGETHER;
Source: "mode—example—readonly.iss"; DestDir: "{app}"; Attribs: readonly; Flags: uninsremovereadonly ignoreversion recursesubdirs createallsubdirs sortfilesbyextension sortfilesbyname;
