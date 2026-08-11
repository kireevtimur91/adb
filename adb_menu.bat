@echo off
title ADB Menu Tool
mode con cols=120 lines=40
chcp 65001 >nul
setlocal enabledelayedexpansion

:: Enable ANSI colors (Windows 10+)
reg add HKCU\Console /v VirtualTerminalLevel /t REG_DWORD /d 1 /f >nul 2>&1

:MENU
cls
echo.
echo  [96m╔══════════════════════════════════════════════════════════════════════════════════════════════════════════╗[0m
echo  [96m║[0m                          [93m⚡ ADB MENU TOOL[0m  [90m• Windows Edition[0m                                              [96m║[0m
echo  [96m╚══════════════════════════════════════════════════════════════════════════════════════════════════════════╝[0m
echo.
echo  [94m┌─ SERVER ─────────────┐  ┌─ REBOOT ──────────────┐  ┌─ DEVICES ─────────────┐  ┌─ INFO ────────────────┐[0m
echo  [94m│[0m [92m1[0m  Kill Server       [94m│[0m  [94m│[0m [92m3[0m  Reboot             [94m│[0m  [94m│[0m [92m8[0m  USB Mode           [94m│[0m  [94m│[0m [92m12[0m Android Version    [94m│[0m
echo  [94m│[0m [92m2[0m  Start Server      [94m│[0m  [94m│[0m [92m4[0m  Recovery           [94m│[0m  [94m│[0m [92m9[0m  Devices            [94m│[0m  [94m│[0m [92m37[0m Help               [94m│[0m
echo  [94m└──────────────────────┘  [94m│[0m [92m5[0m  Bootloader         [94m│[0m  [94m│[0m [92m10[0m Devices -l         [94m│[0m  [94m└───────────────────────┘[0m
echo                            [94m│[0m [92m6[0m  Root               [94m│[0m  [94m│[0m [92m11[0m Connect IP         [94m│[0m
echo                            [94m└───────────────────────┘  [94m└───────────────────────┘[0m
echo.
echo  [95m┌─ SHELL / LOG ────────┐  ┌─ FILES ───────────────┐  ┌─ APP ─────────────────┐  ┌─ ACTIVITY ────────────┐[0m
echo  [95m│[0m [92m7[0m  Shell             [95m│[0m  [95m│[0m [92m17[0m Push               [95m│[0m  [95m│[0m [92m19[0m Install            [95m│[0m  [95m│[0m [92m24[0m Home Button        [95m│[0m
echo  [95m│[0m [92m13[0m Logcat            [95m│[0m  [95m│[0m [92m18[0m Pull               [95m│[0m  [95m│[0m [92m20[0m Install -r         [95m│[0m  [95m│[0m [92m25[0m Make Call          [95m│[0m
echo  [95m│[0m [92m14[0m Clear Logcat      [95m│[0m  [95m└───────────────────────┘  [95m│[0m [92m21[0m Uninstall          [95m│[0m  [95m│[0m [92m26[0m Open SMS           [95m│[0m
echo  [95m│[0m [92m15[0m Save Logcat       [95m│[0m                             [95m│[0m [92m22[0m Uninstall -k       [95m│[0m  [95m│[0m [92m27[0m Reset Perms        [95m│[0m
echo  [95m│[0m [92m16[0m Bugreport         [95m│[0m                             [95m│[0m [92m23[0m Clear Data         [95m│[0m  [95m│[0m [92m28[0m Grant Perm         [95m│[0m
echo  [95m└──────────────────────┘                             [95m└───────────────────────┘  [95m│[0m [92m29[0m Revoke Perm        [95m│[0m
echo                                                                                  [95m└───────────────────────┘[0m
echo.
echo  [93m┌─ SCREEN ─────────────┐  ┌─ INPUT / MEDIA ───────┐[0m
echo  [93m│[0m [92m30[0m Set Size          [93m│[0m  [93m│[0m [92m34[0m Input Text         [93m│[0m
echo  [93m│[0m [92m31[0m Set Density       [93m│[0m  [93m│[0m [92m35[0m Screenshot         [93m│[0m
echo  [93m│[0m [92m32[0m Reset Size        [93m│[0m  [93m│[0m [92m36[0m Screen Record      [93m│[0m
echo  [93m│[0m [92m33[0m Reset Density     [93m│[0m  [93m└───────────────────────┘[0m
echo  [93m└──────────────────────┘[0m
echo.
echo  [90m──────────────────────────────────────────────────────────────────────────────────────────────────────────[0m
echo  [91m 0[0m Exit                           [90mPilih nomor lalu Enter[0m
echo  [90m──────────────────────────────────────────────────────────────────────────────────────────────────────────[0m
echo.
set /p "choice=  [97m› [0m"

if "%choice%"=="0" exit /b
if "%choice%"=="1"  call :RUN "adb kill-server" "Kill Server"
if "%choice%"=="2"  call :RUN "adb start-server" "Start Server"
if "%choice%"=="3"  call :RUN "adb reboot" "Reboot"
if "%choice%"=="4"  call :RUN "adb reboot recovery" "Reboot Recovery"
if "%choice%"=="5"  call :RUN "adb reboot-bootloader" "Reboot Bootloader"
if "%choice%"=="6"  call :RUN "adb root" "Root"
if "%choice%"=="7"  goto SHELL
if "%choice%"=="8"  call :RUN "adb usb" "USB Mode"
if "%choice%"=="9"  call :RUN "adb devices" "Devices"
if "%choice%"=="10" call :RUN "adb devices -l" "Devices -l"
if "%choice%"=="11" goto CONNECT
if "%choice%"=="12" call :RUN "adb shell getprop ro.build.version.release" "Android Version"
if "%choice%"=="13" goto LOGCAT
if "%choice%"=="14" call :RUN "adb logcat -c" "Clear Logcat"
if "%choice%"=="15" goto LOGCAT_SAVE
if "%choice%"=="16" goto BUGREPORT
if "%choice%"=="17" goto PUSH
if "%choice%"=="18" goto PULL
if "%choice%"=="19" goto INSTALL
if "%choice%"=="20" goto INSTALL_R
if "%choice%"=="21" goto UNINSTALL
if "%choice%"=="22" goto UNINSTALL_K
if "%choice%"=="23" goto PM_CLEAR
if "%choice%"=="24" call :RUN "adb shell am start -W -c android.intent.category.HOME -a android.intent.action.MAIN" "Home"
if "%choice%"=="25" goto CALL
if "%choice%"=="26" goto SMS
if "%choice%"=="27" goto RESET_PERM
if "%choice%"=="28" goto GRANT_PERM
if "%choice%"=="29" goto REVOKE_PERM
if "%choice%"=="30" goto WM_SIZE
if "%choice%"=="31" goto WM_DENSITY
if "%choice%"=="32" call :RUN "adb shell wm size reset" "Reset Size"
if "%choice%"=="33" call :RUN "adb shell wm density reset" "Reset Density"
if "%choice%"=="34" goto INPUT_TEXT
if "%choice%"=="35" goto SCREENSHOT
if "%choice%"=="36" goto SCREENRECORD
if "%choice%"=="37" call :RUN "adb help" "Help"

echo  [91m✗ Pilihan tidak valid[0m
timeout /t 1 >nul
goto MENU

:RUN
echo.
echo  [90m› %~2[0m
echo  [90m────────────────────────────────────────[0m
%~1
echo  [90m────────────────────────────────────────[0m
echo  [92m✓ Selesai[0m
timeout /t 2 >nul
goto MENU

:SHELL
echo  [90m› ADB Shell (ketik exit untuk keluar)[0m
adb shell
goto MENU

:CONNECT
set /p "ip=  IP (contoh 192.168.1.10:5555): "
call :RUN "adb connect %ip%" "Connect %ip%"
goto MENU

:LOGCAT
echo  [90m› Logcat (Ctrl+C berhenti)[0m
adb logcat
goto MENU

:LOGCAT_SAVE
set /p "f=  Nama file (logcat.txt): "
if "%f%"=="" set f=logcat.txt
adb logcat -d > "%f%"
echo  [92m✓ Disimpan: %f%[0m
timeout /t 2 >nul
goto MENU

:BUGREPORT
set /p "f=  Nama file (bugreport.txt): "
if "%f%"=="" set f=bugreport.txt
adb bugreport > "%f%"
echo  [92m✓ Disimpan: %f%[0m
timeout /t 2 >nul
goto MENU

:PUSH
set /p "src=  Source (PC): "
set /p "dst=  Destination (device): "
call :RUN "adb push \"%src%\" \"%dst%\"" "Push"
goto MENU

:PULL
set /p "src=  Source (device): "
set /p "dst=  Destination (PC): "
call :RUN "adb pull \"%src%\" \"%dst%\"" "Pull"
goto MENU

:INSTALL
set /p "apk=  Path APK: "
call :RUN "adb install \"%apk%\"" "Install"
goto MENU

:INSTALL_R
set /p "apk=  Path APK: "
call :RUN "adb install -r \"%apk%\"" "Install -r"
goto MENU

:UNINSTALL
set /p "pkg=  Package: "
call :RUN "adb uninstall %pkg%" "Uninstall"
goto MENU

:UNINSTALL_K
set /p "pkg=  Package: "
call :RUN "adb uninstall -k %pkg%" "Uninstall -k"
goto MENU

:PM_CLEAR
set /p "pkg=  Package: "
call :RUN "adb shell pm clear %pkg%" "Clear Data"
goto MENU

:CALL
set /p "phone=  Nomor: "
call :RUN "adb shell am start -a android.intent.action.CALL -d tel:%phone%" "Call"
goto MENU

:SMS
set /p "phone=  Nomor: "
set /p "msg=  Pesan: "
call :RUN "adb shell am start -a android.intent.action.SENDTO -d sms:%phone% --es sms_body \"%msg%\" --ez exit_on_sent false" "SMS"
goto MENU

:RESET_PERM
set /p "pkg=  Package: "
call :RUN "adb shell pm reset-permissions -p %pkg%" "Reset Perms"
goto MENU

:GRANT_PERM
set /p "pkg=  Package: "
set /p "perm=  Permission: "
call :RUN "adb shell pm grant %pkg% %perm%" "Grant"
goto MENU

:REVOKE_PERM
set /p "pkg=  Package: "
set /p "perm=  Permission: "
call :RUN "adb shell pm revoke %pkg% %perm%" "Revoke"
goto MENU

:WM_SIZE
set /p "size=  Size (2048x1536): "
call :RUN "adb shell wm size %size%" "Set Size"
goto MENU

:WM_DENSITY
set /p "dens=  Density (288): "
call :RUN "adb shell wm density %dens%" "Set Density"
goto MENU

:INPUT_TEXT
set /p "teks=  Teks: "
call :RUN "adb shell input text \"%teks%\"" "Input Text"
goto MENU

:SCREENSHOT
echo  [90m› Screenshot...[0m
adb shell screencap -p /sdcard/screenshot.png
adb pull /sdcard/screenshot.png . >nul
echo  [92m✓ screenshot.png[0m
timeout /t 2 >nul
goto MENU

:SCREENRECORD
echo  [90m› Recording... (Ctrl+C di shell untuk stop)[0m
adb shell screenrecord /sdcard/demo.mp4
adb pull /sdcard/demo.mp4 . >nul
echo  [92m✓ demo.mp4[0m
timeout /t 2 >nul
goto MENU