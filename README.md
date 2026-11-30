# 媒体转换工具箱

基于 [ffmpeg.wasm](https://github.com/ffmpegwasm/ffmpeg.wasm) 的纯浏览器端媒体转换工具，无需后端，全程本地处理。

## 功能

- **文件转换** — 视频 / 音频 / 图片格式互转，支持无损、流复制、有损压缩等多种模式
- **批量处理** — 多文件统一格式转换，实时进度
- **音频标签编辑** — 编辑歌曲元数据（标题、艺术家、专辑等），支持封面图提取与替换，UTF-8 编码不乱码
- **明暗主题** — 自动跟随系统，可手动切换
- **完全离线** — 下载 `index-standalone.html` 双击即可使用，无需网络

## 使用方式

### 方式一：双击打开

1. 到 [Releases](https://github.com/pnmmi/Media-converter/releases/latest) 下载 `Media-converter-1.0.0.zip`
2. 解压，双击里面的 `index-standalone.html`
> 独立版把 FFmpeg WASM 内嵌进了 HTML（解压后约 42 MB），所以不依赖 `ffmpeg-core/` 目录。

### 方式二：HTTP 服务

```bash
# Windows: 双击 启动.bat
# macOS / Linux:
python3 -m http.server 8080
# 然后打开 http://localhost:8080
```

> **克隆后缺两个文件**（都超过网页上传上限，在 [Releases](https://github.com/pnmmi/Media-converter/releases/latest) 的 zip 里）：
> `index-standalone.html`（41 MB，双击版用）和 `ffmpeg-core/ffmpeg-core.wasm`（31 MB，HTTP 版必需）。
> 补法：下载发行包 → 解压 → HTML 放仓库根目录，`.wasm` 放进 `ffmpeg-core/`（已被 `.gitignore` 忽略，不会误提交）。

## 文件说明

| 文件 | 用途 |
|------|------|
| `index-standalone.html` | 独立版，所有资源内嵌，双击即用（41 MB，见 Release） |
| `index.html` | HTTP 服务版，从本地加载 ffmpeg-core |
| `ffmpeg.js` | ffmpeg.wasm UMD 加载器 |
| `814.ffmpeg.js` | Worker 脚本 |
| `ffmpeg-core/` | Emscripten 编译的 FFmpeg WASM 核心（其中 `.wasm` 31 MB，见 Release） |
| `启动.bat` | Windows 一键启动 HTTP 服务 |
| `LICENSES/`、`THIRD-PARTY-NOTICES.md` | 第三方组件许可全文与声明 |

## 技术栈

- [ffmpeg.wasm v0.12.6](https://github.com/ffmpegwasm/ffmpeg.wasm)
- 纯前端，零依赖，无后端
- Emscripten MEMFS 内存文件系统，数据不会写入磁盘

##  关于AI Agent的使用说明

本项目采用Vibe Coding(Claude Code * DeepSeek-V4-Pro)开发，且未经过严格的人工审核，仓库由Claude打包和推送，使用时请自行辨识。

## License

本项目原创代码以 [MIT](LICENSE) 授权，Copyright (c) 2026 pnmmi。

**但 `ffmpeg-core/` 与内嵌了它的 `index-standalone.html` 不是 MIT**：它们是带
`--enable-gpl` 编译的 FFmpeg（含 x264、x265），属于 **GPL-2.0-or-later**。
逐组件的许可、版本与 GPL 源码获取方式见
[THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md)，许可全文在 [LICENSES/](LICENSES/)。

如果你要重新分发本项目的发行包，请把 `LICENSES/` 和 `THIRD-PARTY-NOTICES.md` 一起带上。
