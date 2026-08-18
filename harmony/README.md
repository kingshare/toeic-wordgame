# 鸿蒙端（HarmonyOS）封装指南

鸿蒙没有现成的 Capacitor 插件，但你的游戏是纯静态 HTML，可以用鸿蒙原生 **Web 组件** 直接加载，封装成鸿蒙 App。以下步骤在 Windows 上即可完成。

## 前置准备

1. 安装 **DevEco Studio**（鸿蒙官方 IDE）：https://developer.huawei.com/consumer/cn/deveco-studio/
2. 注册华为开发者账号并完成实名认证（真机调试需要）

## 操作步骤

### 第 1 步：新建工程

1. 打开 DevEco Studio → `File` → `New` → `Create Project`
2. 选择 **Empty Ability** 模板
3. 项目名随意（如 `ToeicGame`），**语言选 ArkTS**，API 版本建议选 API 12 及以上
4. 点击 Finish 完成创建

### 第 2 步：复制游戏文件到 rawfile

在项目资源目录下创建 `rawfile` 文件夹，然后把游戏文件复制进去：

```
entry/src/main/resources/rawfile/
├── index.html
├── toeic-vocabulary-data.js
├── toeic-vocabulary-data-2.js
├── toeic-vocabulary-data-3.js
└── toeic-vocabulary-data-4.js
```

可以运行本目录下的脚本自动完成复制：

```powershell
# 在 toeic-app 目录下执行
powershell -ExecutionPolicy Bypass -File harmony\copy-game-to-harmony.ps1 <你的鸿蒙工程路径>
```

### 第 3 步：替换页面代码

把 `entry/src/main/ets/pages/Index.ets` 的内容替换为：

```typescript
import { webview } from '@kit.ArkWeb';

@Entry
@Component
struct Index {
  controller: webview.WebviewController = new webview.WebviewController();

  build() {
    Column() {
      Web({ src: $rawfile('index.html'), controller: this.controller })
        .javaScriptAccess(true)
        .domStorageAccess(true)
        .fileAccess(true)
        .width('100%')
        .height('100%')
        .onErrorReceive((event) => {
          console.error('Web load error: ' + JSON.stringify(event));
        })
    }
    .width('100%')
    .height('100%')
  }
}
```

### 第 4 步：配置模块权限

编辑 `entry/src/main/module.json5`，在 `requestPermissions` 中添加（如需本地存储和网络）：

```json5
"requestPermissions": [
  { "name": "ohos.permission.INTERNET" }
]
```

### 第 5 步：构建运行

1. 连接鸿蒙手机（开启开发者模式 + USB 调试），或启动模拟器
2. 点击 DevEco 右上角 **Run ▶** 按钮
3. 等待构建完成，App 即安装到设备

## 已知限制

| 功能 | 鸿蒙 Web 组件支持情况 |
|------|----------------------|
| 游戏逻辑 / 关卡 / 进度保存 | ✅ 正常（localStorage 可用） |
| 单词发音（speechSynthesis） | ⚠️ 部分设备不支持 Web Speech API，可能无声 |
| 场景跟读 | ⚠️ 同上 |

**发音替代方案**：如果真机上发音无声，可在鸿蒙侧用原生 `textToSpeech` 能力，通过 `@ohos.web.webview` 的 JS 桥接（`registerJavaScriptProxy`）调用。需要时我可以帮你补充这段桥接代码。

## 发布

- 在 DevEco 中 `Build` → `Build App Bundle(s)` 生成 HAP/HSP 包
- 上架华为应用市场需在 AppGallery Connect 注册应用并提交审核
