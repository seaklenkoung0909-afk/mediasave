# SunMirror for Windows (desktop)

Electron wrapper around the SunMirror web app in `app/` (same files as the `sunmirror` branch). Runs fully offline.

Build on Linux or Windows:
```
npm install
npx electron-builder --win dir --x64                       # -> dist/win-unpacked (icon + version info applied)
npx electron-builder --win portable --x64 --prepackaged dist/win-unpacked   # -> SunMirror-Portable-x.y.z.exe
makensis installer.nsi                                     # -> SunMirror-Setup-x.y.z.exe (per-user, no admin)
```
To update the app: copy the new `index.html` (and lib/, fonts/) from the `sunmirror` branch into `app/`, raise `version` in package.json and in installer.nsi, rebuild.

The installer is not code-signed, so Windows SmartScreen shows "Windows protected your PC" the first time: click **More info → Run anyway**.
