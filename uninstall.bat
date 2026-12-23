@echo off
chcp 65001 >nul
echo ======================================================
echo  卸载《德军总部 2009》简体中文汉化补丁并还原英文原版
echo ======================================================
echo.
if exist "base\zz_cn.pk4" (
    del /F /Q "base\zz_cn.pk4"
    echo [1/2] 已移除 base\zz_cn.pk4
) else (
    echo [1/2] 未发现 base\zz_cn.pk4，跳过
)
if exist "base\streampacks\english.spk.bak_en" (
    copy /Y "base\streampacks\english.spk.bak_en" "base\streampacks\english.spk" >nul
    echo [2/2] 已从 english.spk.bak_en 恢复原版英文 english.spk
) else (
    echo [警告] 未找到 base\streampacks\english.spk.bak_en，请自行恢复原版 english.spk
)
echo.
echo 还原完成！
echo.
pause
