@echo off
chcp 65001 >nul
python -m pip install -r requirements.txt
python -m PyInstaller --noconfirm --clean --windowed --name "AutoStart by.Maks4xe" main.py
echo.
echo Сборка завершена. Файл находится в папке dist.
pause
