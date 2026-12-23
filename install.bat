@echo off
chcp 65001 >nul
echo ======================================================
echo  《德军总部 2009》原生免启动器简体中文汉化补丁 v1.1.0
echo ======================================================
echo.
if not exist "Wolf2.exe" (
    echo [错误] 未在当前目录找到 Wolf2.exe！
    echo 请将解压后的 base 文件夹、install.bat、uninstall.bat 复制到游戏 SP\ 目录（与 Wolf2.exe 同级）。
    echo （若提示合并/覆盖文件夹，选择“是”即可，不会覆盖任何原版 assets.pk4 或 Wolf2.exe。）
    echo.
    pause
    exit /b 1
)
if not exist "base\zz_cn.pk4" (
    echo [错误] 未找到 base\zz_cn.pk4，请确认 base 文件夹已一起复制到 SP\ 目录！
    pause
    exit /b 1
)
if not exist "base\streampacks\english.spk" (
    echo [错误] 未找到 base\streampacks\english.spk！
    pause
    exit /b 1
)
echo [检查] 已检测到：
echo   - Wolf2.exe
echo   - base\zz_cn.pk4 (中文文本覆盖包)
echo   - base\streampacks\english.spk (中文字库包)
echo.
echo 若你是手动覆盖到此目录，建议先确保已备份原版英文 english.spk。
echo 现在直接双击 Wolf2.exe 即可进入中文版游戏（无需任何启动器）！
echo 如需卸载回英文，删除 base\zz_cn.pk4 并还原原版 english.spk 即可。
echo.
pause
