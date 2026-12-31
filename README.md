# Builder

C# WinForms builder for a file-locker test utility.
Target: .NET Framework 4.8, C# 5, Windows 10/11.

## What it does

- GUI to set lock message, unlock password, background color, Telegram contact.
- Generates `Locker.cs` with the chosen settings.
- Compiles it to `Locker.exe` via `csc.exe`.
- Output files (`Locker.cs`, `Locker.exe`) land next to `Builder.exe`.

## Requirements

- Windows 10/11
- .NET Framework 4.8 (preinstalled)
- `csc.exe` from `C:\Windows\Microsoft.NET\Framework64\v4.0.30319\csc.exe`

## Build
csc.exe /target:winexe /out:Builder.exe Builder.cs /r:System.Windows.Forms.dll /r:System.Drawing.dll

Or just run `build.bat`.

## Usage

1. Run `Builder.exe`.
2. Fill in:
   - **Lock message** — text shown on the locker screen.
   - **Unlock password** — password that closes the locker.
   - **Background color** — crimson / purple / blood / black / green.
   - **Telegram username** — contact shown on the locker.
3. Press **BUILD LOCKER.EXE**.
4. `Locker.exe` appears in the same folder.

## Generated locker behavior

- Fullscreen topmost window with the chosen message and color.
- Low-level keyboard hook: blocks Win, Alt, Tab, Esc, Ctrl, Shift, PrintScreen, F12, Alt+F4, Alt+Tab, Ctrl+Esc.
- Kills `explorer`, Discord, Chrome, Firefox, Edge, Telegram.
- Removes shadow copies (`vssadmin`, `wbadmin`, `bcdedit`).
- Persists via `HKCU\...\Run` (`WindowsInstaller`, `MSEdgeUpdateX`).
- Wrong password — synthesized laugh + beep + attempts counter.
- Correct password — removes hook, deletes Run keys, exits.

## Notes

- Test only in an isolated environment.
- Do not run on a machine with important files.
- This is a reference build, not for distribution.