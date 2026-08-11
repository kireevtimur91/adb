@echo off
title ADB Menu Tool - Windows
color 0A
setlocal enabledelayedexpansion

:MENU
cls
echo ============================================================
echo                    ADB MENU TOOL
echo ============================================================
echo.
echo  == Adb Server ==
echo   1. adb kill-server
echo   2. adb start-server
echo.
echo  == Adb Reboot ==
echo   3. adb reboot
echo   4. adb reboot recovery
echo   5. adb reboot-bootloader
echo   6. adb root
echo.
echo  == Shell ==
echo   7. adb shell
echo.
echo  == Devices ==
echo   8. adb usb
echo   9. adb devices
echo  10. adb devices -l
echo  11. adb connect (masukkan IP)
echo.
echo  == Device Info ==
echo  12. Get Android Version
echo.
echo  == LogCat ==
echo  13. adb logcat
echo  14. adb logcat -c (clear)
echo  15. adb logcat -d  (save to file)
echo  16. adb bugreport  (save to file)
echo.
echo  == Files ==
echo  17. adb push (file ke device)
echo  18. adb pull (file dari device)
echo.
echo  == App Install / Uninstall ==
echo  19. adb install APK
echo  20. adb install -r APK (update/keep data)
echo  21. adb uninstall package
echo  22. adb uninstall -k package (keep data)
echo  23. adb shell pm clear package
echo.
echo  == Activity Manager ==
echo  24. Home Button
echo  25. Make a Call
echo  26. Open SMS Screen
echo  27. Reset Permissions
echo  28. Grant Permission
echo  29. Revoke Permission
echo.
echo  == Emulate Screen ==
echo  30. Set Screen Size
echo  31. Set Screen Density
echo  32. Reset Screen Size
echo  33. Reset Screen Density
echo.
echo  == Input & Media ==
echo  34. Print Text (input text)
echo  35. Screenshot
echo  36. Screen Record
echo.
echo  == Lainnya ==
echo  37. adb help
echo   0. Exit
echo.
echo ============================================================
set /p choice=Pilih nomor menu: 

if "%choice%"=="0" exit
if "%choice%"=="1" goto KILL_SERVER
if "%choice%"=="2" goto START_SERVER
if "%choice%"=="3" goto REBOOT
if "%choice%"=="4" goto REBOOT_RECOVERY
if "%choice%"=="5" goto REBOOT_BOOTLOADER
if "%choice%"=="6" goto ROOT
if "%choice%"=="7" goto SHELL
if "%choice%"=="8" goto USB
if "%choice%"=="9" goto DEVICES
if "%choice%"=="10" goto DEVICES_L
if "%choice%"=="11" goto CONNECT
if "%choice%"=="12" goto ANDROID_VERSION
if "%choice%"=="13" goto LOGCAT
if "%choice%"=="14" goto LOGCAT_CLEAR
if "%choice%"=="15" goto LOGCAT_SAVE
if "%choice%"=="16" goto BUGREPORT
if "%choice%"=="17" goto PUSH
if "%choice%"=="18" goto PULL
if "%choice%"=="19" goto INSTALL
if "%choice%"=="20" goto INSTALL_R
if "%choice%"=="21" goto UNINSTALL
if "%choice%"=="22" goto UNINSTALL_K
if "%choice%"=="23" goto PM_CLEAR
if "%choice%"=="24" goto HOME
if "%choice%"=="25" goto CALL
if "%choice%"=="26" goto SMS
if "%choice%"=="27" goto RESET_PERM
if "%choice%"=="28" goto GRANT_PERM
if "%choice%"=="29" goto REVOKE_PERM
if "%choice%"=="30" goto WM_SIZE
if "%choice%"=="31" goto WM_DENSITY
if "%choice%"=="32" goto WM_SIZE_RESET
if "%choice%"=="33" goto WM_DENSITY_RESET
if "%choice%"=="34" goto INPUT_TEXT
if "%choice%"=="35" goto SCREENSHOT
if "%choice%"=="36" goto SCREENRECORD
if "%choice%"=="37" goto HELP

echo Pilihan tidak valid!
pause
goto MENU

:KILL_SERVER
adb kill-server
echo Done.
pause
goto MENU

:START_SERVER
adb start-server
echo Done.
pause
goto MENU

:REBOOT
adb reboot
echo Device rebooting...
pause
goto MENU

:REBOOT_RECOVERY
adb reboot recovery
echo Rebooting to recovery...
pause
goto MENU

:REBOOT_BOOTLOADER
adb reboot-bootloader
echo Rebooting to bootloader...
pause
goto MENU

:ROOT
adb root
echo ADB restarted with root permissions.
pause
goto MENU

:SHELL
echo Membuka ADB Shell... (ketik 'exit' untuk keluar)
adb shell
pause
goto MENU

:USB
adb usb
echo ADB switched to USB mode.
pause
goto MENU

:DEVICES
adb devices
pause
goto MENU

:DEVICES_L
adb devices -l
pause
goto MENU

:CONNECT
set /p ip=Masukkan IP address device (contoh: 192.168.1.10:5555): 
adb connect %ip%
pause
goto MENU

:ANDROID_VERSION
adb shell getprop ro.build.version.release
pause
goto MENU

:LOGCAT
echo Menjalankan logcat... (Ctrl+C untuk berhenti)
adb logcat
pause
goto MENU

:LOGCAT_CLEAR
adb logcat -c
echo Logcat cleared.
pause
goto MENU

:LOGCAT_SAVE
set /p logfile=Nama file output (contoh: logcat.txt): 
adb logcat -d > "%logfile%"
echo Logcat disimpan ke %logfile%
pause
goto MENU

:BUGREPORT
set /p bugfile=Nama file output (contoh: bugreport.txt): 
adb bugreport > "%bugfile%"
echo Bugreport disimpan ke %bugfile%
pause
goto MENU

:PUSH
set /p source=Path file di komputer (source): 
set /p dest=Path tujuan di device (destination): 
adb push "%source%" "%dest%"
pause
goto MENU

:PULL
set /p devicefile=Path file di device: 
set /p localfile=Path simpan di komputer: 
adb pull "%devicefile%" "%localfile%"
pause
goto MENU

:INSTALL
set /p apk=Path file APK: 
adb install "%apk%"
pause
goto MENU

:INSTALL_R
set /p apk=Path file APK: 
adb install -r "%apk%"
pause
goto MENU

:UNINSTALL
set /p pkg=Package name (contoh: com.example.app): 
adb uninstall %pkg%
pause
goto MENU

:UNINSTALL_K
set /p pkg=Package name: 
adb uninstall -k %pkg%
pause
goto MENU

:PM_CLEAR
set /p pkg=Package name: 
adb shell pm clear %pkg%
pause
goto MENU

:HOME
adb shell am start -W -c android.intent.category.HOME -a android.intent.action.MAIN
echo Home button pressed.
pause
goto MENU

:CALL
set /p phone=Nomor telepon (contoh: +628123456789): 
adb shell am start -a android.intent.action.CALL -d tel:%phone%
pause
goto MENU

:SMS
set /p phone=Nomor telepon: 
set /p msg=Isi pesan: 
adb shell am start -a android.intent.action.SENDTO -d sms:%phone% --es sms_body "%msg%" --ez exit_on_sent false
pause
goto MENU

:RESET_PERM
set /p pkg=Package name: 
adb shell pm reset-permissions -p %pkg%
pause
goto MENU

:GRANT_PERM
set /p pkg=Package name: 
set /p perm=Permission (contoh: android.permission.CAMERA): 
adb shell pm grant %pkg% %perm%
pause
goto MENU

:REVOKE_PERM
set /p pkg=Package name: 
set /p perm=Permission: 
adb shell pm revoke %pkg% %perm%
pause
goto MENU

:WM_SIZE
set /p size=Ukuran layar (contoh: 2048x1536): 
adb shell wm size %size%
pause
goto MENU

:WM_DENSITY
set /p dens=Density (contoh: 288): 
adb shell wm density %dens%
pause
goto MENU

:WM_SIZE_RESET
adb shell wm size reset
echo Screen size reset.
pause
goto MENU

:WM_DENSITY_RESET
adb shell wm density reset
echo Screen density reset.
pause
goto MENU

:INPUT_TEXT
set /p teks=Teks yang ingin diketik: 
adb shell input text "%teks%"
pause
goto MENU

:SCREENSHOT
echo Mengambil screenshot...
adb shell screencap -p /sdcard/screenshot.png
adb pull /sdcard/screenshot.png .
echo Screenshot disimpan sebagai screenshot.png di folder ini.
pause
goto MENU

:SCREENRECORD
echo Recording dimulai... Tekan Ctrl+C di window ADB untuk berhenti, lalu file akan di-pull.
adb shell screenrecord /sdcard/demo.mp4
adb pull /sdcard/demo.mp4 .
echo Video disimpan sebagai demo.mp4
pause
goto MENU

:HELP
adb help
pause
goto MENU