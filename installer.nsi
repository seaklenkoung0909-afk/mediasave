; SunMirror Windows installer (NSIS, per-user, no admin rights needed)
Unicode true
!include "MUI2.nsh"
!define APP "SunMirror"
!define VER "1.0.0"
!define EXE "SunMirror.exe"
!define UNKEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\SunMirror"

Name "${APP}"
OutFile "dist\SunMirror-Setup-${VER}.exe"
InstallDir "$LOCALAPPDATA\Programs\SunMirror"
InstallDirRegKey HKCU "Software\SunMirror" "InstallDir"
RequestExecutionLevel user
SetCompressor /SOLID lzma
SetCompressorDictSize 64
BrandingText "SunMirror ${VER}"

VIProductVersion "1.0.0.0"
VIAddVersionKey /LANG=1033 "ProductName" "SunMirror"
VIAddVersionKey /LANG=1033 "FileDescription" "SunMirror Setup"
VIAddVersionKey /LANG=1033 "CompanyName" "Seak Lengkoung"
VIAddVersionKey /LANG=1033 "LegalCopyright" "Seak Lengkoung"
VIAddVersionKey /LANG=1033 "FileVersion" "${VER}"
VIAddVersionKey /LANG=1033 "ProductVersion" "${VER}"

!define MUI_ICON "build\icon.ico"
!define MUI_UNICON "build\icon.ico"
!define MUI_WELCOMEFINISHPAGE_BITMAP "build\welcome.bmp"
!define MUI_UNWELCOMEFINISHPAGE_BITMAP "build\welcome.bmp"
!define MUI_HEADERIMAGE
!define MUI_HEADERIMAGE_RIGHT
!define MUI_HEADERIMAGE_BITMAP "build\header.bmp"
!define MUI_ABORTWARNING
!define MUI_WELCOMEPAGE_TITLE "SunMirror — ចំណាំងផ្លាតពន្លឺព្រះអាទិត្យ"
!define MUI_WELCOMEPAGE_TEXT "Sunlight reflection on a mirror, window or door, in 3D, with the Khmer lunar calendar. Works offline.$\r$\n$\r$\nដឹកនាំបង្រៀនដោយព្រឹទ្ធាចារ្យ ឃុន សូ$\r$\nរៀបចំដោយបញ្ញាវន្ដ សៀក ឡេងគួង$\r$\n$\r$\nClick Next to continue."
!define MUI_FINISHPAGE_RUN "$INSTDIR\${EXE}"
!define MUI_FINISHPAGE_RUN_TEXT "Open SunMirror now"

!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "English"

Section "SunMirror" SecMain
  SectionIn RO
  SetOutPath "$INSTDIR"
  ; replace an older copy cleanly
  RMDir /r "$INSTDIR\resources"
  File /r "dist\win-unpacked\*.*"
  WriteUninstaller "$INSTDIR\Uninstall SunMirror.exe"
  CreateShortcut "$SMPROGRAMS\SunMirror.lnk" "$INSTDIR\${EXE}" "" "$INSTDIR\${EXE}" 0
  CreateShortcut "$DESKTOP\SunMirror.lnk" "$INSTDIR\${EXE}" "" "$INSTDIR\${EXE}" 0
  WriteRegStr HKCU "Software\SunMirror" "InstallDir" "$INSTDIR"
  WriteRegStr HKCU "${UNKEY}" "DisplayName" "SunMirror"
  WriteRegStr HKCU "${UNKEY}" "DisplayVersion" "${VER}"
  WriteRegStr HKCU "${UNKEY}" "Publisher" "Seak Lengkoung"
  WriteRegStr HKCU "${UNKEY}" "DisplayIcon" "$INSTDIR\${EXE},0"
  WriteRegStr HKCU "${UNKEY}" "InstallLocation" "$INSTDIR"
  WriteRegStr HKCU "${UNKEY}" "UninstallString" '"$INSTDIR\Uninstall SunMirror.exe"'
  WriteRegStr HKCU "${UNKEY}" "QuietUninstallString" '"$INSTDIR\Uninstall SunMirror.exe" /S'
  WriteRegDWORD HKCU "${UNKEY}" "NoModify" 1
  WriteRegDWORD HKCU "${UNKEY}" "NoRepair" 1
  WriteRegDWORD HKCU "${UNKEY}" "EstimatedSize" 400000
SectionEnd

Section "Uninstall"
  Delete "$SMPROGRAMS\SunMirror.lnk"
  Delete "$DESKTOP\SunMirror.lnk"
  RMDir /r "$INSTDIR"
  DeleteRegKey HKCU "${UNKEY}"
  DeleteRegKey HKCU "Software\SunMirror"
SectionEnd
