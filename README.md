# 豌豆笑传之踩踩背 — 纯矢量 Flash (.swf) 源码复刻

使用 **Haxe / ActionScript 3 (`flash.display.Graphics`)** 从零编写的纯矢量 Adobe Flash（`.swf`）复刻版《豌豆笑传之踩踩背》（致敬栗瑞明老师 2011 年经典 Flash 动画，全长 `1:52`，舞台 `800×550 @ 30fps`）。

## 特点

- **零外部图像 / 贴图资源**：编译产物中没有任何 `DefineBits*` 位图标签，所有角色（老爸、臭皮直升机、豌豆、蓝小象）、场景（草地、航拍森林与红花、特写蓝天、垂直/水平速度线、多层灌木丛）、漫画爆炸框与对话框均由 Flash 矢量 API 纯代码绘制。
- **零外部字体依赖**：通过 [`tools/gen_font.py`](tools/gen_font.py) 将全部出场汉字的 TrueType 二次贝塞尔轮廓（`qCurveTo`）烘焙为纯矢量路径 [`src/VectorFont.hx`](src/VectorFont.hx)，在 Adobe Flash Player 和 Ruffle（Web/桌面）中均不依赖系统字体即可清晰渲染。
- **全 15 幕完整复刻 + 音画同步**：
  - 上下经典影院黑边与左上角 3D 翻转发光「豌豆笑传」标题动画；
  - 片头/片尾经典 Flash `BlurFilter` 水平模糊转场与蓝幕叠层；
  - 航拍旋转追拍、双次跳跃踩背冲击波、镜头平滑拉远；
  - 按 30Hz 音频包络 [`src/AudioEnvelope.hx`](src/AudioEnvelope.hx) 实现角色口型同步、呼吸节奏与震屏联动；
  - 播放结束支持点击舞台重播，并内置 `ExternalInterface.seekTo(sec)` 以便 Ruffle 自动化校验或逐帧渲染。

## 目录结构

```text
.
├── build.sh                # 一键编译为 Flash .swf
├── src/
│   ├── Main.hx             # 15 幕完整时间轴、转场滤镜、音频同步与回放控制
│   ├── Characters.hx       # 老爸、臭皮直升机、豌豆、蓝小象、条纹草席与特效矢量绘制
│   ├── Backgrounds.hx      # 6 套多层矢量背景（草地、航拍森林、蓝天、速度线、灌木丛）
│   ├── FrameChrome.hx      # 上下影院边框与旋转发光「豌豆笑传」标题
│   ├── DrawUtils.hx        # 缓动函数、渐变、漫画爆炸框、气泡对话框
│   ├── VectorFont.hx       # 预烘焙 163 个中英文字形二次贝塞尔矢量轮廓
│   └── AudioEnvelope.hx    # 30Hz 音频包络（口型同步与震屏驱动）
└── tools/
    ├── gen_font.py         # 从 TrueType 字体重新生成 src/VectorFont.hx
    ├── gen_envelope.py     # 从 audio.mp3 重新生成 src/AudioEnvelope.hx
    └── render_mp4.py       # 使用 Ruffle + Playwright + FFmpeg 逐帧渲染 MP4 预览
```

## 快速编译

### 依赖
- [Haxe 4.x](https://haxe.org/)（Ubuntu/Debian 可直接 `sudo apt-get install haxe`）

### 1. 直接编译（无音频版）
仓库不含原视频音轨；克隆后直接运行即可编译出纯矢量 `.swf`：

```bash
chmod +x build.sh
./build.sh
# 生成 caicaibei.swf
```

### 2. 带原视频音轨编译（推荐）
将原视频（如 B 站 `BV1ZsfGYnEcb`）提取为 MP3 放在仓库根目录：

```bash
ffmpeg -i original.mp4 -vn -c:a libmp3lame -b:a 128k -ar 44100 audio.mp3
./build.sh
# build.sh 会自动检测 audio.mp3 并将其通过 @:sound("audio.mp3") 内嵌至 caicaibei.swf
```

### 3. 播放与预览
- 使用 **Adobe Flash Player Projector** 或 **[Ruffle](https://ruffle.rs/)** 直接打开生成的 `caicaibei.swf`。
- 如需导出为 MP4 视频，可安装 `@ruffle-rs/ruffle`、`playwright` 与 `ffmpeg` 后运行：
  ```bash
  python3 tools/render_mp4.py --swf caicaibei.swf --audio audio.mp3 --out preview.mp4
  ```

## 版权与说明

- 本项目为技术向纯代码 Flash 矢量动画复刻练习，致敬原 2011 年经典作品《豌豆笑传之踩踩背》（原作者：栗瑞明）。
- 本仓库仅开源复刻源代码（MIT License），不包含原视频及音频版权素材。
