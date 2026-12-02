@echo off
setlocal
pushd "%~dp0" || exit /b 1
set "JAVA=java"
if defined JAVA_HOME set "JAVA=%JAVA_HOME%\bin\java.exe"
if exist "runtime\bin\java.exe" set "JAVA=runtime\bin\java.exe"
if not exist "lib\postgresql.jar" (
    echo Coloque o driver JDBC PostgreSQL em lib\postgresql.jar.
    goto falhou
)
"%JAVA%" -jar GestaoVendas.jar
if errorlevel 1 goto falhou
popd
exit /b 0
:falhou
echo Confira os requisitos no arquivo README.md.
pause
popd
exit /b 1
