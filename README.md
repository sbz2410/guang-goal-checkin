# 逐光 · 目标打卡 (Guang · Goal Ahead)

一个把「目标倒计时」和「系统化英语学习」合于一体的跨平台单页应用。由 `ready-go.html`（中考冲刺应用）高保真重构而来，主题改为通用目标打卡，并大幅扩展了分类词汇学习体系。

## ✨ 核心功能

### 1. 目标打卡主页
- 实时倒计时（天 / 时 / 分 / 秒）+ 目标进度条
- 可自定义目标名称、目标日期、起始日期、目标宣言（存本地）
- 每日自动轮换风景背景 + 名言警句
- 目标看板（起点 / 抵达）卡片

### 2. 成长必修课
- 12 期自我提升文章，每期 6 个部分，读满 1 分钟自动标记已读
- 可添加网络课程：**文章 / 视频 / 图片** 链接变成课程，存本地，可删除
  - 视频直链（.mp4/.webm）应用内播放；图片直链应用内显示

### 3. 分类词汇中心（8 大考试分类）
中考、高考、PET、新概念、四六级、考研、雅思、托福，每类包含四个部分：

| 部分 | 说明 |
| --- | --- |
| **词汇** | 分类高频词（音标 / 词性 / 释义） |
| **短语** | 分类常考短语 |
| **运用** | 句子词块**排列组合**，支持 **中→英 / 英→中** 互译练习 |
| **写作** | 真题风格写作题 + 作答 + **AI 批改** |

**AI 批改**：在写作页点「⚙ AI 设置」填入 OpenAI 兼容的 API 地址、密钥、模型即可调用真实 AI 批改（密钥仅存本机 localStorage）。未配置时自动使用内置的**本地规则评分**（篇幅 / 词汇丰富度 / 句式衔接 / 要点覆盖四维评分）。

### 4. 闯关 & 我的
- 词汇闯关：40 关限时挑战（元音补全 / 打字 / 整词拼写 / 短语填空），S~E 评级
- 批注笔：划选文字做批注，按小节归类
- 错题本：答错 / 超时自动收录，订正后移除

## 📁 项目结构

```
guang-app/
├── index.html              # 应用源码（单文件，可直接双击打开）
├── www/index.html          # Capacitor Web 资源副本
├── main.js                 # Electron 主进程
├── package.json            # Node 依赖与脚本
├── capacitor.config.json   # Capacitor 配置
├── android/                # Capacitor Android 工程
├── build-exe.sh            # Windows exe 打包脚本
├── build-apk.sh            # Android apk 打包脚本
└── dist-*.zip              # 打包产物
```

## 🚀 直接使用

- **浏览器**：双击 `index.html` 或访问 `www/index.html`
- **Windows**：解压 `dist-逐光目标打卡-Windows-x64.zip`，运行 `逐光目标打卡.exe`
- **Android**：安装 `dist-逐光目标打卡.apk`

## 🔨 从源码构建

需要 Node.js 22+、Java 17+、Android SDK（可选，仅 apk 需要）。

```bash
npm install
# Windows exe（在 Linux 上手动组装，见 build-exe.sh）
bash build-exe.sh
# Android apk
export ANDROID_HOME=/path/to/android-sdk
bash build-apk.sh
```

## 🔑 隐私说明

- 所有学习数据（批注 / 错题 / 目标 / 网络课程 / AI 设置）都只存于**本机浏览器 localStorage**，不上传任何服务器。
- AI 批改功能只有在你主动填写 API 密钥后才会向对应服务商发起请求。

## 📄 License

MIT

## 版本历史

| 版本 | 主题 | 说明 |
|---|---|---|
| v1.0.0 | 逐光·目标打卡 | 首发：通用目标打卡 + 8类分类词汇中心 + 网络课程 + exe/apk |
| v1.0.1 | 中考倒计时 | 原始中考版封装，含移动端安全区适配，exe/apk |
| v1.0.2 | 逐光·目标打卡 | 以逐光版为主体，融入安全区适配，通用打卡主题，功能最全 |

> v1.0.1 源码见 `releases/v1.0.1/`；v1.0.2 为本仓库根目录 `index.html`。安装包在各版本 GitHub Release 中下载。
