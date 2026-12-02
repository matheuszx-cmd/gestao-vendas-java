@echo off
setlocal
pushd "%~dp0" || exit /b 1
set "JAVAC=javac"
set "JAR=jar"
if defined JAVA_HOME (
    set "JAVAC=%JAVA_HOME%\bin\javac.exe"
    set "JAR=%JAVA_HOME%\bin\jar.exe"
)
if not exist "build\classes" mkdir "build\classes"
"%JAVAC%" -source 17 -target 17 -encoding UTF-8 -d "build\classes" src\artbeer\model\*.java src\artbeer\db\*.java src\artbeer\ui\*.java
if errorlevel 1 goto falhou
"%JAR%" --create --file build\GestaoVendas.jar --manifest MANIFEST.MF -C build\classes .
if errorlevel 1 goto falhou
move /y "build\GestaoVendas.jar" "GestaoVendas.jar" >nul
if errorlevel 1 goto falhou
echo GestaoVendas.jar gerado.
popd
exit /b 0
:falhou
echo Falha ao compilar. Confira se o JDK 17 ou superior esta disponivel.
popd
exit /b 1
