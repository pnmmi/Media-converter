# 第三方组件与许可声明

> **一句话**：本项目自己的代码是 MIT；但 `ffmpeg-core/` 里那个 30 MB 的 FFmpeg WASM 是
> **GPL-2.0-or-later**，内嵌了它的 `index-standalone.html` 同样是 GPL。
> 分发这两个文件时必须遵守 GPL——附许可全文、提供对应源码。

## 1. 仓库/发行包里的文件分别是什么许可

| 文件 | 内容 | 许可 | 全文位置 |
| --- | --- | --- | --- |
| `index.html`、`启动.bat` | 本项目界面与逻辑 | **MIT** | `LICENSE` |
| `ffmpeg.js` | `@ffmpeg/ffmpeg` v0.12.x UMD 加载器 | **MIT** | `LICENSES/MIT-ffmpeg-webassembly.txt` |
| `814.ffmpeg.js` | `@ffmpeg/ffmpeg` 的 Worker 脚本 | **MIT** | `LICENSES/MIT-ffmpeg-webassembly.txt` |
| `ffmpeg-core/ffmpeg-core.js` | `@ffmpeg/core` 的 Emscripten 胶水代码 | **GPL-2.0-or-later** | `LICENSES/GPL-2.0.txt` |
| `ffmpeg-core/ffmpeg-core.wasm` | FFmpeg 6.x，带 `--enable-gpl` 编译 | **GPL-2.0-or-later** | `LICENSES/GPL-2.0.txt` |
| `index-standalone.html` | 上述资源内嵌后的单文件版 | **GPL-2.0-or-later**（内嵌了 GPL 二进制） | `LICENSES/GPL-2.0.txt` |
| `ffmpeg-core/ffmpeg-core.js` 中的 Emscripten 运行时 | Emscripten 生成 | **MIT / 伊利诺伊大学** | `LICENSES/MIT-ffmpeg-webassembly.txt` 同属 MIT 系 |

> 注意：`index-standalone.html` 与 `ffmpeg-core.wasm` 体积超过 25 MB，**不在 git 仓库里**，
> 作为 Release 附件分发。仓库内的 `LICENSES/` 同样适用于这两个文件。

## 2. `ffmpeg-core.wasm` 里编进了什么

从二进制里直接读出的编译选项（`--enable-*` 共 15 项）：

```
--enable-gpl --enable-libx264 --enable-libx265 --enable-libmp3lame
--enable-libvpx --enable-libopus --enable-libvorbis --enable-libtheora
--enable-libwebp --enable-libass --enable-libfreetype --enable-libfribidi
--enable-libzimg --enable-zlib --enable-cross-compile
```

对应组件：

| 组件 | 许可 | 全文位置 |
| --- | --- | --- |
| FFmpeg | **GPL-2.0-or-later**（因 `--enable-gpl`） | `LICENSES/GPL-2.0.txt` |
| x264 | **GPL-2.0-or-later** | `LICENSES/GPL-2.0.txt` |
| x265 | **GPL-2.0-or-later** | `LICENSES/GPL-2.0.txt` |
| libmp3lame（LAME） | LGPL-2.0-or-later | `LICENSES/LGPL-2.1.txt` |
| libfribidi | LGPL-2.1-or-later | `LICENSES/LGPL-2.1.txt` |
| libvpx | BSD-3-Clause | `LICENSES/BSD-3-Clause.txt` |
| libopus | BSD-3-Clause | `LICENSES/BSD-3-Clause.txt` |
| libvorbis | BSD-3-Clause | `LICENSES/BSD-3-Clause.txt` |
| libtheora | BSD-3-Clause | `LICENSES/BSD-3-Clause.txt` |
| libwebp | BSD-3-Clause | `LICENSES/BSD-3-Clause.txt` |
| libass | ISC | `LICENSES/ISC.txt` |
| FreeType | FTL（FreeType License） | `LICENSES/FTL.txt` |
| zimg | WTFPL v2 | `LICENSES/WTFPL.txt` |
| zlib | zlib License | `LICENSES/zlib.txt` |

其中 **x264、x265 是 GPL**，所以整个 wasm 只能是 GPL，不可能按 LGPL 分发。

## 3. GPL 合规：对应源码在哪里

`ffmpeg-core` 不是本项目编译的，而是 [ffmpeg.wasm](https://github.com/ffmpegwasm/ffmpeg.wasm)
的官方构建产物（`@ffmpeg/core`），本项目**未做任何修改**。GPL 意义上的"对应源码"由三部分组成：

1. FFmpeg 源码：<https://ffmpeg.org/download.html>
2. 上述第三方库源码：x264 / x265 / LAME / libvpx / opus / vorbis / theora / webp / ass / freetype / fribidi / zimg
3. 构建脚本与编译参数：<https://github.com/ffmpegwasm/ffmpeg.wasm>（`packages/core/build.sh`，
   Docker 镜像 `ffmpegwasm/ffmpeg-core` 内可复现）

**二进制与源码的对应关系**：`ffmpeg-core.wasm` 的编译参数（见第 2 节）与上述仓库的
`build.sh` 一致，未打补丁。若你需要自行复现或索取源码包，按上面三个入口即可获得。

## 4. 复核方法（不信任本文档）

从二进制里直接读出编译选项，确认上面第 2 节的清单：

```powershell
py -c "import re; d=open('ffmpeg-core/ffmpeg-core.wasm','rb').read(); print(sorted({x.decode() for x in re.findall(rb'--enable-[a-z0-9-]+', d)}))"

# 确认许可文件齐全
Get-ChildItem .\LICENSES | Select-Object Name, Length
```

## 5. 本项目自身

Copyright (c) 2026 pnmmi — MIT，见 `LICENSE`。

MIT 只覆盖本项目的原创代码（`index.html`、`启动.bat`、README 等），
**不覆盖** `ffmpeg-core/` 与内嵌了它的 `index-standalone.html`。
