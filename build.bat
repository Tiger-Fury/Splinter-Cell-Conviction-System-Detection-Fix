@echo off
setlocal
cd /d "%~dp0"
cl /nologo /c /GS- /Zl /O2 detection.c || exit /b 1
link /nologo /DLL /NOENTRY /NODEFAULTLIB /MACHINE:X86 /DEF:detection.def /OUT:systemdetection.dll detection.obj || exit /b 1
