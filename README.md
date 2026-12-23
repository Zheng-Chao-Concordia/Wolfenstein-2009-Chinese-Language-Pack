# 《德军总部 2009》(Wolfenstein 2009) 原生免启动器简体中文汉化补丁

> 100% 原生纯数据方案：**无需启动器、无需 DLL Hook、无需修改 `Wolf2.exe` 与 `assets.pk4`、无杀毒误报。**

## ✨ 特性亮点

- **全量汉化（4,186 / 4,186 条）**：覆盖主菜单、设置项、按键绑定、任务目标、黑市升级、战斗对白、紧急电报、制作人员名单以及全部 **97 篇可收集情报档案（Intel）**。
- **对齐官方风格润色**：参考 Bethesda《德军总部II：新巨像》官方简体中文风格与译名（`死颅`、`克莱绍圈`、`党卫军超自然部`、`布拉兹科维奇`、`卡洛琳`、`帷幕`、`黑日`、`夜日`、`幽魂`、`血爬者` 等），拒绝翻译腔。
- **原生 UTF-8 + Scaleform GFx 高清字库**：
  - 保留原版 3 套英文字体（`DINPro-Bold_WOLF`、`SecretServiceTypewriterRR_WOLF`、`DINPro-CondBold_WOLF`）全部拉丁字符与字距微调；
  - 使用微软雅黑粗体（`msyhbd.ttc`）将全部 **2,024** 个中文及标点字符紧凑货架装箱（Shelf Packing）至 `2048×2048` DXT3 图集（保持满血 `36px` 字号零缩放）；
  - **彻底修复原版英文字库 `.notdef` 占位方框**（`“`、`”`、`…`、`—`、`–`、`•`、`@`、`{`、`|`、`}`、`~`、`€` 等 20 个符号全部重绘）；
  - **针对满框汉字优化基线与上下行距**（汉字基线上抬 `3px`，调宽三套字体 `desc`/`lead`）。
- **彻底修复长无空格中文引发的 `Mem_Alloc` 闪退**：
  - 自动在中文标点后及极长无标点分句处插入安全断行空格（全库最大无空格汉字连续长度 `<= 13` 字），彻底避开原版引擎 / Scaleform 换行缓冲区内存溢出 bug。
- **零侵入可逆安装**：
  - 不修改 `Wolf2.exe`、`Gamex86.dll` 或 `assets.pk4`；
  - 仅新增 `SP\base\zz_cn.pk4`（~111 KB）并替换 `SP\base\streampacks\english.spk`（~1.16 MB），随时一键还原。

---

## 📦 安装方法（Release 成品包）

1. 从本仓库 **Releases** 页面下载 `Wolfenstein_2009_CHS_v1.0.zip` 并解压。
2. **安装前备份**：先将游戏目录 `SP\base\streampacks\english.spk` 复制一份备份（如重命名为 `english.spk.bak_en`）。
3. **覆盖安装**：将压缩包内的 `base\` 文件夹（以及可选的 `install.bat`、`uninstall.bat`）复制合并到游戏 **`SP\`** 目录下（与 `Wolf2.exe` 同级）。`install.bat` 可用于一键自检文件是否放置正确。
4. **直接双击 `SP\Wolf2.exe` 启动游戏**（不需要任何启动器！）。

## 🗑️ 卸载 / 还原英文

- 运行 **`uninstall.bat`**（会自动删除 `SP\base\zz_cn.pk4`，若存在 `english.spk.bak_en` 则自动恢复原版英文 `english.spk`）；
- 或手动删除 `SP\base\zz_cn.pk4`，并将备份的原版 `english.spk` 放回 `SP\base\streampacks\`。

---

## 🛠️ 常见问题排查

1. **提示缺少 `d3dx9_39.dll` 或 `XINPUT1_3.dll`**  
   安装微软官方 **DirectX End-User Runtimes (June 2010)** 即可（不要从第三方单 DLL 网站下载）。
2. **老游戏显存误识别导致卡顿/闪退**  
   打开 `%LOCALAPPDATA%\id Software\WolfSP\base\wolf.cfg`，检查 `seta com_videoRam` 是否被错误写成了 `"64"`，建议改为 `"2048"`。
3. **高刷新率异常**  
   若出现画面/物理异常，可在游戏设置中开启垂直同步或通过显卡驱动限帧 `60 FPS`。

---

## 🧑‍💻 从源码自行构建

本仓库**不包含**任何游戏本体文件。如果你拥有正版游戏并希望参与校对或自行重打包：

1. 安装 Python 3.10+ 与 `pillow`（推荐使用 `uv`：`uv run --with pillow python ...`）。
2. 从你的游戏 `SP\base\streampacks\english.spk` 解包原版字体：
   ```bash
   python tools/spk_tool.py extract "<游戏目录>/SP/base/streampacks/english.spk" work/english_spk
   ```
3. 运行构建脚本（校验全部 4,186 条译文、生成防崩断行空格、重建无方框字库图集、打包 `zz_cn.pk4` 与 `english.spk`）：
   ```bash
   python tools/build_patch.py \
     --game-sp "<游戏目录>/SP" \
     --orig-lang "<原版提取的 english.lang>" \
     --orig-spk-dir work/english_spk \
     --out-dir output
   ```
   可选添加 `--deploy` 直接部署至游戏目录（首次运行请先手动备份原版 `english.spk`）。

---

## 📂 仓库结构

```text
├── translation/
│   └── wolf2009_zh_cn.json   # 全量 4,186 条 {key, en, zh} 校对源数据（UTF-8）
├── tools/
│   ├── spk_tool.py           # SPK 解包/回封工具（源自 Wolfenstein-SPK-Tool, MIT）
│   ├── sgfx_font_builder.py  # Scaleform GFx 字库重建与紧凑装箱器
│   └── build_patch.py        # 校验、防崩断行与一键打包脚本
├── GLOSSARY.md               # 统一术语表
├── CHANGELOG.md              # 更新日志
├── LICENSE                   # MIT 许可证（工具与脚本）
└── README.md
```

---

## 📝 范围说明与致谢

- 汉化范围覆盖全部 `strings/english.lang` 文本（4,186 条，含全部菜单、对白、任务、黑市、97 篇情报档案与 79 条情报录音对应字幕）。
- 过场 Bink 视频内嵌画面文字、42 张 `intel_pickups/*.dds` 蓝图/X 光背景贴图与菜单美术贴图保持原样。
- **SPK 解包/回封工具**：基于 [dortkoldantaciz/Wolfenstein-SPK-Tool](https://github.com/dortkoldantaciz/Wolfenstein-SPK-Tool)（MIT）。
- **免责声明**：本项目仅供学习交流与个人本地化研究使用，不提供游戏本体文件；《Wolfenstein (2009)》相关版权归原发行与开发商所有。
