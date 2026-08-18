# 托业单词闯关 · 跨端打包命令参考手册

> 游戏本体：`toeic-game.html`（源文件，勿直接修改打包副本）
> 打包工程：`toeic-app/`（Capacitor 工程，游戏逻辑零改动）

## 工程结构

```
toeic-app/
├── www/                     # Web 资源（游戏文件，入口 index.html）
│   ├── index.html           # 游戏主页面（由 toeic-game.html 复制重命名）
│   └── toeic-vocabulary-data*.js   # 4 份词汇数据
├── android/                 # Android 原生工程（Gradle）
├── ios/                     # iOS 原生工程（Xcode）
├── electron/                # Windows PC 端（Electron）
│   └── main.js
├── harmony/                 # 鸿蒙封装说明 + 复制脚本
│   ├── README.md
│   └── copy-game-to-harmony.ps1
├── capacitor.config.json    # Capacitor 配置（appId / appName / webDir）
└── package.json             # npm 脚本 + Electron 打包配置
```

## 更新游戏内容

游戏本体改动后，同步到打包工程：

```powershell
cd toeic-app
Copy-Item ..\toeic-game.html www\index.html -Force
Copy-Item ..\toeic-vocabulary-data*.js www\ -Force
npx cap sync          # 同步到 android/ 和 ios/
```

## 各端打包命令

### 1. Web 预览（调试最快）

```powershell
cd toeic-app
npm run web           # 启动本地服务器，浏览器打开预览
```

### 2. Android（APK）

前置：安装 [Android Studio](https://developer.android.com/studio)，并在 SDK Manager 中安装 SDK。

```powershell
cd toeic-app
npm run android:sync    # 同步资源
npm run android:open    # 用 Android Studio 打开 android/ 工程
# 在 Android Studio 中点击 Run ▶ 安装到真机/模拟器
# 或命令行构建:
cd android
.\gradlew assembleDebug     # 生成 debug APK
.\gradlew assembleRelease    # 生成 release APK（需配置签名）
```

APK 输出位置：`android/app/build/outputs/apk/debug/app-debug.apk`

### 3. iOS（iPhone/iPad）

前置：需要 **Mac + Xcode**（Windows 无法编译 iOS）。

```powershell
# 在 Mac 上：
cd toeic-app
npm run ios:sync      # 同步资源
npm run ios:open      # 用 Xcode 打开 ios/App/App.xcworkspace
# 在 Xcode 中配置签名（Team），选择真机，点击 Run ▶
```

### 4. Windows PC（Electron）

```powershell
cd toeic-app
npm run electron:start    # 本地运行（调试）
npm run electron:build    # 打包生成安装包
```

安装包输出位置：`toeic-app/release/`（含 `托业单词闯关 Setup.exe` 和便携版 `托业单词闯关.exe`）

**国内网络注意事项**：electron-builder 默认从 GitHub 下载打包工具，国内可能超时。打包前先设置国内镜像：

```powershell
$env:ELECTRON_MIRROR="https://npmmirror.com/mirrors/electron/"
$env:ELECTRON_BUILDER_BINARIES_MIRROR="https://npmmirror.com/mirrors/electron-builder-binaries/"
npm run electron:build
```

**关于代码签名**：当前配置了 `signAndEditExecutable: false`（跳过签名和 exe 图标/版本信息编辑），因为 Windows 无管理员权限时 electron-builder 的 winCodeSign 解压会因无法创建符号链接而失败。个人自用/分享没问题；若要上架或去除"未知发布者"提示，需：
1. 以**管理员身份**运行 PowerShell 再执行打包（可创建符号链接），或
2. 移除 `signAndEditExecutable: false` 并配置代码签名证书

### 5. 鸿蒙（HarmonyOS）

详见 `toeic-app/harmony/README.md`。要点：

```powershell
# 复制游戏文件到鸿蒙工程
powershell -ExecutionPolicy Bypass -File harmony\copy-game-to-harmony.ps1 <鸿蒙工程路径>
```

## 常用命令速查表

| 命令 | 作用 |
|------|------|
| `npm run web` | 浏览器预览 |
| `npm run android:sync` | 同步资源到 Android |
| `npm run android:open` | 打开 Android Studio |
| `cd android && .\gradlew assembleDebug` | 构建 Android debug APK |
| `npm run ios:sync` | 同步资源到 iOS（需 Mac） |
| `npm run ios:open` | 打开 Xcode（需 Mac） |
| `npm run electron:start` | 本地运行 Windows 版 |
| `npm run electron:build` | 打包 Windows 安装包 |
| `npx cap sync` | 同步 www 到所有平台 |
| `npx cap add android/ios` | 重新生成原生工程 |

## 常见问题

**Q: 修改游戏后 Android/iOS 不更新？**
A: 每次改完必须执行 `npx cap sync`，否则原生工程里还是旧资源。

**Q: Android 构建报 SDK 找不到？**
A: 在 Android Studio 的 SDK Manager 安装对应版本 SDK，并确认环境变量 `ANDROID_HOME` 已配置。

**Q: 打包后发音（TTS）无声？**
A: Android/iOS/Windows 均支持 Web Speech API，一般正常。若个别设备无声，检查系统 TTS 引擎是否安装。

**Q: 鸿蒙上发音无声？**
A: 鸿蒙 Web 组件对 speechSynthesis 支持不完整，见 `harmony/README.md` 的替代方案。

**Q: 想改 App 名称/包名？**
A: 修改 `capacitor.config.json` 的 `appId`（包名）和 `appName`（显示名），然后 `npx cap sync`。
