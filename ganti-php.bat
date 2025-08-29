@echo off
setlocal enabledelayedexpansion

:: ================= KONFIGURASI ==================
:: Atur path ke direktori yang berisi semua versi PHP Anda.
set "PHP_PARENT_DIR=D:\laragon\bin\php"
:: ==============================================


:: --- Bagian 1: Membersihkan PATH dari entri PHP lama ---
set "CLEANED_PATH="
rem ==================================================================================
rem == BAGIAN YANG DIPERBAIKI ==
rem Ambil PATH yang sedang aktif (gabungan System + User) untuk memastikan tidak ada path yang hilang.
set "CURRENT_PATH=%PATH%"
rem ==================================================================================

rem Ganti ; dengan spasi agar bisa di-loop dengan for.
set "TEMP_PATH=%CURRENT_PATH:;= %"

rem Loop setiap item di PATH dan buang yang berasal dari PHP_PARENT_DIR.
for %%p in (%TEMP_PATH%) do (
    set "item=%%p"
    rem Periksa apakah item path saat ini berada di dalam folder PHP parent.
    echo "!item!" | findstr /b /i /c:"%PHP_PARENT_DIR%" >nul
    if !errorlevel! equ 1 (
        rem Jika tidak, maka kita simpan path ini.
        if defined CLEANED_PATH (
            set "CLEANED_PATH=!CLEANED_PATH!;%%~p"
        ) else (
            set "CLEANED_PATH=%%~p"
        )
    )
)


:: --- Bagian 2: Mendeteksi versi dan menampilkan menu ---
cls
echo ===========================================
echo  Pilih Versi PHP untuk Diaktifkan
echo ===========================================
echo.

set count=0
rem Loop melalui setiap direktori di dalam PHP_PARENT_DIR.
for /d %%d in ("%PHP_PARENT_DIR%\*") do (
    set /a count+=1
    rem Simpan path lengkap dan nama folder ke dalam "array" dinamis.
    set "php_path_!count!=%%~fd"
    set "php_name_!count!=%%~nxd"

    rem Tampilkan nama folder sebagai pilihan menu.
    call echo   !count!. %%php_name_!count!%%
)

if %count%==0 (
    echo [ERROR] Tidak ada folder PHP yang ditemukan di:
    echo %PHP_PARENT_DIR%
    echo Pastikan path di dalam skrip sudah benar.
    pause
    exit /b
)

echo.
echo   0. Batal
echo.


:: --- Bagian 3: Meminta dan memproses input pengguna ---
:getChoice
set "pilihan="
set /p "pilihan=Masukkan nomor pilihan Anda [0-%count%]: "

rem Validasi input: pastikan tidak kosong dan merupakan angka.
if not defined pilihan (goto invalid)
for /f "delims=0123456789" %%a in ("%pilihan%") do goto invalid
if "%pilihan%"=="0" (
    echo Operasi dibatalkan oleh pengguna.
    goto end
)
if %pilihan% lss 1 (goto invalid)
if %pilihan% gtr %count% (goto invalid)


:: --- Bagian 4: Mengatur PATH Environment baru ---
rem Ambil path dan nama yang dipilih dari "array"
call set "SELECTED_PATH=%%php_path_%pilihan%%%"
call set "SELECTED_NAME=%%php_name_%pilihan%%%"

echo.
echo Anda memilih: !SELECTED_NAME!
echo Mengatur PATH Environment...

rem Gabungkan path PHP yang dipilih dengan path yang sudah dibersihkan
set "FINAL_PATH=!SELECTED_PATH!;!CLEANED_PATH!"

rem Gunakan setx untuk mengatur PATH secara permanen untuk pengguna saat ini
setx PATH "!FINAL_PATH!" >nul


:: --- Bagian 5: Tampilkan pesan sukses ---
cls
echo.
echo ====================================================================
echo                          BERHASIL!
echo ====================================================================
echo.
echo  Versi PHP aktif telah diubah menjadi:
echo  !SELECTED_NAME!
echo.
echo  PENTING:
echo  Harap BUKA JENDELA TERMINAL BARU (CMD/PowerShell/VSCode Terminal)
echo  agar perubahan ini dapat diterapkan.
echo.
echo ====================================================================
echo.
goto end


:invalid
echo.
echo [!] Pilihan tidak valid. Silakan coba lagi.
echo.
goto getChoice

:end
pause