@echo off
rem Compila o projeto com o g++ do MSYS2 (MINGW64).
rem Precisa do freeglut instalado no MSYS2:
rem   pacman -S mingw-w64-x86_64-freeglut

set PATH=C:\msys64\mingw64\bin;%PATH%

g++ planeta_kaio.cpp -o planeta_kaio.exe -lfreeglut -lglu32 -lopengl32

rem copia a dll para o .exe abrir com dois cliques
copy /Y C:\msys64\mingw64\bin\libfreeglut.dll . > nul
