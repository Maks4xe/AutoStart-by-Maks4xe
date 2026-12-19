@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"

echo ==========================================
echo   AutoStart by.Maks4xe - сборка приложения
echo ==========================================
echo.

python --version
if errorlevel 1 (
    echo ОШИБКА: Python не найден. Установите Python 3.11+ и включите Add Python to PATH.
    pause
    exit /b 1
)

echo Установка зависимостей...
python -m pip install --upgrade pip
if errorlevel 1 goto :error
python -m pip install -r requirements.txt
if errorlevel 1 goto :error

echo.
echo Сборка EXE без консольного окна...
python -m PyInstaller --noconfirm --clean --windowed --name "AutoStart by.Maks4xe" main.py
if errorlevel 1 goto :error

echo.
echo ГОТОВО!
echo Папка сборки: dist\AutoStart by.Maks4xe\
echo Запускаемый файл: dist\AutoStart by.Maks4xe\AutoStart by.Maks4xe.exe
echo Переносите всю папку сборки целиком.
pause
exit /b 0

:error
echo.
echo ОШИБКА: сборка не завершена. Проверьте сообщения выше.
pause
exit /b 1
