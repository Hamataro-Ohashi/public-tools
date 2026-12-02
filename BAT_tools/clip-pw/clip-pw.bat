@echo off
rem ===== 値の登録はここ =====
rem  注意: 値に % を含む場合は %% と書く / ' を含む場合は '' と書く
set "V1=192.168.xxx.xxx"
set "V2=opeuser"
set "V3=Sample!Pass#123"
set "V4=http://xxx.xxx.xxx.xxx/"
set "V5=sample@example.com"

:MENU
cls
echo ===== クリップボードコピー =====
echo  1. Sample IPアドレス
echo  2. Sample ユーザ
echo  3. Sample パスワード
echo  4. Sample URL
echo  5. Sample メールアドレス
echo  q. 終了
echo.
set "NO="
set /p NO="番号を入力: "

if /i "%NO%"=="q" exit /b
set "VAL="
if "%NO%"=="1" set "VAL=%V1%"
if "%NO%"=="2" set "VAL=%V2%"
if "%NO%"=="3" set "VAL=%V3%"
if "%NO%"=="4" set "VAL=%V4%"
if "%NO%"=="5" set "VAL=%V5%"

if not defined VAL goto MENU
powershell -NoProfile -Command "Set-Clipboard -Value '%VAL%'"
echo コピーしました。
timeout /t 1 >nul
goto MENU
