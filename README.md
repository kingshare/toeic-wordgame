# 托业单词闯关 🎮

一款托业（TOEIC）职场英语单词闯关游戏，覆盖 **40 大职场主题、400 关卡、8000 个单词**。支持 PC、Android、iOS、鸿蒙四端。

## ✨ 功能特性

- 📚 **40 大职场主题**：办公行政、会议演示、商务旅行、媒体娱乐、教育培训等
- 🎯 **400 个关卡**：每主题 10 关，每关 20 词，循序渐进
- 💼 **职场场景对话**：每个单词配套真实职场对话，支持场景跟读
- 🔊 **单词发音**：标准美式发音 + 场景英文对话朗读
- ⭐ **游戏化机制**：经验值、连击加成、星级评价、成就徽章
- 🏆 **40 个趣味头衔**：从"刚领到工牌·摸鱼实习生"到"商务词汇之神·凡人退散"

## 🖥️ 支持平台

| 平台 | 技术方案 | 状态 |
|------|---------|------|
| Web | 纯 HTML/JS | ✅ |
| Windows PC | Electron | ✅ |
| Android | Capacitor | ✅ |
| iOS | Capacitor | ✅（需 Mac 编译） |
| HarmonyOS | DevEco WebView | 📋 指南就绪 |

## 🚀 快速开始

### 环境要求

- Node.js 18+
- Android 打包：Android Studio
- iOS 打包：macOS + Xcode
- 鸿蒙打包：DevEco Studio

### 安装依赖

```bash
npm install
```

### Web 预览

```bash
npm run web
```

### 各端打包

详见 [BUILD_GUIDE.md](BUILD_GUIDE.md)，常用命令：

```bash
# Windows 安装包（国内网络先设置镜像，见手册）
npm run electron:build

# Android
npm run android:sync && npm run android:open

# iOS（需 Mac）
npm run ios:sync && npm run ios:open

# 鸿蒙
# 见 harmony/README.md
```

## 📁 工程结构

```
├── www/          # 游戏 Web 资源（入口 index.html）
├── android/      # Android 原生工程
├── ios/          # iOS 原生工程
├── electron/     # Windows PC 端
├── harmony/      # 鸿蒙封装说明
├── capacitor.config.json
└── BUILD_GUIDE.md  # 打包命令参考手册
```

## 📄 许可

MIT License
