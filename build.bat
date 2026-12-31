@echo off
set CSC=C:\Windows\Microsoft.NET\Framework64\v4.0.30319\csc.exe
if not exist "%CSC%" set CSC=C:\Windows\Microsoft.NET\Framework\v4.0.30319\csc.exe
"%CSC%" /target:winexe /out:Builder.exe Builder.cs /r:System.Windows.Forms.dll /r:System.Drawing.dll
pause